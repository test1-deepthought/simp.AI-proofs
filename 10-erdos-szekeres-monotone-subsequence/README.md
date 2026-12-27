# 10 · Erdős–Szekeres monotone subsequence theorem

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Combinatorics
**Planned focus:** Extremal argument

## Problem

Every sequence of n² + 1 distinct real numbers contains an increasing subsequence of length n + 1 or a decreasing subsequence of length n + 1.

## Formalization notes

- Formalize a finite sequence as a function Fin (n^2 + 1) → ℝ with an injectivity/distinctness hypothesis, for n ≥ 1.
- Define strictly increasing and strictly decreasing subsequences indexed by strictly increasing maps Fin (n + 1) → Fin (n^2 + 1).
- Alternatively state the finite-poset form; the chosen formulation will be written in statement.lean when frozen.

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
