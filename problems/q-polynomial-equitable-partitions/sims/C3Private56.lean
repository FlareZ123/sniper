import Lean

/-! Finite arithmetic used in the three-private-prime C3 reduction.
    The analytic Fourier/coatom implications are stated and proved in the
    accompanying manuscript; this file kernel-checks the small-prime
    classification needed to isolate the exceptional {3,5,r} pattern. -/

theorem odd_pair_product_le_16_eq_3_5 {a b : Nat}
    (ha : a % 2 = 1) (hb : b % 2 = 1)
    (ha3 : 3 <= a) (hb3 : 3 <= b)
    (hab : a ≠ b) (hprod : a * b <= 16) :
    (a = 3 ∧ b = 5) ∨ (a = 5 ∧ b = 3) := by
  have ha7 : a < 7 := by
    by_cases h : 7 <= a
    · have hmul : 7 * 3 <= a * b := Nat.mul_le_mul h hb3
      omega
    · omega
  have hb7 : b < 7 := by
    by_cases h : 7 <= b
    · have hmul : 3 * 7 <= a * b := Nat.mul_le_mul ha3 h
      omega
    · omega
  have ha_cases : a = 3 ∨ a = 5 := by omega
  have hb_cases : b = 3 ∨ b = 5 := by omega
  rcases ha_cases with ha3' | ha5' <;> rcases hb_cases with hb3' | hb5' <;> simp_all

theorem three_odd_distinct_has_large_complement
    {p q r : Nat}
    (hp : p % 2 = 1) (hq : q % 2 = 1) (hr : r % 2 = 1)
    (hp3 : 3 <= p) (hq3 : 3 <= q) (hr3 : 3 <= r)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) :
    (q * r > 16) ∨ (p * r > 16) := by
  by_cases hqrgt : q * r > 16
  · exact Or.inl hqrgt
  · have hqrle : q * r <= 16 := by omega
    by_cases hprgt : p * r > 16
    · exact Or.inr hprgt
    · have hprle : p * r <= 16 := by omega
      have hqr' := odd_pair_product_le_16_eq_3_5 hq hr hq3 hr3 hqr hqrle
      have hpr' := odd_pair_product_le_16_eq_3_5 hp hr hp3 hr3 hpr hprle
      rcases hqr' with ⟨hqa, hra⟩ | ⟨hqa, hra⟩ <;>
        rcases hpr' with ⟨hpa, hprr⟩ | ⟨hpa, hprr⟩ <;> omega

#print axioms odd_pair_product_le_16_eq_3_5

theorem residual_private_sizes_classification
    {a b c : Nat}
    (ha : 1 <= a) (hb : 1 <= b) (hc : 1 <= c)
    (hab : a <= b) (hbc : b <= c)
    (hsum : a + b + c <= 5)
    (hnot : ¬ (a = 1 ∧ b = 1 ∧ c = 1)) :
    (a = 1 ∧ b = 1 ∧ c = 2) ∨
    (a = 1 ∧ b = 1 ∧ c = 3) ∨
    (a = 1 ∧ b = 2 ∧ c = 2) := by
  have ha1 : a = 1 := by omega
  subst a
  by_cases hb1 : b = 1
  · subst b
    have hc23 : c = 2 ∨ c = 3 := by omega
    rcases hc23 with hc2 | hc3
    · exact Or.inl ⟨rfl, rfl, hc2⟩
    · exact Or.inr (Or.inl ⟨rfl, rfl, hc3⟩)
  · have hb2 : b = 2 := by omega
    subst b
    have hc2 : c = 2 := by omega
    exact Or.inr (Or.inr ⟨rfl, rfl, hc2⟩)

#print axioms odd_pair_product_le_16_eq_3_5
#print axioms three_odd_distinct_has_large_complement
#print axioms residual_private_sizes_classification


theorem odd_prime_le_16_cases {p : Nat}
    (hp : Nat.Prime p) (hodd : p % 2 = 1)
    (hp3 : 3 <= p) (hp16 : p <= 16) :
    p = 3 ∨ p = 5 ∨ p = 7 ∨ p = 11 ∨ p = 13 := by
  interval_cases p <;> norm_num [Nat.Prime] at *

#print axioms odd_prime_le_16_cases


theorem scalar_C3_S_eq_neg5 {S : Int}
    (hlo : -6 <= S) (hhi : S <= 6)
    (hmod3 : S % 3 = 1) (hmod5 : S % 5 = 0)
    (hne : S != 0) : S = -5 := by
  omega

theorem scalar_C3_final_digit_contradiction {m2 m3 : Int}
    (hm2lo : -3 <= m2) (hm2hi : m2 <= 3)
    (hm3 : m3 = 0)
    (hstep : 12 = 3 * (m2 - m3)) : False := by
  omega

#print axioms scalar_C3_S_eq_neg5
#print axioms scalar_C3_final_digit_contradiction
