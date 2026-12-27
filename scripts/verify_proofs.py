#!/usr/bin/env python3
"""Compile published Lean proof sources and audit their axioms.

Usage:
  python3 scripts/verify_proofs.py --jobs 4
  python3 scripts/verify_proofs.py --pattern 'ramsey|imo'
  python3 scripts/verify_proofs.py --lake-project ../lean4-sandbox --jobs 2

By default the script scans <proof-dir>/statement.lean for every top-level proof
directory. Comment-only placeholders are reported as pending and skipped. Each
non-placeholder source is compiled with the pinned Lean/Mathlib project from
this repository; for every public theorem/lemma declaration the script appends
an exact #check and #print axioms check, rejects non-standard axioms, and writes
axiom-audit.json.
"""
from __future__ import annotations

import argparse
import concurrent.futures
import json
import re
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
STANDARD_AXIOMS = ["propext", "Classical.choice", "Quot.sound"]

DECLARATION_RE = re.compile(
    r"(?m)^[ \t]*(?:@\[[^\]]*\][ \t]*)*"
    r"((?:(?:noncomputable|protected|nonrec|unsafe|partial|private|scoped|local)[ \t]+)*)"
    r"(?:theorem|lemma)[ \t]+([A-Za-z_][\w'.]*)",
    re.UNICODE,
)


def strip_lean_comments(text: str) -> str:
    """Remove Lean line and nested block comments while preserving newlines."""
    output: list[str] = []
    index = 0
    block_depth = 0
    in_line_comment = False
    length = len(text)
    while index < length:
        if in_line_comment:
            if text[index] == "\n":
                in_line_comment = False
                output.append("\n")
            index += 1
            continue
        if block_depth:
            if text.startswith("/-", index):
                block_depth += 1
                index += 2
            elif text.startswith("-/", index):
                block_depth -= 1
                index += 2
            else:
                if text[index] == "\n":
                    output.append("\n")
                index += 1
            continue
        if text.startswith("/-", index):
            block_depth = 1
            index += 2
        elif text.startswith("--", index):
            in_line_comment = True
            index += 2
        else:
            output.append(text[index])
            index += 1
    return "".join(output)


def normalize_imports(text: str) -> str:
    """Move import commands before leading doc/header comments and ensure Mathlib."""
    raw_lines = text.splitlines(keepends=True)
    masked_lines = strip_lean_comments(text).splitlines()
    imports: list[str] = []
    body: list[str] = []
    for index, raw_line in enumerate(raw_lines):
        masked = masked_lines[index] if index < len(masked_lines) else ""
        if re.match(r"^\s*import\s+\S+", masked):
            imports.append(raw_line.strip() + "\n")
        else:
            body.append(raw_line)
    if not any(re.match(r"^\s*import\s+Mathlib\b", line) for line in imports):
        imports.insert(0, "import Mathlib\n")
    return "".join(imports) + "\n" + "".join(body)


def extract_declarations(text: str) -> tuple[list[str], list[str]]:
    """Return (public theorem/lemma names, disallowed declaration modifiers)."""
    declarations: list[str] = []
    unsafe: list[str] = []
    for modifiers, name in DECLARATION_RE.findall(strip_lean_comments(text)):
        words = modifiers.split()
        if "private" in words or "local" in words:
            continue
        if name not in declarations:
            declarations.append(name)
        if "unsafe" in words:
            unsafe.append(name)
    return declarations, unsafe


def parse_axioms(output: str, declaration: str) -> tuple[list[str] | None, str]:
    match = re.search(rf"'{re.escape(declaration)}' depends on axioms: \[([^\]]*)\]", output)
    if match:
        values = [v.strip() for v in match.group(1).split(",") if v.strip()]
        return values, "depends"
    if re.search(rf"'{re.escape(declaration)}' does not depend on any axioms", output):
        return [], "none"
    return None, "missing"


