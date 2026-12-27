# 04 · Cantor–Schröder–Bernstein theorem

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Set theory
**Planned focus:** Constructive proof

## Problem

If there are injective functions f : A → B and g : B → A between two sets (or types), then there exists a bijection between A and B.

## Formalization notes

- State the theorem for two types (or sets) with explicit injective maps.
- Decide whether the proof should be self-contained or may reuse an existing Mathlib equivalence theorem before freezing the target.
- The standard proof constructs the bijection by alternating membership in the image of f and g.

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
