# 05 · Euler’s polyhedron formula

**Status:** ⚪ Pending — placeholder only; no Lean statement has been frozen and no proof exists yet.
**Area:** Topology
**Planned focus:** Combinatorial and topological argument

## Problem

For a finite connected planar graph embedded in the sphere, V − E + F = 2, where V is the number of vertices, E the number of edges, and F the number of faces of the embedding. Equivalently, a convex three-dimensional polyhedron satisfies V − E + F = 2.

## Formalization notes

- Fix the representation: a connected planar graph with a spherical embedding is the usual combinatorial formulation.
- Define faces of the embedding (or use an accepted planar-embedding API) and exclude disconnected and degenerate cases explicitly.
- State the polyhedron version as a corollary only after the graph statement is precise.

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
