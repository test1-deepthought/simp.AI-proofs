# 07 · Brouwer fixed-point theorem in two dimensions

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Topology
**Planned focus:** Fixed-point argument

## Problem

Every continuous map f from the closed unit disk D² = {(x,y) ∈ ℝ² : x² + y² ≤ 1} to itself has a fixed point: there exists z ∈ D² with f(z) = z.

## Formalization notes

- Choose the topology and disk representation (for example ℝ × ℝ or ℂ) before freezing the statement.
- Define continuity of f on the closed disk and the fixed-point conclusion explicitly.
- Planned proof route: two-dimensional Brouwer fixed-point argument, potentially via Sperner’s lemma; exact route will be recorded when work begins.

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
