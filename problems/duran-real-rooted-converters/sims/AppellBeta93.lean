import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000
open Lean.Grind Std
namespace AppellBeta93
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Algebra of the beta integral recurrence before the integration-by-parts
-- cancellation. Here z is the complex integrand variable (the identity is
-- valid over any field), and m denotes the polynomial degree.
theorem recurrence_integrand (m lam t z : R) :
    (m+2*lam)*z^2-2*(m+lam)*t*z+m
    =m*(z^2-2*t*z+1)+2*lam*z*(z-t) := by grind

-- The coefficient of u^2 in z^2-2tz+1 after z=t+i*s*u.
-- This is the real part; its imaginary part cancels identically.
theorem beta_integrand_real (t s u : R) (hu : t^2+s^2=1) :
    t^2-s^2*u^2-2*t^2+1=s^2*(1-u^2) := by grind

theorem beta_integrand_imag (t s u : R) :
    2*t*s*u-2*t*s*u=0 := by grind

-- The limiting recurrence transfer at e^(i theta) acts on its previous
-- powers by multiplication with e^(i theta), represented by (c,s).
theorem circle_recurrence_real (c s a b : R) (hu : c^2+s^2=1) :
    2*c*(c*a-s*b)-a=(c^2-s^2)*a-2*c*s*b := by grind

theorem circle_recurrence_imag (c s a b : R) (hu : c^2+s^2=1) :
    2*c*(s*a+c*b)-b=2*c*s*a+(c^2-s^2)*b := by grind

-- Imaginary part of (A+B*r*e^(i theta))*(p-r*e^(-i theta)*q).
-- No sign restrictions on A,B,p,q are needed.
theorem phase_product (A B r c s p q : R) :
    (A+B*r*c)*(r*s*q)+(B*r*s)*(p-r*c*q)
    =r*s*(A*q+B*p) := by grind

-- The reciprocal map sends Im(z)>a to the lower disk tangent to zero,
-- (Re(1/z))^2+(Im(1/z)+1/(2a))^2 < 1/(4a^2).
-- Use a denominator-cleared form: d=x^2+y^2, z=x+iy.
theorem reciprocal_disk_identity (x y a d : R) (hd : d=x^2+y^2) :
    (2*a*x)^2+(d-2*a*y)^2-d^2=4*a*d*(a-y) := by grind

theorem reciprocal_disk_sign (x y a d : R) (hd : d=x^2+y^2)
    (ha : 0 < a) (hy : a < y) :
    (2*a*x)^2+(d-2*a*y)^2<d^2 := by
  have hx := OrderedRing.sq_nonneg (a := x)
  have hyy := OrderedRing.sq_pos (a := y) (by grind)
  have hdp : 0 < d := by grind
  have h := OrderedRing.mul_pos (show 0 < 4*a by grind) hdp
  have h2 := OrderedRing.mul_pos h (show 0 < y-a by grind)
  have hid := reciprocal_disk_identity x y a d hd
  grind

-- The coefficients of the beta symbol have consecutive ratio
-- -(a^2)/(4(k+1)(k+lambda+1/2)); clearing the half avoids fractions.
-- This is the scalar relation used in the Bessel ODE.
theorem beta_ode_coeff (a k lam b c : R)
    (h : 2*(k+1)*(2*k+2*lam+1)*c = -a^2*b) :
    (2*k+2)*(2*k+1+2*lam)*c+a^2*b=0 := by grind

#print axioms recurrence_integrand
#print axioms beta_integrand_real
#print axioms beta_integrand_imag
#print axioms circle_recurrence_real
#print axioms circle_recurrence_imag
#print axioms phase_product
#print axioms reciprocal_disk_identity
#print axioms reciprocal_disk_sign
#print axioms beta_ode_coeff
end AppellBeta93
