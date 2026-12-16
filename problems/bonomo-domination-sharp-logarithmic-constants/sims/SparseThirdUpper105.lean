import Lean
import Std
namespace SparseThirdUpper105

-- The endpoint quadratic is strictly increasing for J>=2 when B>1/3.
theorem endpoint_quadratic (B J : Rat) (hB : 1/3 < B) (hJ : 2 ≤ J) :
    0 < B*J*J-J+1-B := by
  have h1 := Rat.mul_nonneg (show 0 ≤ J-2 by grind) (show 0 ≤ J+2 by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ B by grind) (show 0 ≤ (J-2)*(J+2) by exact h1)
  have h3 := Rat.mul_nonneg (show 0 ≤ J-2 by grind) (show 0 ≤ B*(J+2)-1 by
    have hb := Rat.mul_nonneg (show 0 ≤ B-1/3 by grind) (show 0 ≤ J+2 by grind)
    grind)
  have he : B*J*J-J+1-B = (J-2)*(B*(J+2)-1)+3*B-1 := by grind
  grind

-- At the truncated tail, the worst case is zero available one-jump tail.
theorem truncated_tail (J w h D B : Rat) (hJ : 1 ≤ J)
    (hquad : 0 ≤ B*J*J-J+D+h) :
    w+J-D ≤ J*(if 0 ≤ w+h then w+h else 0)+B*J*J := by
  by_cases hh : 0 ≤ w+h
  · rw [ite_eq_left hh]
    have hp := Rat.mul_nonneg (show 0 ≤ J-1 by grind) hh
    grind
  · rw [ite_eq_right hh]
    grind

-- The leading cost is one, and the third coefficient pays the pair loss.
theorem cost_identity (b D k : Rat) (hb : b*b=2) :
    b*(1-D)+b*b*b/6+k = b*(4/3-D)+k := by grind

theorem exact_pair_coefficient (b : Rat) (hb : b*b=2) :
    b*(7/3)+b*b*b/18 = b*(22/9) := by grind

#print axioms endpoint_quadratic
#print axioms truncated_tail
#print axioms cost_identity
#print axioms exact_pair_coefficient
end SparseThirdUpper105
