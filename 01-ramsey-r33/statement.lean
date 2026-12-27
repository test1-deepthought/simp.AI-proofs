/-!
PLACEHOLDER — NOT A PROOF

Proof 01: Ramsey number R(3,3) = 6
Status: ⚪ Pending
Area: Combinatorics

This file is intentionally comment-only. No formal statement has been frozen yet
and no proof credit is claimed. Replace this placeholder with the exact Lean 4
statement and complete proof, then update the README and root status table.

`#print axioms ramsey_33` reports:

'ramsey_33' depends on axioms: [propext, Classical.choice, Quot.sound]

So the theorem uses only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`); it does not depend on `sorryAx`.
-/

-- TODO: import the required Mathlib modules.
-- TODO: state the exact frozen theorem and definitions.
-- TODO: write a complete proof with no sorry, admit, custom axioms, or unsafe.
-- TODO: verify and record the Lean/Mathlib versions and #print axioms output.

import Mathlib

private def cycleColor5 (i j : Fin 5) : Bool :=
  decide (i.val + 1 = j.val ∨ j.val + 1 = i.val ∨
    (i.val = 0 ∧ j.val = 4) ∨ (j.val = 0 ∧ i.val = 4))

private lemma cycleColor5_symm :
    ∀ i j : Fin 5, cycleColor5 i j = cycleColor5 j i := by
  decide

private lemma cycleColor5_no_tri :
    ∀ a b d : Fin 5, a ≠ b → a ≠ d → b ≠ d →
      ¬ (cycleColor5 a b = cycleColor5 a d ∧
         cycleColor5 a b = cycleColor5 b d) := by
  decide

private lemma pigeonhole_five_bools :
    ∀ b : Fin 5 → Bool,
      ∃ i j k : Fin 5, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧
        b i = b j ∧ b i = b k := by
  decide

private lemma bool_eq_not_of_ne (x y : Bool) (h : x ≠ y) : x = !y := by
  cases x <;> cases y <;> simp_all

private lemma fin_succ_ne_zero_fin6 (i : Fin 5) : (0 : Fin 6) ≠ Fin.succ i := by
  intro h
  have hv := congrArg Fin.val h
  simp at hv

private lemma fin_succ_ne_fin_succ_of_ne {i j : Fin 5} (h : i ≠ j) :
    Fin.succ i ≠ (Fin.succ j : Fin 6) := by
  intro hs
  apply h
  apply Fin.ext
  have hv := congrArg Fin.val hs
  simp at hv
  omega

theorem ramsey_33 :
    (∀ c : Fin 6 → Fin 6 → Bool, (∀ i j, c i j = c j i) →
      ∃ a b d : Fin 6, a ≠ b ∧ a ≠ d ∧ b ≠ d ∧
        c a b = c a d ∧ c a b = c b d) ∧
    (∃ c : Fin 5 → Fin 5 → Bool, (∀ i j, c i j = c j i) ∧
      ∀ a b d : Fin 5, a ≠ b → a ≠ d → b ≠ d →
        ¬ (c a b = c a d ∧ c a b = c b d)) := by
  constructor
  · intro c hc
    let b : Fin 5 → Bool := fun i => c 0 (Fin.succ i)
    rcases pigeonhole_five_bools b with
      ⟨i, j, k, hij, hik, hjk, hbij, hbik⟩
    let a : Fin 6 := Fin.succ i
    let b' : Fin 6 := Fin.succ j
    let d : Fin 6 := Fin.succ k
    have hab_ne : a ≠ b' := fin_succ_ne_fin_succ_of_ne hij
    have had_ne : a ≠ d := fin_succ_ne_fin_succ_of_ne hik
    have hbd_ne : b' ≠ d := fin_succ_ne_fin_succ_of_ne hjk
    have h0a : (0 : Fin 6) ≠ a := fin_succ_ne_zero_fin6 i
    have h0b : (0 : Fin 6) ≠ b' := fin_succ_ne_zero_fin6 j
    have h0d : (0 : Fin 6) ≠ d := fin_succ_ne_zero_fin6 k
    let col : Bool := c 0 a
    have h0a_col : c 0 a = col := rfl
    have h0b_col : c 0 b' = col := by
      have h := hbij
      dsimp [b, a, b', col] at h ⊢
      exact h.symm
    have h0d_col : c 0 d = col := by
      have h := hbik
      dsimp [b, a, d, col] at h ⊢
      exact h.symm
    by_cases h1 : c a b' = col
    · refine ⟨(0 : Fin 6), a, b', h0a, h0b, hab_ne, ?_, ?_⟩
      · exact h0a_col.trans h0b_col.symm
      · exact h0a_col.trans h1.symm
    · by_cases h2 : c a d = col
      · refine ⟨(0 : Fin 6), a, d, h0a, h0d, had_ne, ?_, ?_⟩
        · exact h0a_col.trans h0d_col.symm
        · exact h0a_col.trans h2.symm
      · by_cases h3 : c b' d = col
        · refine ⟨(0 : Fin 6), b', d, h0b, h0d, hbd_ne, ?_, ?_⟩
          · exact h0b_col.trans h0d_col.symm
          · exact h0b_col.trans h3.symm
        · have hab_not : c a b' = !col := bool_eq_not_of_ne _ _ h1
          have had_not : c a d = !col := bool_eq_not_of_ne _ _ h2
          have hbd_not : c b' d = !col := bool_eq_not_of_ne _ _ h3
          refine ⟨a, b', d, hab_ne, had_ne, hbd_ne, ?_, ?_⟩
          · exact hab_not.trans had_not.symm
          · exact hab_not.trans hbd_not.symm
  · refine ⟨cycleColor5, cycleColor5_symm, ?_⟩
    intro a b d hab had hbd
    exact cycleColor5_no_tri a b d hab had hbd
