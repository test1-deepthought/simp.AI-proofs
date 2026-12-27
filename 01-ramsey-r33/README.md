# 01 · Ramsey number R(3,3) = 6

**Status:** 🟢 Verified — Lean proof compiles and passes the axiom audit.
**Area:** Combinatorics
**Planned focus:** Constructive and contradiction proof

## Problem

Every red/blue edge-colouring of the complete graph K6 contains a monochromatic triangle, and there is a red/blue edge-colouring of K5 with no monochromatic triangle. Equivalently, R(3,3) = 6.

## Formalization notes

- Finite graphs and two-colourings of unordered vertex pairs are represented directly on `Fin 6` and `Fin 5` with symmetric `Bool` colouring functions.
- The K6 upper bound is proved by pigeonhole and case analysis on the edges incident to vertex `0`.
- The lower bound is an explicit 5-cycle colouring with no monochromatic triangle.

## Directory contents

- `README.md` — this description, formalization notes, and verification record.
- `statement.lean` — frozen Lean 4 statement and complete proof.

## Verification

- **Target:** `ramsey_33` in `statement.lean`
- **Lean toolchain:** `leanprover/lean4:v4.37.0-rc1`
- **Mathlib revision:** `31ce06eaadf4a200c0e1407c5f10953cf606b8f8`
- **Command:** `python3 scripts/verify_proofs.py --pattern '01-ramsey-r33' --jobs 1`
- **Result:** Verified in [GitHub Actions run 52066438986](https://github.com/test1-deepthought/simp.AI-proofs/actions/runs/52066438986) at commit `51fefea`.
- **Axiom audit:** `[propext, Classical.choice, Quot.sound]` — standard axioms only; no `sorryAx`.

## Verification checklist

- [x] Freeze the exact Lean 4 statement and required definitions in `statement.lean`.
- [x] Complete the Lean 4 proof without `sorry`, `admit`, custom axioms, or `unsafe`.
- [x] Compile under the pinned Lean 4 / Mathlib environment and record the exact versions.
- [x] Audit axioms with `#print axioms` and record the output.
- [x] Update this README and the [root status table](../README.md).

[← Back to all proofs](../README.md)
