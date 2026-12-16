import Std
namespace PolyhedralAffineAgent36

/-- After centering on the surface centroid, the octagon moment difference
    has a numerator with an exact second-order factor. Common denominator
    cleared: volume = -3*(t²-4t-8)/8, normalized perimeter = (t+4)/2. -/
theorem octagon_moment_cross (t : Rat) :
    2*t*(17*t*t-30*t-84)*(t+4)
      -3*t*(5*t+28)*(t*t-4*t-8)
      = t*t*(19*t*t+52*t+48) := by grind

/-- Symmetric two-ray cone: reciprocal pair sum, denominator cleared. -/
theorem cone_pair (x : Rat) :
    (1+3*x)+(1-3*x)=2 ∧ (1-3*x)*(1+3*x)=1-9*x*x := by grind

theorem square_nonneg_rat (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem cone_min_denominator (x : Rat) : 1-9*x*x ≤ 1 := by
  have h := square_nonneg_rat x
  grind

/-- For vertex exponent p=2, optimization of the normalized scalar gain. -/
theorem vertex_scalar_identity (s q z : Rat) :
    s*s-4*q*(s*z-q*z*z)=(s-2*q*z)*(s-2*q*z) := by grind

theorem vertex_scalar_bound (s q z : Rat) :
    4*q*(s*z-q*z*z) ≤ s*s := by
  have h := square_nonneg_rat (s-2*q*z)
  have he := vertex_scalar_identity s q z
  grind

/-- Exact rational relation C/Δ² coefficient after Δ~t²/32. -/
theorem octagon_fourth_coefficient (r C : Rat) (h : 4*r*C=3) :
    4096*r*(C*(1/32)*(1/32))=3 := by grind

#print axioms octagon_moment_cross
#print axioms cone_pair
#print axioms cone_min_denominator
#print axioms vertex_scalar_bound
#print axioms octagon_fourth_coefficient
end PolyhedralAffineAgent36
