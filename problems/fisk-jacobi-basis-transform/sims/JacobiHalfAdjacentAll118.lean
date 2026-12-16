import Std

namespace JacobiHalfAdjacentAll118

-- The second Euler filter gives the traceless normalized Bessel matrix.
theorem filter (s r u v vp : Rat)
    (h : s*s*vp = -s*v-(s*s-r*r)*u) :
    s*(u*v+s*v*v+s*u*vp)/2-s*u*v =
      (s*s*v*v-(s*s-r*r)*u*u)/2-s*u*v := by grind

-- W_2=s/2*(b^2-a^2-2ab/D), and its matrix is traceless.
theorem traceless_discriminant (D : Rat) :
    -((-D)*D-(-1)*(-1))=D*D+1 := by grind

-- The normalized spectral envelope derivative has sign D^4-r^2.
theorem envelope_derivative (s r : Rat) :
    (s*s-r*r)^2+(s*s-r*r)-s*s=(s*s-r*r)^2-r*r := by grind

theorem threshold (r t : Rat) (hr : 0<=r) (ht : 0<=t) :
    r < (r+1/2+t)^2-r*r := by
  have h1 := Rat.mul_nonneg hr ht
  have h2 := Rat.mul_nonneg ht ht
  grind

-- Scaled Riccati supersolution H^2=-2x-e*x^2+1.
theorem riccati_barrier (x e H : Rat) (h : H*H= -2*x-e*x*x+1) :
    -2*x-e*x*x-H*H = -1 := by grind

theorem constants :
    (63/64:Rat)^2 < 1-1/64 ∧
    (64/63:Rat)+16/31 < 20/13 ∧
    (65/64:Rat)^2-(65/64)^3/48 > 1 ∧
    (11/4:Rat)*(64/63)<14/5 ∧
    (28/13:Rat)/16=7/52 ∧
    (3:Rat)*(45/52)^2>2*(65/64)^3 ∧
    (65/64:Rat)*(8/7)^2*(20/13)^2/4+2*(8/7)*(20/13)/16<2 := by grind

-- The half-unit Riccati loss stays below the lower barrier for R>=4.
theorem phase_margin (R : Rat) (h : 4<=R) :
    (13/20)*R*R-R/2-1/4>1/2 := by
  have hp := Rat.mul_nonneg (show 0<=R-4 by grind) (show 0<=R by grind)
  grind

-- With R=r^(1/3)>=4 the lower turning-point barrier exceeds 1.
theorem turning_lower (R : Rat) (h : 4<=R) : (13/20)*R*R>1 := by
  have hp := Rat.mul_nonneg (show 0<=R-4 by grind) (show 0<=R by grind)
  grind

-- Upper bound on the unscaled Bessel phase speed on a finite grid.
theorem phase_speed (s r : Rat) (_h : 0<=r) (hs : r<=s) :
    s*s-r*r<=2*s*(s-r) := by
  have hp := Rat.mul_nonneg (show 0<=s-r by grind) (show 0<=s-r by grind)
  grind

-- Lower bound on the integrand in the Riccati stopping-time estimate.
theorem stopping_integrand (s r t : Rat) (_hs : 0<=r) (ht : 0<=t)
    (h : s=r+t) : r*(s*s-r*r) >= s*(2*r*t-t*t) := by
  subst s
  have he : r*((r+t)*(r+t)-r*r) - (r+t)*(2*r*t-t*t) = t*(t*t) := by grind
  have hp := Rat.mul_nonneg ht (Rat.mul_nonneg ht ht)
  grind

#print axioms filter
#print axioms traceless_discriminant
#print axioms envelope_derivative
#print axioms threshold
#print axioms riccati_barrier
#print axioms constants
#print axioms phase_margin
#print axioms turning_lower
#print axioms phase_speed
#print axioms stopping_integrand
end JacobiHalfAdjacentAll118
