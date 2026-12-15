import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace Parallelogram28

-- z = tan(theta/2)^2, c = cos(theta).
theorem threshold_cleared (a b c z : Rat)
    (hz : (1+c)*z=1-c) :
    (1+c)^2*(b*z*(1+z)-a*(1-z)^2)
      = 2*(b*(1-c)-2*a*c^2) := by
  grind

theorem threshold_strict (a b c z : Rat)
    (hc : 0 <= c) (hz : (1+c)*z=1-c) :
    a*(1-z)^2 < b*z*(1+z) ↔ 2*a*c^2 < b*(1-c) := by
  have he := threshold_cleared a b c z hz
  have hp0 : 0 < 1+c := by grind
  have hm := Rat.mul_pos hp0 hp0
  have hp : 0 < (1+c)^2 := by grind
  constructor
  · intro h
    have hh := Rat.mul_lt_mul_of_pos_left h hp
    grind
  · intro h
    have hh : (1+c)^2*(a*(1-z)^2) < (1+c)^2*(b*z*(1+z)) := by grind
    exact Rat.lt_of_mul_lt_mul_left hh (by grind)

theorem wedge_contact_cleared (p q k P R S : Rat)
    (hP : P=p^2+q^2+2*k*p*q)
    (hR : P*p*R=p+k*q) (hS : P*q*S=q+k*p) :
    P*(p^2*R+q^2*S)=P := by grind

theorem wedge_intercept_clear (p q k P U V : Rat)
    (hP : P=p^2+q^2+2*k*p*q)
    (hU : U*(p+k*q)=P*p) (hV : V*(q+k*p)=P*q) :
    (U-p^2)*(p+k*q)=p*q*(q+k*p) ∧
    (V-q^2)*(q+k*p)=p*q*(p+k*q) := by
  constructor <;> grind

theorem sixty_endpoint (c z : Rat)
    (hc : c=1/2) (hz : (1+c)*z=1-c) :
    z=1/3 ∧ z*(1+z)=(1-z)^2 := by grind

#print axioms threshold_cleared
#print axioms threshold_strict
#print axioms wedge_contact_cleared
#print axioms wedge_intercept_clear
#print axioms sixty_endpoint
end Parallelogram28
