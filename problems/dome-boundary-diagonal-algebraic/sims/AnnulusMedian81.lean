import Lean
import Std

namespace AnnulusMedian81
open Lean.Grind Std

section Ordered
variable {K : Type} [LE K] [LT K] [IsLinearOrder K] [LawfulOrderLT K] [OrderedRing K]

theorem sorted_median_square_bound (a b c : K)
    (hab : a ≤ b) (hbc : b ≤ c) (hsum : a+b+c=0)
    (hsq : 2*(a^2+b^2+c^2) ≤ 1) :
    12*b^2 ≤ 1 := by
  by_cases hb : 0 ≤ b
  · have hc0 : 0 ≤ c := by grind
    have ha2 : a ≤ -2*b := by grind
    have ha0 : a ≤ 0 := by grind
    have hneg2 : -2*b ≤ 0 := by grind
    have hleft := OrderedRing.mul_le_mul_of_nonpos_left ha2 hneg2
    have hright := OrderedRing.mul_le_mul_of_nonpos_left ha2 ha0
    have h4 : 4*b^2 ≤ a^2 := by grind
    have hsumc : 0 ≤ b+c := by grind
    have hbcMul := OrderedRing.mul_le_mul_of_nonneg_left hbc hsumc
    have h1 : b^2 ≤ c^2 := by grind
    have htotal : 6*b^2 ≤ a^2+b^2+c^2 := by grind
    have hdouble : 12*b^2 ≤ 2*(a^2+b^2+c^2) := by grind
    exact le_trans hdouble hsq
  · have hb0 : b ≤ 0 := by grind
    have ha0 : a ≤ 0 := by grind
    have hc2 : -2*b ≤ c := by grind
    have hpos2 : 0 ≤ -2*b := by grind
    have hleft := OrderedRing.mul_le_mul_of_nonpos_left hab (by grind : a+b ≤ 0)
    have h1 : b^2 ≤ a^2 := by grind
    have hsumc : 0 ≤ c-2*b := by grind
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left hc2 hsumc
    have h4 : 4*b^2 ≤ c^2 := by grind
    have htotal : 6*b^2 ≤ a^2+b^2+c^2 := by grind
    have hdouble : 12*b^2 ≤ 2*(a^2+b^2+c^2) := by grind
    exact le_trans hdouble hsq

theorem weighted_face_error_square (a b c : K)
    (hab : a ≤ b) (hbc : b ≤ c) (hsum : a+b+c=0)
    (hsq : 2*(a^2+b^2+c^2) ≤ 1) :
    12*(3*a+4*b+3*c)^2 ≤ 1 := by
  have hm := sorted_median_square_bound a b c hab hbc hsum hsq
  have hlin : 3*a+4*b+3*c=b := by grind
  rw [hlin]
  exact hm
end Ordered

#print axioms AnnulusMedian81.sorted_median_square_bound
#print axioms AnnulusMedian81.weighted_face_error_square

end AnnulusMedian81
