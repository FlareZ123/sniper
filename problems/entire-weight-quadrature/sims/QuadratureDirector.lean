import Std

namespace ExactQuadratureDirector

-- These are the scalar inequalities used in the Banach-space argument.
-- Analytic localization and infinite-dimensional convergence are not formalized here.
theorem residual_norm_bound (M : Rat) (h : M <= 1 + (1/16 : Rat) + M/16) :
    M <= 17/15 := by grind

theorem positive_error_bound (D : Rat) (h : D <= (1/8 : Rat) + (1+D)/16) :
    D <= 1/5 := by grind

theorem positive_coeff (c D : Rat) (h : 1-D <= c) (hD : D <= 1/5) :
    4/5 <= c := by grind

theorem invariant_interval (x e : Rat) (hlo : -(1/8 : Rat) <= e)
    (hhi : e <= 1/8) (hxl : -(1/16 : Rat) * (6/5) <= x)
    (hxu : x <= (1/16 : Rat) * (6/5)) :
    4/5 <= 1-e-x ∧ 1-e-x <= 6/5 := by grind

#print axioms residual_norm_bound
#print axioms positive_error_bound
#print axioms positive_coeff
#print axioms invariant_interval
end ExactQuadratureDirector
