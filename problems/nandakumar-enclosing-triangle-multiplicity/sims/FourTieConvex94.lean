import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace FourTieConvex94

-- Algebra behind the larger contact height derivative (all variables real
-- in the geometric proof; Rat is sufficient for these rational identities).
theorem derivative_numerator (B u v T : Rat)
    (hB : B = 1-u*v) (hT : B*T=u+v) :
    B*(2+B*T^2-(v-u)*T)=2*(1+u^2) := by grind

-- If the larger base angle is smaller than the acute polygon angle,
-- its upper-contact logarithmic reciprocal slope is strictly bounded.
theorem contact_angle_bound (u v q B T : Rat)
    (hu : 0 < u) (hv : u < v) (_hq : 0 < q) (hB : 0 < B)
    (hBdef : B=1-u*v) (hT : B*T=u+v)
    (hcos : q*(1+v^2)<1-v^2) : q*(v*T)<1-q := by
  have hvp : 0 < v := by grind
  have hdiff : u*v < v*v := Rat.mul_lt_mul_of_pos_right hv hvp
  have heq : B*(1-q)-B*(q*(v*T)) = (1-v^2-q*(1+v^2))+(v*v-u*v) := by grind
  have hd : 0 < B*(1-q)-B*(q*(v*T)) := by grind
  have hh : B*(q*(v*T)) < B*(1-q) := by grind
  exact Rat.lt_of_mul_lt_mul_left hh (by grind)

-- Half-angle cotangent difference bound; no trigonometric approximation.
theorem cotangent_increment (K Ki h : Rat)
    (_hK : 0 < K) (hK1 : K<1) (hKi : 0 < Ki) (hKi1 : Ki<1)
    (hh : 0 < h) (heq : Ki-K=h*(1+K*Ki)) : Ki-K<2*h := by
  have hmul := Rat.mul_lt_mul_of_pos_right hK1 hKi
  have ht : 1+K*Ki < 2 := by grind
  have hh2 := Rat.mul_lt_mul_of_pos_left ht hh
  grind

-- Exact simplification of the chord-ratio upper bound after clearing positive
-- denominators. C = q - r*h, E = qi - ri*h, W = 1/qi - 1.
theorem ratio_bound_clear (R q qi r ri h C E W Ki : Rat)
    (hqi : 0 < qi) (hri : 0 < ri)
    (hC : C=q-r*h) (hE : E=qi-ri*h)
    (hW : qi*(1+W)=1) (hKi : ri*Ki=1-qi)
    (hR : ri*(R-C)<r*E*W) : qi*R+r*h<qi*(q+r*Ki) := by
  have hh := Rat.mul_lt_mul_of_pos_left hR hqi
  have hid : qi*(r*E*W)-qi*(ri*(R-C))=ri*(qi*(q+r*Ki)-(qi*R+r*h)) := by grind
  have hp : 0 < ri*(qi*(q+r*Ki)-(qi*R+r*h)) := by grind
  have hc : ri*(qi*R+r*h)<ri*(qi*(q+r*Ki)) := by grind
  exact Rat.lt_of_mul_lt_mul_left hc (by grind)

private theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases hx : 0 <= x
  · exact Rat.pow_nonneg hx
  · have hn : 0 <= -x := by grind
    have hp : 0 <= (-x)^2 := Rat.pow_nonneg hn
    have he : x^2 = (-x)^2 := by grind
    rw [he]
    exact hp

-- The strict sum bound contradicts AM-GM. Here I0,I1 are reciprocals of
-- the positive q0,q1, both smaller than 1/2.
theorem reciprocal_contradiction (R S q r K K0 K1 h0 h1 I0 I1 : Rat)
    (hR : 0 < R) (hS : 0 < S) (hprod : R*S=1)
    (hr : 0 < r) (hh0 : 0 < h0) (hh1 : 0 < h1)
    (hi0 : 2 < I0) (hi1 : 2 < I1)
    (hK : q+r*K=1)
    (hK0 : K0-K<2*h0) (hK1 : K1-K<2*h1)
    (hboundR : R<q+r*K1-r*h0*I1)
    (hboundS : S<q+r*K0-r*h1*I0) : False := by
  have hmul0 := Rat.mul_lt_mul_of_pos_left hK0 hr
  have hmul1 := Rat.mul_lt_mul_of_pos_left hK1 hr
  have hp0 : 0 < r*h0 := Rat.mul_pos hr hh0
  have hp1 : 0 < r*h1 := Rat.mul_pos hr hh1
  have hi0' := Rat.mul_lt_mul_of_pos_left hi0 hp1
  have hi1' := Rat.mul_lt_mul_of_pos_left hi1 hp0
  have hsum : R+S<2 := by grind
  have hpos : 0 < R+S+2 := by grind
  have hneg : (2-(R+S))*(R+S+2)>0 := Rat.mul_pos (by grind) hpos
  have hsq := sq_nonneg (R-S)
  grind

#print axioms derivative_numerator
#print axioms contact_angle_bound
#print axioms cotangent_increment
#print axioms ratio_bound_clear
#print axioms reciprocal_contradiction

end FourTieConvex94
