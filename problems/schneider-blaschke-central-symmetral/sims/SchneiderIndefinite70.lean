import Lean

/-- A negative product forces the two factors to have opposite strict signs. -/
theorem negative_product_opposite_signs (a b : Int) (h : a * b < 0) :
    (a < 0 ∧ 0 < b) ∨ (0 < a ∧ b < 0) := by
  by_cases ha : a < 0
  · left
    constructor
    · exact ha
    · by_cases hb : 0 < b
      · exact hb
      · have hb0 : b ≤ 0 := Int.le_of_not_gt hb
        have ha0 : 0 ≤ -a := Int.le_of_lt (Int.neg_pos.mpr ha)
        have hb1 : 0 ≤ -b := Int.neg_nonneg.mpr hb0
        have hnon : 0 ≤ (-a) * (-b) := Int.mul_nonneg ha0 hb1
        have hnon' : 0 ≤ a * b := by simpa [Int.neg_mul, Int.mul_neg] using hnon
        omega
  · have ha0 : 0 ≤ a := Int.le_of_not_gt ha
    right
    constructor
    · by_cases hapos : 0 < a
      · exact hapos
      · have az : a = 0 := by omega
        subst a
        simp at h
    · by_cases hb : b < 0
      · exact hb
      · have hb0 : 0 ≤ b := by omega
        have hnon : 0 ≤ a * b := Int.mul_nonneg ha0 hb0
        omega

/-- At diag(a,b,0), the first two diagonal entries of the Newton transform
    tr(A) I - A are b and a, hence have opposite signs. -/
theorem newton_diagonal_indefinite (a b : Int) (h : a * b < 0) :
    (b < 0 ∧ 0 < a) ∨ (0 < b ∧ a < 0) := by
  rcases negative_product_opposite_signs a b h with hab | hab
  · exact Or.inr ⟨hab.2, hab.1⟩
  · exact Or.inl ⟨hab.2, hab.1⟩


/-- A trace-zero pair has equal and opposite entries; their square is the
    negative of their product. -/
theorem trace_zero_pair_square (a b : Int) (h : a + b = 0) :
    a * a = -(a * b) := by
  have hb : b = -a := by omega
  subst b
  simp [Int.mul_neg]
