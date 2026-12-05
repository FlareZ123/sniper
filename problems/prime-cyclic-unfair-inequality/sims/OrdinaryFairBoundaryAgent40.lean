import Std
set_option linter.unusedSectionVars false
namespace OrdinaryFairBoundaryAgent40
open Lean.Grind
variable {K : Type} [Field K] [LE K] [LT K] [Std.IsLinearOrder K]
  [Std.LawfulOrderLT K] [OrderedRing K] [IsCharP K 0]

-- Polynomial identity proving the exact sharp ordinary two-entry minimum.
def numerator (t : K) : K := 1 - 4*t + 10*t^2 - 3*t^3
-- Here the correct numerator is defined independently from the rational function.
def stationary (r : K) : K := 7*r^3-8*r^2+7*r-2

theorem factor_difference (t r : K) :
    numerator t * r^2*(1-r) - numerator r*t^2*(1-t) =
    (t-r)^2*(1-r+t*(7*r^2-4*r+1)) +
    (t-r)*t*stationary r := by
  simp only [numerator, stationary]
  grind

-- At the stationary root the completed-square factor is strictly positive.
theorem positive_factor (t r : K) (ht : 0 < t) (hr : r < 1) :
    0 < 1-r+t*(7*r^2-4*r+1) := by
  have hsq : 0 ≤ (7*r-2)^2 := OrderedRing.sq_nonneg
  have hq : 0 < 7*r^2-4*r+1 := by grind
  have hp := OrderedRing.mul_pos ht hq
  grind

theorem stationary_global_minimum (t r : K) (ht : 0 < t) (hr : r < 1)
    (hroot : stationary r = 0) :
    numerator r*t^2*(1-t) ≤ numerator t*r^2*(1-r) := by
  have hf := factor_difference t r
  have hq := positive_factor t r ht hr
  have hs : 0 ≤ (t-r)^2 := OrderedRing.sq_nonneg
  have hp := OrderedRing.mul_nonneg hs (by grind : 0 ≤ 1-r+t*(7*r^2-4*r+1))
  grind

-- Exact normalized variance expansion around a uniform distribution on its support.
-- q is outside mass, W is the sum of all squared coordinate deviations,
-- I is the inside contribution to W, and V is the sum of cubed deviations.
theorem variance_expansion (c q W I V : K) :
    (c^2-3*c^2*q+3*c*I+V) - (c-2*c*q+W)^2 =
    c^2*q + c*(3*I-2*W) + V - (W-2*c*q)^2 := by grind

-- Exact identity reducing the parabolic flow's squared discrete gradient.
theorem parabolic_difference (a i : K) :
    i*(a-i) - (i+1)*(a-i-1) = 2*i-(a-1) := by grind

-- Completion of the weighted product inequality determining optimal direction scaling.
theorem scaling_square (x y u v : K) :
    (x*u-y*v)^2 = x^2*u^2+y^2*v^2-2*x*y*u*v := by grind

#print axioms factor_difference
#print axioms positive_factor
#print axioms stationary_global_minimum
#print axioms variance_expansion
#print axioms parabolic_difference
#print axioms scaling_square
end OrdinaryFairBoundaryAgent40
