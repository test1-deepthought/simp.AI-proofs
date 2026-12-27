/-!
PLACEHOLDER — NOT A PROOF

Proof 02: IMO 1988 Problem 6
Status: ⚪ Pending
Area: Number theory

This file is intentionally comment-only. No formal statement has been frozen yet
and no proof credit is claimed. Replace this placeholder with the exact Lean 4
statement and complete proof, then update the README and root status table.
-/

-- TODO: import the required Mathlib modules.
-- TODO: state the exact frozen theorem and definitions.
-- TODO: write a complete proof with no sorry, admit, custom axioms, or unsafe.
-- TODO: verify and record the Lean/Mathlib versions and #print axioms output.

import Mathlib

set_option maxHeartbeats 1000000

theorem imo1988_p6 (a b : ℕ) (ha : 0 < a) (hb : 0 < b)
    (hdiv : (a * b + 1) ∣ (a * a + b * b)) :
    ∃ c : ℕ, a * a + b * b = c * c * (a * b + 1) := by
  let P : ℕ → Prop := fun s => ∀ a b : ℕ, 0 < a → 0 < b → a + b = s →
      (a * b + 1) ∣ (a * a + b * b) →
      ∃ c : ℕ, a * a + b * b = c * c * (a * b + 1)
  have hP : ∀ s, P s := by
    intro s
    induction' s using Nat.strong_induction_on with s ih
    have step : ∀ A B : ℕ, 0 < A → 0 < B → B ≤ A → A + B = s →
        (A * B + 1) ∣ (A * A + B * B) →
        ∃ c : ℕ, A * A + B * B = c * c * (A * B + 1) := by
      intro A B hA hB hBA hsum hAdiv
      let k : ℕ := (A * A + B * B) / (A * B + 1)
      have hk_eq' : k * (A * B + 1) = A * A + B * B := by
        dsimp [k]
        exact Nat.div_mul_cancel hAdiv
      have hk_eq : A * A + B * B = k * (A * B + 1) := hk_eq'.symm
      have hk_pos : 0 < k := by
        by_contra hk0
        have hkz : k = 0 := Nat.eq_zero_of_not_pos hk0
        rw [hkz, zero_mul] at hk_eq
        nlinarith [hA, hB]
      have hk_le : k ≤ B * B := by
        by_contra hnotle
        have hgt : B * B < k := lt_of_not_ge hnotle
        have hkZ : (A:ℤ)*(A:ℤ) + (B:ℤ)*(B:ℤ) = (k:ℤ)*((A:ℤ)*(B:ℤ)+1) := by
          exact_mod_cast hk_eq
        have hgtZ : (B:ℤ)*(B:ℤ) < (k:ℤ) := by exact_mod_cast hgt
        have hAposZ : (0:ℤ) < (A:ℤ) := by exact_mod_cast hA
        have hBposZ : (0:ℤ) < (B:ℤ) := by exact_mod_cast hB
        have hB1Z : (1:ℤ) ≤ (B:ℤ) := by exact_mod_cast hB
        have hidZ : (A:ℤ)*((k:ℤ)*(B:ℤ) - (A:ℤ)) = (B:ℤ)*(B:ℤ) - (k:ℤ) := by
          nlinarith [hkZ]
        have hkBltA_Z : (k:ℤ)*(B:ℤ) < (A:ℤ) := by
          have hprodneg : (A:ℤ)*((k:ℤ)*(B:ℤ) - (A:ℤ)) < 0 := by
            nlinarith [hidZ, hgtZ]
          by_contra hle
          push_neg at hle
          have hnonneg : 0 ≤ (A:ℤ)*((k:ℤ)*(B:ℤ) - (A:ℤ)) := by
            exact mul_nonneg hAposZ.le (by linarith)
          linarith
        have hkBltA : k * B < A := by
          exact_mod_cast hkBltA_Z
        let t : ℕ := A - k * B
        have ht_pos : 0 < t := by
          dsimp [t]
          omega
        have htZ : (t:ℤ) = (A:ℤ) - (k:ℤ)*(B:ℤ) := by
          dsimp [t]
          have hle : k*B ≤ A := le_of_lt hkBltA
          rw [Nat.cast_sub hle]
          simp only [Nat.cast_mul]
        have hAtZ : (A:ℤ)*(t:ℤ) = (k:ℤ) - (B:ℤ)*(B:ℤ) := by
          nlinarith [hidZ, htZ]
        have ht_ge1 : (1:ℤ) ≤ (t:ℤ) := by exact_mod_cast ht_pos
        have hk_ge : (A:ℤ) + (B:ℤ)*(B:ℤ) ≤ (k:ℤ) := by
          nlinarith [hAtZ, ht_ge1, hAposZ]
        have hAB1pos : 0 < (A:ℤ)*(B:ℤ) + 1 := by nlinarith [hAposZ, hBposZ]
        have hineq : ((A:ℤ)+(B:ℤ)*(B:ℤ))*((A:ℤ)*(B:ℤ)+1) ≤ (A:ℤ)*(A:ℤ)+(B:ℤ)*(B:ℤ) := by
          have hm := mul_le_mul_of_nonneg_right hk_ge hAB1pos.le
          nlinarith [hm, hkZ]
        have hAB3pos : 0 < (A:ℤ)*(B:ℤ)^3 := by positivity
        nlinarith [hineq, hAposZ, hB1Z, hBposZ, hAB3pos]
      have hprod_nonneg : 0 ≤ (B:ℤ)*(B:ℤ) - (k:ℤ) := by
        have : (k:ℤ) ≤ (B:ℤ)*(B:ℤ) := by exact_mod_cast hk_le
        linarith
      have hkBgeA_Z : (A:ℤ) ≤ (k:ℤ)*(B:ℤ) := by
        have hkZ : (A:ℤ)*(A:ℤ)+(B:ℤ)*(B:ℤ) = (k:ℤ)*((A:ℤ)*(B:ℤ)+1) := by exact_mod_cast hk_eq
        have hidZ : (A:ℤ)*((k:ℤ)*(B:ℤ)-(A:ℤ)) = (B:ℤ)*(B:ℤ)-(k:ℤ) := by nlinarith [hkZ]
        have hAposZ : (0:ℤ)<(A:ℤ) := by exact_mod_cast hA
        by_contra hlt
        push_neg at hlt
        have hneg : (k:ℤ)*(B:ℤ)-(A:ℤ) < 0 := by linarith
        have hprodneg : (A:ℤ)*((k:ℤ)*(B:ℤ)-(A:ℤ)) < 0 := mul_neg_of_pos_of_neg hAposZ hneg
        linarith [hidZ, hprod_nonneg, hprodneg]
      have hkBgeA : A ≤ k * B := by exact_mod_cast hkBgeA_Z
      let A' : ℕ := k * B - A
      have hA'_add : A + A' = k * B := by
        dsimp [A']
        omega
      have hA'_add' : A' + A = k * B := by omega
      have hA'_mul : A * A' = B * B - k := by
        have hkZ : (A:ℤ)*(A:ℤ)+(B:ℤ)*(B:ℤ) = (k:ℤ)*((A:ℤ)*(B:ℤ)+1) := by exact_mod_cast hk_eq
        have hA'Z : (A':ℤ) = (k:ℤ)*(B:ℤ) - (A:ℤ) := by
          dsimp [A']
          rw [Nat.cast_sub hkBgeA]
          simp only [Nat.cast_mul]
        have hprodZ : (A:ℤ)*(A':ℤ) = (B:ℤ)*(B:ℤ) - (k:ℤ) := by
          nlinarith [hkZ, hA'Z]
        have hsubcast : ((B * B - k : ℕ) : ℤ) = (B:ℤ)*(B:ℤ) - (k:ℤ) := by
          rw [Nat.cast_sub hk_le]
          simp only [Nat.cast_mul]
        have hcast : ((A * A' : ℕ) : ℤ) = ((B * B - k : ℕ) : ℤ) := by
          rw [Nat.cast_mul, hsubcast]
          exact hprodZ
        exact_mod_cast hcast
      have hA'_lt : A' < A := by
        have h1 : A * A' < A * A := by
          calc
            A * A' = B * B - k := hA'_mul
            _ < B * B := by omega
            _ ≤ A * A := by
              exact Nat.mul_le_mul hBA hBA
        exact (Nat.mul_lt_mul_left hA).mp h1
      have hA'_eq : A' * A' + B * B = k * (A' * B + 1) := by
        have hB2 : B * B = A * A' + k := by omega
        calc
          A' * A' + B * B = A' * A' + (A * A' + k) := by rw [hB2]
          _ = A' * (A' + A) + k := by ring
          _ = A' * (k * B) + k := by rw [hA'_add']
          _ = k * (A' * B + 1) := by ring
      by_cases hA'0 : A' = 0
      · have hk_sq : k = B * B := by
          have := hA'_mul
          rw [hA'0, mul_zero] at this
          omega
        refine ⟨B, ?_⟩
        rw [hk_sq] at hk_eq
        simpa [sq] using hk_eq
      · have hA'pos : 0 < A' := Nat.pos_of_ne_zero hA'0
        have hdiv' : (A' * B + 1) ∣ (A' * A' + B * B) := by
          refine ⟨k, ?_⟩
          rw [hA'_eq, mul_comm]
        have hsum_lt : A' + B < s := by
          rw [← hsum]
          omega
        have hres := ih (A' + B) hsum_lt A' B hA'pos hB rfl hdiv'
        rcases hres with ⟨c, hc⟩
        have hcancel : k = c * c := by
          have h1 : k * (A' * B + 1) = c * c * (A' * B + 1) := by
            rw [← hA'_eq, hc]
          have hD : A' * B + 1 ≠ 0 := by positivity
          exact mul_right_cancel₀ hD h1
        refine ⟨c, ?_⟩
        rw [hk_eq, hcancel]
    intro a b ha hb hsum hdiv
    by_cases hle : b ≤ a
    · exact step a b ha hb hle hsum hdiv
    · have hle' : a ≤ b := le_of_lt (lt_of_not_ge hle)
      have hsum' : b + a = s := by omega
      have hdiv' : (b * a + 1) ∣ (b * b + a * a) := by
        simpa [mul_comm, add_comm] using hdiv
      have res := step b a hb ha hle' hsum' hdiv'
      rcases res with ⟨c, hc⟩
      refine ⟨c, ?_⟩
      simpa [mul_comm, add_comm] using hc
  exact hP (a + b) a b ha hb rfl hdiv
