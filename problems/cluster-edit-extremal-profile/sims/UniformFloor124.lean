import Std

namespace UniformFloor124

-- All variables are rational scalars; the real graphon integral argument is separate.
private theorem identity (l d h s : Rat) :
  2*l*((1-2*l)*s + 2*l*d - l*l*(1-d) - (2-l)*(2-l)*(d-h)/2) +
  (1-2*l)*(-2*l*s + (4*l+l*l)*d - 2*l*l) +
  (1-l)*(l*l*(2-d)) = (2-l)*(l*(2-l)*h) := by grind

theorem lowerCombine (l d h s F : Rat)
    (hl : 0 ≤ l) (hu : 2*l ≤ 1)
    (hA : (1-2*l)*s + 2*l*d - l*l*(1-d) - (2-l)*(2-l)*(d-h)/2 ≤ F)
    (hB : -2*l*s + (4*l+l*l)*d - 2*l*l ≤ F)
    (hC : l*l*(2-d) ≤ F) : l*(2-l)*h ≤ F := by
  have t1 : 0 ≤ 2*l := by grind
  have t2 : 0 ≤ 1-2*l := by grind
  have t3 : 0 ≤ 1-l := by grind
  have t4 : 0 < 2-l := by grind
  have e1 := Rat.mul_le_mul_of_nonneg_left hA t1
  have e2 := Rat.mul_le_mul_of_nonneg_left hB t2
  have e3 := Rat.mul_le_mul_of_nonneg_left hC t3
  have e4 := identity l d h s
  apply Rat.le_of_mul_le_mul_left (c := 2-l) _ t4
  grind

-- Upper-interval signed-trace certificate.
theorem upperCombine (c b s m T : Rat)
    (hb : 0 ≤ b) (hs : 0 ≤ s) (hm : 0 ≤ m)
    (hc1 : 1 ≤ 2*c) (hc2 : 2*c*c ≤ 1)
    (hc3 : (1+c)*(1+c) ≤ 3)
    (hT : 2*c*s - c*c*b - (1+c)*(1+c)*m ≤ T) :
    0 ≤ b-2*s+2*T+6*m := by
  have e1 : 0 ≤ (1-2*c*c)*b := Rat.mul_nonneg (by grind) hb
  have e2 : 0 ≤ (4*c-2)*s := Rat.mul_nonneg (by grind) hs
  have e3 : 0 ≤ (6-2*(1+c)*(1+c))*m := Rat.mul_nonneg (by grind) hm
  grind

-- The rational floor W >= 3/20 is a convenient exact sufficient value.
theorem rationalFloor (h F : Rat) (hh : 0 ≤ h)
    (hf : (3/10 : Rat)*(2-3/10)*h ≤ F) : h/2 ≤ F := by grind

example : (2*(7/10 : Rat)*(7/10) ≤ 1) ∧ (1+(7/10 : Rat))*(1+7/10) ≤ 3 := by grind

#print axioms identity
#print axioms lowerCombine
#print axioms upperCombine
#print axioms rationalFloor
end UniformFloor124
