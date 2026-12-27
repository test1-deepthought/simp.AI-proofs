# 01 · Ramsey number R(3,3) = 6

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Combinatorics
**Planned focus:** Constructive and contradiction proof

## Problem

Every red/blue edge-colouring of the complete graph K6 contains a monochromatic triangle, and there is a red/blue edge-colouring of K5 with no monochromatic triangle. Equivalently, R(3,3) = 6.

## Formalization notes

- Formalize finite graphs and two-colourings of unordered vertex pairs.
- Prove the K6 upper bound (every 2-colouring contains a monochromatic triangle).
- Provide an explicit K5 colouring with no monochromatic triangle to prove the lower bound.
- Record the exact graph representation before freezing the Lean statement.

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
