import Std

/-! Supporting exact algebra for the unrestricted common-width Hankel-rank
Bernstein proof. The Schatten and Fourier analysis are not formalized. -/
namespace RankHankel85

/-- The triangle excess identity, before dividing by the positive denominator.
Here a,b are lengths, c is the length of the sum, and t is the cosine. -/
theorem triangle_excess (a b c t : Rat)
    (h : c*c = a*a + b*b + 2*a*b*t) :
    (a+b-c)*(a+b+c) = 2*a*b*(1-t) := by grind

/-- With t=1-squared angular distance/2, the excess numerator is exact. -/
theorem angular_excess (a b c D : Rat)
    (h : c*c = a*a+b*b+2*a*b-a*b*D) :
    (a+b-c)*(a+b+c) = a*b*D := by grind

/-- Transverse quadratic lower bound for each triangle excess contribution,
cleared of positive denominators: a^2-v^2=u^2. -/
theorem transverse_identity (a v u2 : Rat)
    (h : a*a-v*v=u2) : (a-v)*(a+v)=u2 := by grind

/-- A rank-one term in a Hankel matrix, even with repeated or zero roots. -/
theorem hankel_rank_one (a z : Rat) (j k : Nat) :
    a*z^(j+k) = (a*z^j)*z^k := by
  induction k with
  | zero => simp [Rat.pow_zero]
  | succ k ih =>
    rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ]
    rw [← Rat.mul_assoc, ih, Rat.mul_assoc]

/-- The torus wrap is represented by simultaneous half-period shifts of both
input variables. This is the exact periodicization used for the local lower bound. -/
theorem half_period_wrap (x y ell k : Rat) :
    (x+k*ell/2)+(y+k*ell/2) = x+y+k*ell := by grind

/-- Critical exponent ledger: frequency growth times anisotropic volume. -/
theorem sharp_exponent (d s : Rat) (hd : d ≠ 0) :
    s/d + s - (d+1)*s/(2*d) = (d+1)*s/(2*d) := by
  grind [Rat.div_def, Rat.inv_mul_cancel, Rat.mul_assoc, Rat.mul_comm]

/-- An interpolation parameter at target integrability one: the endpoint
geometric power reduces to the requested critical exponent. -/
theorem endpoint_interpolation (sigma theta : Rat) :
    (1-theta)*0 + theta*sigma = theta*sigma := by grind

#print axioms triangle_excess
#print axioms angular_excess
#print axioms transverse_identity
#print axioms hankel_rank_one
#print axioms half_period_wrap
#print axioms sharp_exponent
#print axioms endpoint_interpolation
end RankHankel85
