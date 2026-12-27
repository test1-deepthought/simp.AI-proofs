# 02 · IMO 1988 Problem 6

**Status:** 🟢 Verified — Lean proof compiles and passes the axiom audit.
**Area:** Number theory
**Planned focus:** Elementary proof

## Problem

Let a and b be positive integers such that ab + 1 divides a² + b². Prove that (a² + b²)/(ab + 1) is a perfect square.

## Formalization notes

- The statement is formalized over positive natural numbers with `Nat` divisibility.
- The conclusion is expressed without rational division: there exists `c : ℕ` such that `a * a + b * b = c * c * (a * b + 1)`.
- The proof uses strong induction on `a + b` with the standard Vieta-jumping descent step.

## Directory contents

- `README.md` — this description, formalization notes, and verification record.
- `statement.lean` — frozen Lean 4 statement and complete proof.

## Verification

- **Target:** `imo1988_p6` in `statement.lean`
- **Lean toolchain:** `leanprover/lean4:v4.37.0-rc1`
- **Mathlib revision:** `31ce06eaadf4a200c0e1407c5f10953cf606b8f8`
- **Command:** `python3 scripts/verify_proofs.py --pattern '02-imo-1988-p6' --jobs 1`
- **Result:** Verified in [GitHub Actions run 52066438986](https://github.com/test1-deepthought/simp.AI-proofs/actions/runs/52066438986) at commit `51fefea`.
- **Axiom audit:** `[propext, Classical.choice, Quot.sound]` — standard axioms only; no `sorryAx`.

## Verification checklist

- [x] Freeze the exact Lean 4 statement and required definitions in `statement.lean`.
- [x] Complete the Lean 4 proof without `sorry`, `admit`, custom axioms, or `unsafe`.
- [x] Compile under the pinned Lean 4 / Mathlib environment and record the exact versions.
- [x] Audit axioms with `#print axioms` and record the output.
- [x] Update this README and the [root status table](../README.md).

[← Back to all proofs](../README.md)
