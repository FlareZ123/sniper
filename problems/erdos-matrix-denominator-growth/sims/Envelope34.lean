import Std

namespace ErdosEnvelope34

def qPoly (x : Rat) : Rat :=
  1-x-4*x^2+6*x^3+6*x^5+x^6+x^7+2*x^8

def rPoly (x : Rat) : Rat :=
  x^8-x^7-4*x^6+6*x^5+6*x^3+x^2+x+2

def aPoly (a : Rat) : Rat :=
  (a^2+2*a-2)*(a^3-4*a^2+3*a+4)

def bPoly (a : Rat) : Rat := a^5-9*a^3+16*a+4

theorem rational_envelope_minus (a x : Rat) (h : a*x = x^2+1) :
    2*(a-2)^3*(a-2*x)*qPoly x =
    x^2*(1-x)^6*(1+x)*(aPoly a*(a-2*x)+(a-2)*bPoly a) := by
  unfold qPoly aPoly bPoly
  grind

theorem rational_envelope_plus (a x : Rat) (h : a*x = x^2+1) :
    2*(a-2)^3*(a-2*x)*x*rPoly x =
    (1-x)^6*(1+x)*(aPoly a*(a-2*x)-(a-2)*bPoly a) := by
  unfold rPoly aPoly bPoly
  grind

theorem beta_identity (a x : Rat) (h : a*x = x^2+1) :
    (a-2)*x = (1-x)^2 := by grind

theorem constant_normalization_identity (x : Rat) :
    (1+x^2) - (1-x)^2*(x^6+2*x^5+2*x^3+2*x+1) =
    x^2*(4*(1-x)+4*x^2*(1-x)+x^4*(3-x^2)) := by grind

theorem symmetric_difference_identity (u v w : Rat) :
    (u+v+w)^2 + 2*(u+v+w)*(u*v*w) -
    (u*v+u*w+v*w)^2 - 2*(u*v+u*w+v*w) =
    u^2+v^2+w^2-u^2*v^2-u^2*w^2-v^2*w^2 := by grind

theorem error_coefficient_identity (x : Rat) :
    (71/96 : Rat) * (2*(1-x*x)) - (11/10+8*x*x) =
    (91/240 : Rat)*(1-25*x*x) := by grind

theorem remainder_box_constant :
    (4 + 8/5 + 8/25 + 4/3125 + 8/625 + 4/390625 : Rat) < 8 := by grind

theorem decoding_interval_separation (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1/5) :
    x*(1+x+x^2+x^3) < 1-x := by
  have h2 : x*x ≤ 1/25 := by
    have := Rat.mul_le_mul_of_nonneg_right h1 h0
    grind
  have h3 : x*x*x ≤ 1/125 := by
    have := Rat.mul_le_mul_of_nonneg_right h2 h0
    grind
  have h4 : x*x*x*x ≤ 1/625 := by
    have := Rat.mul_le_mul_of_nonneg_right h3 h0
    grind
  grind

#print axioms rational_envelope_minus
#print axioms rational_envelope_plus
#print axioms beta_identity
#print axioms constant_normalization_identity
#print axioms symmetric_difference_identity
#print axioms error_coefficient_identity
#print axioms remainder_box_constant
#print axioms decoding_interval_separation

end ErdosEnvelope34
