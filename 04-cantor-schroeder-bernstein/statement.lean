/-!
PLACEHOLDER — NOT A PROOF

Proof 04: Cantor–Schröder–Bernstein theorem
Status: ⚪ Pending
Area: Set theory

This file is intentionally comment-only. No formal statement has been frozen yet
and no proof credit is claimed. Replace this placeholder with the exact Lean 4
statement and complete proof, then update the README and root status table.
-/

-- TODO: import the required Mathlib modules.
-- TODO: state the exact frozen theorem and definitions.
-- TODO: write a complete proof with no sorry, admit, custom axioms, or unsafe.
-- TODO: verify and record the Lean/Mathlib versions and #print axioms output.

import Mathlib

theorem cantor_schroeder_bernstein (A B : Type u) (f : A → B) (g : B → A)
    (hf : Function.Injective f) (hg : Function.Injective g) : Nonempty (A ≃ B) := by
  classical
  let φ : A → A := g ∘ f
  let U : Set A :=
    {a | ∃ a0 : A, a0 ∉ Set.range g ∧ ∃ n : ℕ, φ^[n] a0 = a}
  have hU_phi : ∀ a, a ∈ U → φ a ∈ U := by
    rintro a ⟨a0, ha0, n, rfl⟩
    exact ⟨a0, ha0, n + 1, by rw [Function.iterate_succ_apply']⟩
  have hU_not_range : ∀ a, a ∉ U → a ∈ Set.range g := by
    intro a ha
    by_contra h
    exact ha ⟨a, h, 0, rfl⟩
  let h : A → B := fun a =>
    if ha : a ∈ U then f a
    else Classical.choose (hU_not_range a ha)
  have h_in : ∀ a (ha : a ∈ U), h a = f a := by
    intro a ha
    simp [h, ha]
  have h_out : ∀ a (ha : a ∉ U), g (h a) = a := by
    intro a ha
    simp [h, ha, Classical.choose_spec (hU_not_range a ha)]
  have hinj : Function.Injective h := by
    intro a1 a2 heq
    by_cases h1 : a1 ∈ U <;> by_cases h2 : a2 ∈ U
    · have : f a1 = f a2 := by
        rw [← h_in a1 h1, heq, h_in a2 h2]
      exact hf this
    · have hgEq : g (f a1) = a2 := by
        calc
          g (f a1) = g (h a1) := by rw [h_in a1 h1]
          _ = g (h a2) := by rw [heq]
          _ = a2 := h_out a2 h2
      exact (h2 (hgEq ▸ hU_phi a1 h1)).elim
    · have hgEq : g (f a2) = a1 := by
        calc
          g (f a2) = g (h a2) := by rw [h_in a2 h2]
          _ = g (h a1) := by rw [heq]
          _ = a1 := h_out a1 h1
      exact (h1 (hgEq ▸ hU_phi a2 h2)).elim
    · calc
        a1 = g (h a1) := (h_out a1 h1).symm
        _ = g (h a2) := by rw [heq]
        _ = a2 := h_out a2 h2
  have hsurj : Function.Surjective h := by
    intro b
    let a0 : A := g b
    by_cases ha0 : a0 ∈ U
    · rcases ha0 with ⟨c, hc, n, hcn⟩
      cases n with
      | zero =>
          have hc_eq : c = g b := by simpa using hcn
          exact (hc ⟨b, hc_eq.symm⟩).elim
      | succ m =>
          have hg_eq : g (f (φ^[m] c)) = g b := by
            simpa [φ, Function.iterate_succ_apply'] using hcn
          refine ⟨φ^[m] c, ?_⟩
          rw [h_in (φ^[m] c) ⟨c, hc, m, rfl⟩]
          exact hg hg_eq
    · refine ⟨a0, ?_⟩
      apply hg
      calc
        g (h a0) = a0 := h_out a0 ha0
        _ = g b := rfl
  exact ⟨Equiv.ofBijective h ⟨hinj, hsurj⟩⟩
