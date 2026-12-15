import Std

namespace ScalarFreeSlab100

/-- The two anchored differences of the sum of two binary indicators. -/
theorem digit_bound (a b c d : Int)
    (ha : 0 ≤ a ∧ a ≤ 2) (hb : 0 ≤ b ∧ b ≤ 2)
    (hc : 0 ≤ c ∧ c ≤ 2) (hd : 0 ≤ d ∧ d ≤ 2) :
    -4 ≤ a - b - c + d ∧ a - b - c + d ≤ 4 := by omega

theorem large_modulus_digit_zero (q z : Int) (hq : 5 ≤ q)
    (hz : -4 ≤ z ∧ z ≤ 4) (div : q ∣ z) : z = 0 := by
  obtain ⟨k,hk⟩ := div
  by_cases hk0 : k = 0
  · simp [hk,hk0]
  · by_cases hp : 0 < k
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 1 ≤ k by omega) (show 0 ≤ q by omega)
      simp at hmul
      omega
    · have hn : k ≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hn (show 0 ≤ q by omega)
      simp at hm
      omega

/-- A flat consecutive-pair alphabet gives constant trace in any additive
residue type. -/
theorem flat_trace {A : Type} [Add A] (comm : ∀ a b : A, a + b = b + a)
    (f : Nat → A) (H : Nat)
    (flat : ∀ i, 0 < i → i+1 ≤ H →
      (f i = f 1 ∧ f (i+1) = f 2) ∨ (f i = f 2 ∧ f (i+1) = f 1))
    (i : Nat) (hi : 0 < i) (hH : i+1 ≤ H) : f i + f (i+1) = f 1 + f 2 := by
  rcases flat i hi hH with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · rw [h1,h2]
  · rw [h1,h2,comm (f 2) (f 1)]

/-- Adjacent mixed grades have different integral traces. -/
theorem adjacent_trace (f : Nat → Int) (i : Nat)
    (distinct : f i ≠ f (i+2)) : f i + f (i+1) ≠ f (i+1) + f (i+2) := by
  omega

/-- Replacing one unit-covering first factor by two lifts bounds the original
length by one more than the chosen unit lift. This combines with mixed
immediacy to bound every label by four when all joint lifts have minimum two. -/
theorem lift_top_bound (l h lu : Nat) (hl : l ≤ lu+1) (hu : lu ≤ 2)
    (hm : h = l+1) : h ≤ 4 := by omega

theorem high_scalar_lift (s l h : Nat) (hs : 5 ≤ s) (hl : s ≤ l+1)
    (hm : h = l+1) : 5 ≤ h := by omega

/-- A terminal two-primary state of minimum at least three cannot lie within
the primary-order coverage of a single first orbit. -/
theorem order_gap (l r k : Nat) (hl : 3 ≤ l)
    (coverage : k ≤ r → l ≤ 2) : r < k := by omega

/-- If a common first orbit covers all the retained primary coordinates,
a two-letter representation contradicts the terminal descending cut. -/
theorem retained_cover_impossible (l : Nat) (hi : 3 ≤ l) (two : l ≤ 2) : False := by omega

#print axioms digit_bound
#print axioms large_modulus_digit_zero
#print axioms flat_trace
#print axioms adjacent_trace
#print axioms lift_top_bound
#print axioms high_scalar_lift
#print axioms order_gap
#print axioms retained_cover_impossible

end ScalarFreeSlab100
