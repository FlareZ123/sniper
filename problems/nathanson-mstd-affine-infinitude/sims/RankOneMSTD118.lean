import Std

namespace RankOneMSTD118

-- The energy comparison with ONE singleton unsigned difference, unlike
-- the noncollinear classification which assumes two singleton differences.
theorem ten_point_symmetric_triple (p E S : Int)
    (low2 : 91 - 3*p ≤ E) (low3 : 138 - 6*p ≤ E)
    (sum_deficit : S ≤ 53 - 2*p) (no_triple : E ≤ 2*S) : False := by omega

theorem lower2_singleton (m : Int) (hm : 1 ≤ m) : 2*m-3 ≤ m*(m-1)/2 := by
  have h : 0 ≤ (m-2)*(m-3) := by
    by_cases h : m ≤ 2
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h ⊢
  omega

theorem lower3_singleton (m : Int) (hm : 1 ≤ m) : 3*m-6 ≤ m*(m-1)/2 := by
  have h : 0 ≤ (m-3)*(m-4) := by
    by_cases h : m ≤ 3
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h ⊢
  omega

-- Off-diagonal multiplicity b<=2 and at most one diagonal a imply
-- each sum class contributes at most twice its number of mergers.
theorem no_triple_class_bound (a b : Nat) (ha : a ≤ 1) (hb : b ≤ 2)
    (h : 0 < a+b) : b*(b-1)+a*b ≤ 2*(a+b-1) := by
  have ha' : a = 0 ∨ a = 1 := by omega
  have hb' : b = 0 ∨ b = 1 ∨ b = 2 := by omega
  rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl | rfl <;> decide

-- Bound for modular rank faithfulness: square the Hadamard bound
-- for 9 rows of squared norm <=8; p exceeds every nonzero minor.
theorem minor_margin : 8^9 < 65521^2 := by decide

-- All maximal minors of the 8x9 witness equations have absolute value <=4096.
theorem cofactor_bound : 8^8 = 4096^2 := by decide

#print axioms ten_point_symmetric_triple
#print axioms lower2_singleton
#print axioms lower3_singleton
#print axioms no_triple_class_bound
#print axioms minor_margin
#print axioms cofactor_bound
end RankOneMSTD118
