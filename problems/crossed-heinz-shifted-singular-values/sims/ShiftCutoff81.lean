import Std
namespace ShiftCutoff81
-- Algebraic checks only; real powers, operator concavity, and spectral
-- min-max are justified in the accompanying analytic manuscript.
theorem residual_factor (x y : Rat) :
    x + y - x*y = 1 - (x-1)*(y-1) := by grind
theorem residual_upper_same_side (x y : Rat)
    (h : (0 <= x-1) ∧ (0 <= y-1) ∨ (x-1 <= 0) ∧ (y-1 <= 0)) :
    x+y-x*y <= 1 := by
  have hpos : 0 <= (x-1)*(y-1) := by
    rcases h with h | h
    · exact Rat.mul_nonneg h.1 h.2
    · have hp := Rat.mul_nonneg (show 0 <= 1-x by grind) (show 0 <= 1-y by grind)
      grind
  have hf := residual_factor x y
  grind
theorem residual_nonneg_four (x y : Rat) (hx : 0 <= x) (hy : 0 <= y)
    (hxy : x*y <= 4) : 0 <= x+y-x*y := by
  have hprod := Rat.mul_nonneg hx hy
  have hsq : 0 <= (x-y)^2 := by
    by_cases h : 0 <= x-y
    · exact Rat.pow_nonneg h
    · have hpos := Rat.mul_nonneg (show 0 <= y-x by grind) (show 0 <= y-x by grind)
      grind
  have h1 : (x*y)^2 <= 4*(x*y) := by
    have h := Rat.mul_le_mul_of_nonneg_right hxy hprod
    grind
  have h2 : (x*y)^2 <= (x+y)^2 := by grind
  by_cases hn : 0 <= x+y-x*y
  · exact hn
  · have hlt : x+y < x*y := by grind
    have hs : 0 < x*y+x+y := by grind
    have h := Rat.mul_lt_mul_of_pos_right hlt hs
    grind
-- A rational t=1/3 cutoff test: root variable x=8/5 gives lambda=512/125>4.
theorem cube_residual_lower : (0:Rat) < (8/5)+(8/5)^2-(8/5)^3 := by grind
theorem cube_cutoff_above_four : (4:Rat) < (8/5)^3 := by grind
-- The endpoint quadratic in x=R^{-t}, with R>4, has its two roots
-- symmetric about 1/2.  Algebraic clearing avoids formalizing logarithms.
theorem endpoint_quadratic (R x : Rat) :
    (R*x)*x+1-R*x = R*x^2-R*x+1 := by grind
theorem endpoint_discriminant (R x : Rat) :
    4*(R*x^2-R*x+1) = R*(2*x-1)^2+4-R := by grind
theorem endpoint_pair_deviation (a b v : Rat) :
    (a-b)^2+4*v = (a+b)^2-4*a*b+4*v := by grind
#print axioms residual_factor
#print axioms residual_upper_same_side
#print axioms residual_nonneg_four
#print axioms cube_residual_lower
#print axioms cube_cutoff_above_four
#print axioms endpoint_quadratic
#print axioms endpoint_discriminant
#print axioms endpoint_pair_deviation
end ShiftCutoff81
