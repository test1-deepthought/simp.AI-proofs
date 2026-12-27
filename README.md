# simp.AI-proofs

Public Lean 4 proof showcase workspace for the ten planned standalone proofs complementary to the flagship [Erdős Problem #307 investigation](https://github.com/test1-deepthought/simp.AI-erdos307).

> **Status: 2 verified, 8 pending.** Proofs 01 and 02 have Lean 4 proofs that compile in the pinned environment and pass the standard-axiom audit. The remaining eight proofs are comment-only `statement.lean` placeholders and carry no proof credit.

These entries correspond to the featured case studies on the [simp.AI Research page](https://www.simp.deepthought.com.au/research).

## Planned proofs

| # | Proof | Area | Planned focus | Directory | Status |
|---:|---|---|---|---|---|
| 1 | Ramsey number R(3,3) = 6 | Combinatorics | Constructive and contradiction proof | [`01-ramsey-r33`](01-ramsey-r33/README.md) | 🟢 Verified |
| 2 | IMO 1988 Problem 6 | Number theory | Elementary proof | [`02-imo-1988-p6`](02-imo-1988-p6/README.md) | 🟢 Verified |
| 3 | Pick’s theorem | Discrete geometry | Geometric argument | [`03-picks-theorem`](03-picks-theorem/README.md) | ⚪ Pending |
| 4 | Cantor–Schröder–Bernstein theorem | Set theory | Constructive proof | [`04-cantor-schroeder-bernstein`](04-cantor-schroeder-bernstein/README.md) | ⚪ Pending |
| 5 | Euler’s polyhedron formula | Topology | Combinatorial and topological argument | [`05-euler-polyhedron-formula`](05-euler-polyhedron-formula/README.md) | ⚪ Pending |
| 6 | Fermat’s two-square theorem | Number theory | Constructive proof | [`06-fermat-two-squares`](06-fermat-two-squares/README.md) | ⚪ Pending |
| 7 | Brouwer fixed-point theorem in two dimensions | Topology | Fixed-point argument | [`07-brouwer-fixed-point-2d`](07-brouwer-fixed-point-2d/README.md) | ⚪ Pending |
| 8 | Friendship theorem | Graph theory | Extremal and inductive argument | [`08-friendship-theorem`](08-friendship-theorem/README.md) | ⚪ Pending |
| 9 | Bertrand’s postulate | Analytic number theory | Elementary estimate | [`09-bertrand-postulate`](09-bertrand-postulate/README.md) | ⚪ Pending |
| 10 | Erdős–Szekeres monotone subsequence theorem | Combinatorics | Extremal argument | [`10-erdos-szekeres-monotone-subsequence`](10-erdos-szekeres-monotone-subsequence/README.md) | ⚪ Pending |

## Repository layout

```text
README.md                         this overview and status table
01-ramsey-r33/                    README.md + verified statement.lean
02-imo-1988-p6/                   README.md + verified statement.lean
03-picks-theorem/                 README.md + statement.lean placeholder
04-cantor-schroeder-bernstein/    README.md + statement.lean placeholder
05-euler-polyhedron-formula/      README.md + statement.lean placeholder
06-fermat-two-squares/            README.md + statement.lean placeholder
07-brouwer-fixed-point-2d/        README.md + statement.lean placeholder
08-friendship-theorem/            README.md + statement.lean placeholder
09-bertrand-postulate/            README.md + statement.lean placeholder
10-erdos-szekeres-monotone-subsequence/  README.md + statement.lean placeholder
```

Each remaining placeholder `statement.lean` is intentionally comment-only. It declares no theorem, imports nothing claimed as a result, and carries no proof credit. The file will be replaced by the exact frozen Lean statement and proof when work on that proof begins.

## Status legend

| Status | Meaning |
|---|---|
| ⚪ Pending | Placeholder only; statement not frozen and work not started. |
| 🟠 In progress | Active formalization or proof search; no complete proof yet. |
| 🟢 Verified | The exact target compiled in Lean and the axiom audit passed. |
| 🔴 Refuted | A Lean-checked proof of the exact negation is recorded. |

## Verification standard

A proof moves to **🟢 Verified** only when all of the following are recorded:

1. The exact Lean 4 target statement, definitions, and hypotheses are frozen in `statement.lean`.
2. The proof compiles against the pinned Lean 4 / Mathlib environment recorded for that proof.
3. The source contains no `sorry`, `admit`, custom axioms, or `unsafe` declarations.
4. `#print axioms` on the target reports only standard Lean/Mathlib axioms.
5. The per-proof `README.md` and the status table above are updated with the verification commit and exact result.

Computational experiments, sketches, and informal arguments are welcome as notes, but they are not proof credit until the Lean verification above succeeds.

The repository includes the same published-proof verifier pattern as [`simp.AI-erdos307`](https://github.com/test1-deepthought/simp.AI-erdos307). GitHub Actions runs it on every push and pull request; locally run:

```bash
python3 scripts/verify_proofs.py --jobs 4
```

The script scans `*/statement.lean`, skips comment-only placeholders, compiles each non-placeholder source against the pinned Lean/Mathlib project (`lean-toolchain`, `lakefile.toml`, `lake-manifest.json`), appends `#check` and `#print axioms` for every public theorem/lemma declaration, rejects non-standard axioms, and writes `axiom-audit.json`.

On pushes to the default branch, the workflow runs `scripts/update_readmes.py` after verification and commits the updated status summary, proof table, layout notes, and per-proof `**Status:**` lines back to the repository with `[skip ci]`.

## Workflow for each proof

1. Read the proof directory’s `README.md` for the informal statement and formalization notes.
2. Replace the comment-only `statement.lean` with the exact frozen Lean statement (and definitions if needed).
3. Add the complete proof, keeping the target unchanged once frozen.
4. Record the toolchain, Mathlib revision, compile command, and axiom audit result in the proof’s `README.md`.
5. Update the status in the root table only after verification passes.
