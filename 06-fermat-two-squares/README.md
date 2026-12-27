# 06 · Fermat’s two-square theorem

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Number theory
**Planned focus:** Constructive proof

## Problem

A prime p is a sum of two integer squares, p = a² + b² for some integers a and b, if and only if p = 2 or p ≡ 1 (mod 4).

## Formalization notes

- Formalize primes over natural numbers or integers and the representation with integer squares.
- State both directions: existence of a representation implies p = 2 or p ≡ 1 (mod 4); the converse is constructive.
- Keep the p = 2 case explicit so the equivalence has no exception.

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
