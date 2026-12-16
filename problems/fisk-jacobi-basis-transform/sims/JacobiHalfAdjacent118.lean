import Std

namespace JacobiHalfAdjacent118

-- The Bessel ODE, multiplied by s^2 to keep the arithmetic rational.
theorem energy (s r u v vp : Rat)
    (h : s*s*vp = -s*v-(s*s-r*r)*u) :
    s*(2*s*u*u+2*(s*s-r*r)*u*v+2*s*v*v+2*s*s*v*vp)=2*s*s*u*u := by
  grind

-- W=s^2 u u', W'=s u u'+s^2 (u')^2-(s^2-r^2)u^2.
theorem first_derivative (s r u v vp : Rat)
    (h : s*s*vp = -s*v-(s*s-r*r)*u) :
    2*s*u*v+s*s*v*v+s*s*u*vp = s*u*v+s*s*v*v-(s*s-r*r)*u*u := by grind

-- W'' simplification from the same ODE.
theorem second_derivative (s r u v vp : Rat)
    (h : s*s*vp = -s*v-(s*s-r*r)*u) :
    s*(u*v+3*s*v*v+s*u*vp+2*s*s*v*vp-2*s*u*u-2*(s*s-r*r)*u*v) =
    s*s*v*v-(3*s*s-r*r)*u*u-4*s*(s*s-r*r)*u*v := by grind

-- W=s a b/D in energy coordinates; W'=0 implies b^2-a^2=-ab/D.
theorem extremum_identity (s D a b W : Rat)
    (h₁ : D*(b*b-a*a) = -a*b) (h₂ : D*W = s*a*b) :
    D*D*s*s*(a*a+b*b)^2 = D*D*(4*D*D+1)*W*W := by
  have hs₁ : (D*(b*b-a*a))^2 = (-a*b)^2 := by rw [h₁]
  have hs₂ : (D*W)^2 = (s*a*b)^2 := by rw [h₂]
  grind

-- Logarithmic derivative of s/sqrt(4(s^2-r^2)+1).
theorem log_prefactor (s r : Rat) :
    (4*(s*s-r*r)+1)-4*s*s=1-4*r*r := by grind

-- Uniform tail constants: s>=4r>=4; D/s>=19/20; angle speed in (4/5,7/6).
theorem tail_constants :
    (19/20:Rat)^2 < 15/16 ∧
    (19/20:Rat)-2/15 > 4/5 ∧
    (1:Rat)+2/15 < 7/6 ∧
    (3/2:Rat)-5/76 > 7/5 ∧
    (12/35:Rat)*(2/3)>2/15 ∧
    (32/15:Rat)*(1/16)=2/15 := by grind

-- For all s>=4r>0, D^2=s^2-r^2 >=15s^2/16.
theorem tail_discriminant (s r : Rat) (hr : 0<=r) (h : 4*r<=s) :
    15*s*s<=16*(s*s-r*r) := by
  have hp := Rat.mul_nonneg (show 0<=s-4*r by grind) (show 0<=s+4*r by grind)
  grind

-- For r=1..5, angle derivative is strictly negative already at s=r+1.
theorem five_initial_orders : ∀ r : Nat, 1<=r → r<=5 →
    (r+1)^4 < 4*(2*r+1)^3 := by
  intro r h₁ h₂
  have h : r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 := by omega
  rcases h with h | h | h | h | h <;> subst r <;> decide

-- For s>=2, the Taylor bound 4s+4s^2 <= 6s^2 used in the certificate.
theorem second_derivative_bound (s : Rat) (h : 2<=s) : 4*s+4*s*s<=6*s*s := by
  have hp := Rat.mul_nonneg (show 0<=s by grind) (show 0<=s-2 by grind)
  grind

-- W is the exact weight for both asymmetric Chebyshev exterior slices.
theorem exterior_weight (c d t qf qs : Rat) (h : c*d=1) :
    t*(c*c*qf+qs) = c*(c*t*qf+d*t*qs) ∧
    t*(c*c*qf-qs) = c*(c*t*qf-d*t*qs) := by grind

#print axioms energy
#print axioms first_derivative
#print axioms second_derivative
#print axioms extremum_identity
#print axioms log_prefactor
#print axioms tail_constants
#print axioms tail_discriminant
#print axioms five_initial_orders
#print axioms second_derivative_bound
#print axioms exterior_weight
end JacobiHalfAdjacent118