def verify_one(entry: dict, lake_project: Path, timeout: int) -> dict:
    source_path = ROOT / entry["file"]
    started = time.time()
    declarations = entry["declarations"]
    if entry.get("read_error") or entry.get("error") or not declarations:
        error = entry.get("read_error") or entry.get("error") or "no public theorem/lemma declaration found"
        return {
            "proof": entry["proof"],
            "file": entry["file"],
            "status": "failed",
            "declarations": [],
            "exit_code": None,
            "duration_seconds": round(time.time() - started, 3),
            "error": error,
        }
    try:
        text = source_path.read_text(encoding="utf-8")
        if entry.get("unsafe"):
            return {
                "proof": entry["proof"],
                "file": entry["file"],
                "status": "failed",
                "declarations": [
                    {"name": name, "axioms": None, "axiom_audit": "error", "allowed": False}
                    for name in declarations
                ],
                "exit_code": None,
                "duration_seconds": round(time.time() - started, 3),
                "error": f"Unsafe declaration(s) are not allowed: {', '.join(entry['unsafe'])}",
            }
        # simp.AI's lean4_exec automatically supplies Mathlib when a submitted
        # source omits it; mirror that behavior for published proof files. Also
        # hoist imports above leading header comments so Lean accepts them.
        text = normalize_imports(text)
        suffix = "".join(f"\n#check {name}\n#print axioms {name}\n" for name in declarations)
        with tempfile.NamedTemporaryFile("w", suffix=".lean", encoding="utf-8", delete=False) as handle:
            handle.write(text)
            handle.write(suffix)
            temp_path = Path(handle.name)
        try:
            command = ["lake", "env", "lean", str(temp_path)]
            proc = subprocess.run(
                command, cwd=str(lake_project), text=True, capture_output=True, timeout=timeout
            )
        finally:
            temp_path.unlink(missing_ok=True)
        combined = (proc.stdout or "") + (proc.stderr or "")
        standard = set(entry.get("standard_axioms", STANDARD_AXIOMS))
        declaration_results = []
        errors = []
        for declaration in declarations:
            axioms, axiom_status = parse_axioms(combined, declaration)
            allowed = axioms is not None and all(a in standard for a in axioms)
            declaration_results.append(
                {
                    "name": declaration,
                    "axioms": axioms,
                    "axiom_audit": axiom_status,
                    "allowed": allowed,
                }
            )
            if not allowed:
                errors.append(f"{declaration}: axiom audit rejected: {axioms if axioms is not None else 'no #print axioms output'}")
        ok = proc.returncode == 0 and not errors
        error = ""
        if proc.returncode != 0:
            error = combined[-1200:]
        elif errors:
            error = "; ".join(errors)
        return {
            "proof": entry["proof"],
            "file": entry["file"],
            "status": "verified" if ok else "failed",
            "declarations": declaration_results,
            "exit_code": proc.returncode,
            "duration_seconds": round(time.time() - started, 3),
            **({"error": error} if error else {}),
        }
    except Exception as exc:
        return {
            "proof": entry.get("proof", "?"),
            "file": entry.get("file", "?"),
            "status": "failed",
            "declarations": [
                {"name": name, "axioms": None, "axiom_audit": "error", "allowed": False}
                for name in declarations
            ],
            "exit_code": None,
            "duration_seconds": round(time.time() - started, 3),
            "error": str(exc),
        }


def discover_sources(pattern: re.Pattern[str] | None) -> tuple[list[dict], list[dict]]:
    entries: list[dict] = []
    pending: list[dict] = []
    for source_path in sorted(ROOT.glob("*/statement.lean")):
        relative = source_path.relative_to(ROOT).as_posix()
        proof = source_path.parent.name
        if pattern and not (pattern.search(proof) or pattern.search(relative)):
            continue
        try:
            text = source_path.read_text(encoding="utf-8")
        except OSError as exc:
            entries.append(
                {
                    "proof": proof,
                    "file": relative,
                    "declarations": [],
                    "read_error": str(exc),
                }
            )
            continue
        masked = strip_lean_comments(text)
        if not masked.strip():
            pending.append({"proof": proof, "file": relative, "reason": "comment-only placeholder"})
            continue
        declarations, unsafe = extract_declarations(text)
        if not declarations and not unsafe:
            entries.append(
                {
                    "proof": proof,
                    "file": relative,
                    "declarations": [],
                    "error": "source has Lean code but no public theorem/lemma declaration",
                }
            )
            continue
        entries.append(
            {
                "proof": proof,
                "file": relative,
                "declarations": declarations,
                "unsafe": unsafe,
            }
        )
    return entries, pending


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs", type=int, default=2, help="parallel Lean processes (default: 2)")
    parser.add_argument("--pattern", default="", help="optional regex on proof directory or file path")
    parser.add_argument("--lake-project", default=str(ROOT), help="directory containing the pinned Lean project")
    parser.add_argument("--audit-output", default=str(ROOT / "axiom-audit.json"))
    parser.add_argument("--timeout", type=int, default=900, help="per-file timeout in seconds")
    args = parser.parse_args()

    pattern = re.compile(args.pattern, re.I) if args.pattern else None
    entries, pending = discover_sources(pattern)
    for item in pending:
        print(f"[PENDING] {item['proof']} (comment-only placeholder)")

    lake_project = Path(args.lake_project).expanduser().resolve()
    if entries and not (lake_project / "lakefile.toml").exists():
        print(f"Error: no lakefile.toml in Lean project {lake_project}", file=sys.stderr)
        return 2
    if not entries and not pending:
        print("No proof sources selected.")
        return 0

    results: list[dict] = []
    if entries:
        print(f"Verifying {len(entries)} published Lean source(s) using {lake_project} with {args.jobs} job(s)...")
        with concurrent.futures.ThreadPoolExecutor(max_workers=max(1, args.jobs)) as pool:
            futures = [pool.submit(verify_one, entry, lake_project, args.timeout) for entry in entries]
            for future in concurrent.futures.as_completed(futures):
                result = future.result()
                results.append(result)
                mark = "OK" if result["status"] == "verified" else "FAIL"
                names = ", ".join(d["name"] for d in result["declarations"]) or "?"
                print(f"[{mark}] {result['proof']} ({names}; {result['duration_seconds']}s)")
    results.sort(key=lambda item: item["proof"])

    passed = sum(1 for item in results if item["status"] == "verified")
    failed = len(results) - passed
    toolchain = ""
    toolchain_path = ROOT / "lean-toolchain"
    if toolchain_path.exists():
        toolchain = toolchain_path.read_text(encoding="utf-8").strip()
    audit = {
        "schema": 1,
        "generated_at": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "standard_axioms": STANDARD_AXIOMS,
        "lean_toolchain": toolchain,
        "selected": len(results),
        "passed": passed,
        "failed": failed,
        "pending": pending,
        "results": results,
    }
    output = Path(args.audit_output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(audit, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"Passed {passed}/{len(results)}; skipped {len(pending)} placeholder(s); audit written to {output}")
    if failed:
        for item in results:
            if item["status"] != "verified":
                print(f"\nFailure: {item['proof']}\n{item.get('error', '')}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
