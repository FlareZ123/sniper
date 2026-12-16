import Std

set_option warningAsError true

/-- The arithmetic bound after clearing positive averaging denominators. -/
theorem digit_sum_bounds (M : Int) (xs : List Int)
    ( _hm : 0 ≤ M) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ M) :
    0 ≤ xs.sum ∧ xs.sum ≤ (xs.length : Int) * M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp only [List.sum_cons, List.length_cons, Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

/-- Two equally sized signed digit lists give the sharp centered bound. -/
theorem balanced_digit_bounds (M : Int) (xs ys : List Int) (hm : 0 ≤ M)
    (hxs : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ M)
    (hys : ∀ y ∈ ys, 0 ≤ y ∧ y ≤ M) (he : xs.length = ys.length) :
    -((xs.length : Int) * M) ≤ xs.sum - ys.sum ∧
      xs.sum - ys.sum ≤ (xs.length : Int) * M := by
  have hx := digit_sum_bounds M xs hm hxs
  have hy := digit_sum_bounds M ys hm hys
  rw [← he] at hy
  omega

/-- A multiple of a modulus exceeding the centered digit bound is zero. -/
theorem large_modulus_digit_zero (m z k B : Int) (h : B < m)
    (hm : 0 ≤ B) (hz : z = m * k) (hl : -B ≤ z) (hu : z ≤ B) : z = 0 := by
  rcases Int.lt_trichotomy k 0 with hk | hk | hk
  · have hk' : k ≤ -1 := by omega
    have H := Int.mul_le_mul_of_nonneg_left hk' (show 0 ≤ m by omega)
    rw [Int.mul_neg, Int.mul_one] at H
    omega
  · simp [hk] at hz
    exact hz
  · have hk' : 1 ≤ k := by omega
    have H := Int.mul_le_mul_of_nonneg_left hk' (show 0 ≤ m by omega)
    rw [Int.mul_one] at H
    omega

#print axioms digit_sum_bounds
#print axioms balanced_digit_bounds
#print axioms large_modulus_digit_zero
