import Lean

/-! Denominator-cleared scalar identities used in the real/null damped
half-integer theorem. These check only algebra, not the analytic theorem. -/
namespace NullDampedHalfInteger23

theorem null_quadratic_real (w t z r2 : Rat) :
    (w+t+z)*(w+t+z)+r2-z*z = (w+t)*(w+t)+r2+2*(w+t)*z := by grind

theorem null_quadratic_imag (u t z : Rat) :
    2*u*(t+z)=2*u*t+2*u*z := by grind

theorem pole_reciprocal_norm (q w u : Rat) :
    (q*w)*(q*w)+(q*u)*(q*u)=q*q*(w*w+u*u) := by grind

theorem cayley_real_depth (a b t : Rat) :
    ((a+t)*(a+t)+b*b)-((a-t)*(a-t)+b*b)=4*t*a := by grind

theorem cayley_null_shift_depth (a b t : Rat) :
    ((a+2*t)*(a+2*t)+b*b)-(a*a+b*b)=4*t*a+4*t*t := by grind

theorem square_sum_error (a b : Rat) :
    2*(a*a+b*b)-(a+b)*(a+b)=(a-b)*(a-b) := by grind

theorem antipodal_rationalization (v s x y : Rat)
    (h : v*(s*s-x*x)=y*y) : v*(s-x)*(s+x)=y*y := by grind

theorem quartic_scale (t u : Rat) : (t*t)*(t*t)*(u*u*u*u)=(t*u)*(t*u)*(t*u)*(t*u) := by grind

#print axioms null_quadratic_real
#print axioms null_quadratic_imag
#print axioms pole_reciprocal_norm
#print axioms cayley_real_depth
#print axioms cayley_null_shift_depth
#print axioms square_sum_error
#print axioms antipodal_rationalization
#print axioms quartic_scale
end NullDampedHalfInteger23
