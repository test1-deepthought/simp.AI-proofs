# 08 · Friendship theorem

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Graph theory
**Planned focus:** Extremal and inductive argument

## Problem

A finite simple graph in which every pair of distinct vertices has exactly one common neighbor is a windmill: there is a vertex adjacent to every other vertex, and removing that vertex leaves a disjoint union of edges (a matching). Equivalently, the graph is a collection of triangles sharing one common vertex.

## Formalization notes

- Formalize finite simple graphs and the hypothesis that every pair of distinct vertices has exactly one common neighbor.
- State the conclusion as existence of a universal vertex whose deletion leaves a matching.
- Handle small graph edge cases explicitly before freezing the target.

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
