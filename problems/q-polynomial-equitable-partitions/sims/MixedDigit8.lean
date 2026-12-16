import Std

namespace Agent8.MixedDigit

/-- A list of ternary digits has sum between zero and twice its length. -/
theorem ternary_sum (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 2) :
    0 ≤ xs.sum ∧ xs.sum ≤ 2 * (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 ≤ x ∧ x ≤ 2 := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Int.natCast_succ]
    omega

/-- Equal-size signed halves of an alternating sum give the digit bound. -/
theorem signed_halves (xs ys : List Int) (hlen : xs.length = ys.length)
    (hx : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 2)
    (hy : ∀ y ∈ ys, 0 ≤ y ∧ y ≤ 2) :
    -(2 * (xs.length : Int)) ≤ xs.sum - ys.sum ∧
      xs.sum - ys.sum ≤ 2 * (xs.length : Int) := by
  have h1 := ternary_sum xs hx
  have h2 := ternary_sum ys hy
  omega

/-- A bounded multiple of a larger positive modulus is zero. -/
theorem bounded_multiple_zero (a m b : Int) (hb : 0 ≤ b)
    (hm : b < m) (ha : -b ≤ a ∧ a ≤ b) (hd : m ∣ a) : a = 0 := by
  obtain ⟨k, hk⟩ := hd
  have hp : 0 < m := by omega
  by_cases h : k = 0
  · simp [hk, h]
  · by_cases hneg : k < 0
    · have hmul := Int.mul_le_mul_of_nonneg_left (show k ≤ -1 by omega) (show 0 ≤ m by omega)
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 1 ≤ k by omega) (show 0 ≤ m by omega)
      omega

/-- Extrema compression: bounding the max of two nonempty parts is exactly
    bounding both; the analogous minimum witness follows if both are bounded. -/
theorem max_bound (a b c : Nat) : max a b ≤ c ↔ a ≤ c ∧ b ≤ c := by omega

theorem min_witness (a b c : Nat) (ha : c ≤ a) (hb : c ≤ b) :
    min a b = c ↔ a = c ∨ b = c := by omega

#print axioms ternary_sum
#print axioms signed_halves
#print axioms bounded_multiple_zero
#print axioms max_bound
#print axioms min_witness

end Agent8.MixedDigit
