# 02 · IMO 1988 Problem 6

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Number theory
**Planned focus:** Elementary proof

## Problem

Let a and b be positive integers such that ab + 1 divides a² + b². Prove that (a² + b²)/(ab + 1) is a perfect square.

## Formalization notes

- Formalize over positive natural numbers (or positive integers) with Nat divisibility.
- Express the conclusion as: if (a*b + 1) ∣ (a^2 + b^2), then there is m such that a^2 + b^2 = m^2 * (a*b + 1).
- Avoid rational division in the frozen statement if a natural-number divisibility formulation is cleaner.

## Directory contents

- `README.md` — this placeholder description and progress notes.
- `statement.lean` — comment-only Lean placeholder; replace it with the frozen formal statement and complete proof.

## Verification checklist

- [ ] Freeze the exact Lean 4 statement and required definitions in `statement.lean`.
- [ ] Complete the Lean 4 proof without `sorry`, `admit`, custom axioms, or `unsafe`.
- [ ] Compile under the pinned Lean 4 / Mathlib environment and record the exact versions.
- [ ] Audit axioms with `#print axioms` and record the output.
- [ ] Update this README and the [root status table](../README.md).

[← Back to all proofs](../README.md)
