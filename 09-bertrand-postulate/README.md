# 09 · Bertrand’s postulate

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Analytic number theory
**Planned focus:** Elementary estimate

## Problem

For every integer n > 1 there exists a prime p such that n < p < 2n.

## Formalization notes

- Formalize over naturals: ∀ n ≥ 2, ∃ p, Nat.Prime p ∧ n < p ∧ p < 2 * n.
- Keep the strict inequalities and n ≥ 2 hypothesis; n = 1 has no prime strictly between 1 and 2.
- Planned proof route: elementary binomial-coefficient estimate; record any analytic or Mathlib dependencies before starting.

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
