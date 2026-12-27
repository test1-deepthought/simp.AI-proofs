# 03 · Pick’s theorem

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Discrete geometry
**Planned focus:** Geometric argument

## Problem

For a simple polygon whose vertices lie on the integer lattice, its area A, number of interior lattice points I, and number of boundary lattice points B satisfy A = I + B/2 − 1.

## Formalization notes

- Choose and document the exact representation of a simple lattice polygon (ordered vertices, non-self-intersecting boundary).
- Define interior and boundary lattice-point counts and polygonal area precisely.
- Keep the factor of 1/2 exact; rational or doubled-area formulations are both acceptable if stated explicitly.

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
