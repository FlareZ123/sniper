import Std

/-!
Scalar algebra for the weak first-Hopf cubic obstruction. The analytic weak
limit, measure estimate, convexity, and divergent integral remain in prose.
All denominator-cleared identities are over arbitrary commutative rings;
the last two declarations add the usual ordered-ring assumptions.
-/

namespace SchneiderWeakCubic5

open Std Lean.Grind

variable {R : Type u} [CommRing R]

def ode (t a ap app : R) : R :=
  t^3*(1+t^2)*app + (t^4+5*t^2-4)*ap - t*(t^2+5)*a

def dcNumerator (t a ap app : R) : R :=
  -4*(-6*a*t^4-a*t^2+a+6*ap*t^5-2*ap*t^3+app*t^8+app*t^6)

def dsNumerator (t a ap : R) : R :=
  4*(-a*t^4+2*a*t^2-a+ap*t^5-2*ap*t^3)

theorem polar_coefficient_difference (t a ap app : R) :
    dcNumerator t a ap app-(1+t^2)*dsNumerator t a ap =
      -4*t^3*ode t a ap app := by
  unfold dcNumerator dsNumerator ode
  grind

theorem complex_null_reduction (t a ap app : R) :
    9*t^4*a-2*t^3*(2-3*t^2)*(t*a-(1+t^2)*ap)
      -t^6*(1+t^2)^2*app-(t^9-t^5)*ap+t^8*a =
    -t^3*(1+t^2)*ode t a ap app := by
  unfold ode
  grind

theorem ode_coefficients (t a ap app : R) :
    ode t a ap app = (t^5+t^3)*app+(t^4+5*t^2-4)*ap-(t^3+5*t)*a := by
  unfold ode
  grind

/- log(mu)' = 9/t - 4/t^3 - 8*t/(1+t^2), after removing exp(2/t^2). -/
theorem integrating_factor_identity (t : R) :
    9*t^2*(1+t^2)-4*(1+t^2)-8*t^4 = t^4+5*t^2-4 := by
  grind

/- Dividing the negative zeroth-order ODE coefficient by the leading one. -/
theorem q_denominator_identity (t : R) :
    t^3*(1+t^2)*(t^2+5) = t^2*(1+t^2)*(t*(t^2+5)) := by
  grind

/- mu*Q = exp(2/t^2)*t^7*(t^2+5)/(1+t^2)^5. -/
theorem divergent_integrand_identity (t : R) :
    t^9*(t^2+5) = t^7*(t^2*(t^2+5)) := by
  grind

def detSym (a b c d e f : R) : R :=
  a*d*f+2*b*c*e-a*e^2-d*c^2-f*b^2

def contraction (a b c d e f u v w x y z : R) : R :=
  a*(x*z-y^2)+d*(u*z-w^2)+f*(u*x-v^2)
    +2*b*(w*y-v*z)+2*c*(v*y-w*x)+2*e*(v*w-u*y)

/- If D(A,B,B)=q_A(B)/3, this is the factor-three mixed-area normalization. -/
theorem even_determinant_difference (a b c d e f u v w x y z : R) :
    detSym (a+u) (b+v) (c+w) (d+x) (e+y) (f+z)
      +detSym (a-u) (b-v) (c-w) (d-x) (e-y) (f-z)
      -2*detSym a b c d e f = 2*contraction a b c d e f u v w x y z := by
  unfold detSym contraction
  grind

section Order
variable [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

theorem scalar_coefficient_positivity (t : R) (ht : 0 < t) :
    0 < t^2*(1+t^2) ∧ 0 < t^3*(1+t^2) ∧ 0 < t^2+5 := by
  have ht2 := OrderedRing.mul_pos ht ht
  have hbase : 0 < 1+t^2 := by grind
  have ht3 := OrderedRing.mul_pos ht2 ht
  have hden := OrderedRing.mul_pos ht2 hbase
  have hlead := OrderedRing.mul_pos ht3 hbase
  grind

theorem divergent_integrand_numerator_positive (t : R) (ht : 0 < t) :
    0 < t^7*(t^2+5) := by
  have ht2 := OrderedRing.mul_pos ht ht
  have ht3 := OrderedRing.mul_pos ht2 ht
  have ht4 := OrderedRing.mul_pos ht2 ht2
  have ht7 := OrderedRing.mul_pos ht4 ht3
  have hnum : 0 < t^2+5 := by grind
  have h := OrderedRing.mul_pos ht7 hnum
  grind

end Order
end SchneiderWeakCubic5

#print axioms SchneiderWeakCubic5.polar_coefficient_difference
#print axioms SchneiderWeakCubic5.complex_null_reduction
#print axioms SchneiderWeakCubic5.ode_coefficients
#print axioms SchneiderWeakCubic5.integrating_factor_identity
#print axioms SchneiderWeakCubic5.q_denominator_identity
#print axioms SchneiderWeakCubic5.divergent_integrand_identity
#print axioms SchneiderWeakCubic5.even_determinant_difference
#print axioms SchneiderWeakCubic5.scalar_coefficient_positivity
#print axioms SchneiderWeakCubic5.divergent_integrand_numerator_positive
