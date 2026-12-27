#!/usr/bin/env python3
"""Sync proof verification status from axiom-audit.json into README files.

The workflow runs this after verify_proofs.py on the default branch and commits
any changes back with [skip ci]. It updates:
  - the root status summary and proof table rows
  - each proof's README.md **Status:** line
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

STATUS_LABELS = {
    "verified": "🟢 Verified",
    "pending": "⚪ Pending",
    "failed": "🟠 In progress",
}

STATUS_LINES = {
    "verified": "**Status:** 🟢 Verified — Lean proof compiles and passes the axiom audit.",
    "pending": "**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.",
    "failed": "**Status:** 🟠 In progress — Lean proof has not yet passed verification.",
}

SUMMARY_RE = re.compile(r"^> \*\*Status:.*$", re.MULTILINE)
TABLE_ROW_RE = re.compile(
    r"^(?P<prefix>\|[^\n]*\[`(?P<dir>[^`]+)`\]\((?P=dir)/README\.md\)\s*\|\s*)"
    r"(?P<status>[^|]*?)(?P<suffix>\s*\|\s*)$",
    re.MULTILINE,
)
LAYOUT_RE = re.compile(
    r"^(?P<prefix>(?P<dir>[^\s/]+)/\s+README\.md \+ ).*$",
    re.MULTILINE,
)
PROOF_STATUS_RE = re.compile(r"^\*\*Status:\*\*.*$", re.MULTILINE)


def load_statuses(audit_path: Path) -> dict[str, str]:
    audit = json.loads(audit_path.read_text(encoding="utf-8"))
    statuses: dict[str, str] = {}
    for item in audit.get("pending", []):
        proof = item.get("proof")
        if proof:
            statuses[proof] = "pending"
    for item in audit.get("results", []):
        proof = item.get("proof")
        if not proof:
            continue
        statuses[proof] = "verified" if item.get("status") == "verified" else "failed"
    return statuses


def summary_line(statuses: dict[str, str]) -> str | None:
    verified = sum(1 for value in statuses.values() if value == "verified")
    failed = sum(1 for value in statuses.values() if value == "failed")
    pending = sum(1 for value in statuses.values() if value == "pending")
    parts = []
    notes = []
    if verified:
        parts.append(f"{verified} verified")
        notes.append("Verified proofs compile in the pinned environment and pass the standard-axiom audit")
    if failed:
        parts.append(f"{failed} in progress")
        notes.append("in-progress proofs have Lean code that has not yet passed the audit")
    if pending:
        parts.append(f"{pending} pending")
        notes.append("pending proofs are comment-only `statement.lean` placeholders and carry no proof credit")
    if not parts:
        return None
    return f"> **Status: {', '.join(parts)}.** {'; '.join(notes)}."


def layout_suffix(status: str) -> str:
    if status == "verified":
        return "verified statement.lean"
    if status == "failed":
        return "Lean proof in progress"
    return "statement.lean placeholder"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--audit", default=str(ROOT / "axiom-audit.json"))
    args = parser.parse_args()

    audit_path = Path(args.audit)
    if not audit_path.exists():
        print(f"No audit file at {audit_path}; skipping README status update.")
        return 0
    statuses = load_statuses(audit_path)
    if not statuses:
        print("Audit contains no proof statuses; skipping README status update.")
        return 0

    changed: list[str] = []
    root_readme = ROOT / "README.md"
    if root_readme.exists():
        original = root_readme.read_text(encoding="utf-8")
        text = original

        summary = summary_line(statuses)
        if summary:
            text = SUMMARY_RE.sub(lambda _: summary, text, count=1)

        def replace_row(match: re.Match[str]) -> str:
            status = statuses.get(match.group("dir"))
            if not status:
                return match.group(0)
            return f"{match.group('prefix')}{STATUS_LABELS[status]}{match.group('suffix')}"

        text = TABLE_ROW_RE.sub(replace_row, text)

        def replace_layout(match: re.Match[str]) -> str:
            status = statuses.get(match.group("dir"))
            if not status:
                return match.group(0)
            return f"{match.group('prefix')}{layout_suffix(status)}"

        text = LAYOUT_RE.sub(replace_layout, text)
        if text != original:
            root_readme.write_text(text, encoding="utf-8")
            changed.append("README.md")

    for proof, status in sorted(statuses.items()):
        readme = ROOT / proof / "README.md"
        if not readme.exists():
            continue
        original = readme.read_text(encoding="utf-8")
        line = STATUS_LINES[status]
        text = PROOF_STATUS_RE.sub(lambda _: line, original, count=1)
        if text != original:
            readme.write_text(text, encoding="utf-8")
            changed.append(readme.relative_to(ROOT).as_posix())

    if changed:
        print("Updated: " + ", ".join(changed))
    else:
        print("README statuses already up to date.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
