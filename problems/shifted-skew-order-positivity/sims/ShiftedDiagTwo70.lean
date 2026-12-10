import Std
import Lean

/-! Agent 70: scalar certificate for the two-diagonal-cell positivity theorem.
The lattice-path and beta integration arguments are given in the manuscript. -/
set_option warningAsError true
namespace ShiftedDiagTwo70

theorem stop_bound (x F S : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (hS : 0 ≤ S) (hSF : S ≤ F) : (2*x-1)*S ≤ x*F := by
  by_cases h : 0 ≤ 2*x-1
  · have h1 := Rat.mul_le_mul_of_nonneg_left hSF h
    have h2 := Rat.mul_le_mul_of_nonneg_right (show 2*x-1 ≤ x by grind) (show 0 ≤ F by grind)
    grind
  · have h1 := Rat.mul_le_mul_of_nonneg_right (show 2*x-1 ≤ 0 by grind) hS
    have h2 := Rat.mul_nonneg hx0 (show 0 ≤ F by grind)
    grind

theorem stop_budget (x F S : Rat) (hx : x < 1)
    (h : (1-x)*S ≤ (1-x)*F) : S ≤ F := by
  exact Rat.le_of_mul_le_mul_left h (by grind)

theorem beta_difference (a s R W U V L : Rat)
    (hR : R = a-s-1) (ha : 0 < a+L) (hRp : 0 < R)
    (hU : R*U = a*(1-W)) (hV : (a+L)*V = W*a) :
    (s+1)*(1-W)/R + W*(a-L)/(a+L) - (U-1+V) = V := by
  have hRn : R ≠ 0 := by grind
  have han : a+L ≠ 0 := by grind
  have h1 : (s+1)*(1-W)/R = U-(1-W) := by grind
  have h2 : W*(a-L)/(a+L) = 2*V-W := by grind
  grind

theorem strict_lower (W a L : Rat) (hw : 0 < W) (ha : 0 < a) (hL : 0 ≤ L) :
    0 < W*a/(a+L) := by
  rw [Rat.div_def]
  exact Rat.mul_pos (Rat.mul_pos hw ha) (Rat.inv_pos.mpr (by grind))

theorem positive_from_budget (late upper v actual : Rat)
    (h : late-upper=v) (hv : 0 < v) (ha : late-upper ≤ actual) : 0 < actual := by grind

#print axioms stop_bound
#print axioms stop_budget
#print axioms beta_difference
#print axioms strict_lower
#print axioms positive_from_budget
end ShiftedDiagTwo70
