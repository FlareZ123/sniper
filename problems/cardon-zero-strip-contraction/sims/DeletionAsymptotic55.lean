import Std

namespace Deletion55

-- The near part of the Poisson convolution: multiply the claimed bound
-- (1-t)^(-2) <= 1+6t by the positive denominator.
theorem near_polynomial (t : Rat) (h0 : 0 <= t) (h1 : t <= 1/2) :
    1 <= (1+6*t)*(1-t)*(1-t) := by
  have h2 : 0 <= 1-2*t := by grind
  have h3 : 0 <= 4-3*t := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg h0 h2) h3
  have he : (1+6*t)*(1-t)*(1-t)-1 = t*(1-2*t)*(4-3*t) := by grind
  grind

-- Optimizing A/a - K/a^2: the claimed upper bound is attained at a=2K/A.
theorem optimize_quadratic (A K u : Rat) (_hK : 0 < K) :
    4*K*(A*u-K*u*u) <= A*A := by
  have hsq : 0 <= (A-2*K*u)*(A-2*K*u) := by
    by_cases h : 0 <= A-2*K*u
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= -(A-2*K*u) := by grind
      have := Rat.mul_nonneg h' h'
      grind
  grind

-- Weighted Poisson inequality implies the pointwise deletion estimate,
-- in a denominator-cleared form; no transcendental formalization claimed.
theorem weighted_bound (a L b K h : Rat)
    (_ha : 0 < a) (_hL : 0 < L)
    (H : 4*h*a <= L*(a*a*b+K)) :
    4*h*a-L*K <= L*a*a*b := by grind

-- Rigidity cost gap: equality in the truncation bound forces each
-- nonnegative deficit to vanish.
theorem deficit_zero (x y z : Rat) (hx : 0 <= x) (hy : 0 <= y)
    (hz : 0 <= z) (h : x+y+z=0) : x=0 /\ y=0 /\ z=0 := by grind

#print axioms near_polynomial
#print axioms optimize_quadratic
#print axioms weighted_bound
#print axioms deficit_zero
end Deletion55
