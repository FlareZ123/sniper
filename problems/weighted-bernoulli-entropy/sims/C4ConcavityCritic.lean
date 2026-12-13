import Lean
open Rat

/-! Rational algebra for the analytic C4 curvature argument.
No logarithm, differentiation, probability or interval traversal is formalized here. -/

theorem sq_nonneg_rat (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have hn : 0 ≤ -x := by grind
    have h : 0 ≤ (-x)^2 := Rat.pow_nonneg hn
    have he : (-x)^2 = x^2 := by grind
    rw [he] at h
    exact h

theorem k2_identity (x : Rat) :
    (1+3*x)*(1+x)^2-9*x = (1-2*x)^2+3*x^2+3*x^3 := by
  grind

theorem high_k_identity (x : Rat) :
    27*(1+x)^4-256*x = (3*x-1)^2*(3*x^2+14*x+27) := by
  grind

theorem k2_bound (x : Rat) (hx : 0 ≤ x) :
    9*x ≤ (1+3*x)*(1+x)^2 := by
  apply (Rat.le_iff_sub_nonneg _ _).mpr
  rw [k2_identity]
  exact Rat.add_nonneg (Rat.add_nonneg (sq_nonneg_rat _) (Rat.mul_nonneg (by decide : (0:Rat) ≤ 3) (Rat.pow_nonneg hx))) (Rat.mul_nonneg (by decide : (0:Rat) ≤ 3) (Rat.pow_nonneg hx))

theorem high_k_bound (x : Rat) (hx : 0 ≤ x) :
    256*x ≤ 27*(1+x)^4 := by
  apply (Rat.le_iff_sub_nonneg _ _).mpr
  rw [high_k_identity]
  exact Rat.mul_nonneg (sq_nonneg_rat _) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg (by decide : (0:Rat) ≤ 3) (Rat.pow_nonneg hx)) (Rat.mul_nonneg (by decide : (0:Rat) ≤ 14) hx)) (by decide))

theorem scalar_balanced : (1:Rat)/8 < 4/27 := by grind

theorem scalar_high_y_t_ge : (3584:Rat)/2^40 + 180224/2^20 < 1 := by grind

theorem scalar_high_y_t_lt : (132:Rat)*40/2^40 + 4352*40*(5/8)^40 < 1 := by grind

theorem scalar_high_z : (76850:Rat)/2^20 < 1 := by grind

theorem scalar_near_fair : (4240:Rat)/128^2+7168/128^4 < 1 := by grind

theorem scalar_small_y : (4765:Rat)/128^2 < 15/16 := by grind

theorem scalar_endpoint : (709:Rat)/960 < 49/64 := by grind

#print axioms sq_nonneg_rat
#print axioms k2_identity
#print axioms high_k_identity
#print axioms k2_bound
#print axioms high_k_bound
#print axioms scalar_balanced
#print axioms scalar_high_y_t_ge
#print axioms scalar_high_y_t_lt
#print axioms scalar_high_z
#print axioms scalar_near_fair
#print axioms scalar_small_y
#print axioms scalar_endpoint
