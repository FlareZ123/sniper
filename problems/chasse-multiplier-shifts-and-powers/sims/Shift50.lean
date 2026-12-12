import Std

set_option autoImplicit false

namespace Shift50

-- Division-free identity for the curvature at a double zero.
-- h = H(x), hp = H'(x), hpp = H''(x), b = 1-a.
-- The stationarity condition is x*hp + b*h = 0.
theorem foldCurvatureIdentity (x b h hp hpp : Rat)
    (stationary : x * hp + b * h = 0) :
    x * h * (x * hpp + (1 + b) * hp) =
      x*x*(h*hpp-hp*hp) - b*h*h := by
  grind

-- Multiplying through by h^2 and the negative x makes the
-- sign proof purely ordered-field arithmetic.
theorem foldCurvatureSign (x b h hp hpp : Rat)
    (hx : x < 0) (hb : 0 < b) (hh : h ≠ 0)
    (laguerre : h*hpp - hp*hp <= 0)
    (stationary : x*hp + b*h = 0) :
    0 < h * (x*hpp + (1+b)*hp) := by
  have hxneg : 0 < -x := by grind
  have hx2 : 0 < x*x := by
    have H := Rat.mul_pos hxneg hxneg
    grind
  have hh2 : 0 < h*h := by
    by_cases H : 0 < h
    · exact Rat.mul_pos H H
    · have H' : 0 < -h := by grind
      have H'' := Rat.mul_pos H' H'
      grind
  have hl := Rat.mul_le_mul_of_nonneg_left laguerre (Rat.le_of_lt hx2)
  have hb2 := Rat.mul_pos hb hh2
  have ident := foldCurvatureIdentity x b h hp hpp stationary
  have ht : x * (h * (x*hpp + (1+b)*hp)) < 0 := by grind
  have ht' : 0 < (-x) * (h * (x*hpp + (1+b)*hp)) := by grind
  by_cases hn : 0 < h * (x*hpp + (1+b)*hp)
  · exact hn
  · have hn' : 0 <= -(h * (x*hpp + (1+b)*hp)) := by grind
    have hn'' := Rat.mul_nonneg (Rat.le_of_lt hxneg) hn'
    grind

-- At a zero F_d = x H - a F_{d-1}, the parameter derivative
-- F_{d,a} = -d F_{d-1} has the sign of H.
theorem foldParameterSign (x a d h f : Rat)
    (hx : x < 0) (ha : 0 < a) (hd : 0 < d) (hh : h ≠ 0)
    (zero : x*h - a*f = 0) : 0 < h*(-d*f) := by
  have hh2 : 0 < h*h := by
    by_cases H : 0 < h
    · exact Rat.mul_pos H H
    · have H' : 0 < -h := by grind
      have H'' := Rat.mul_pos H' H'
      grind
  have hxneg : 0 < -x := by grind
  have hdx := Rat.mul_pos hd hxneg
  have hdx2 := Rat.mul_pos hdx hh2
  have hi : a*(h*(-d*f)) = d*(-x)*(h*h) := by grind
  by_cases hn : 0 < h*(-d*f)
  · exact hn
  · have hn' : 0 <= -(h*(-d*f)) := by grind
    have H := Rat.mul_nonneg (Rat.le_of_lt ha) hn'
    grind

-- The two sign results exclude a triple zero and enforce a fold
-- with the direction of annihilation as the parameter increases.
theorem foldDirection (x a d h hp hpp f : Rat)
    (hx : x < 0) (ha : 0 < a) (ha1 : a < 1)
    (hd : 0 < d) (hh : h ≠ 0)
    (laguerre : h*hpp - hp*hp <= 0)
    (stationary : x*hp + (1-a)*h = 0)
    (zero : x*h - a*f = 0) :
    0 < (-d*f)*(x*hpp + (2-a)*hp) := by
  have hc := foldCurvatureSign x (1-a) h hp hpp hx (by grind) hh laguerre stationary
  have hpar := foldParameterSign x a d h f hx ha hd hh zero
  have hp0 := Rat.mul_pos hc hpar
  have hh2 : 0 < h*h := by
    by_cases H : 0 < h
    · exact Rat.mul_pos H H
    · have H' : 0 < -h := by grind
      have H'' := Rat.mul_pos H' H'
      grind
  by_cases hn : 0 < (-d*f)*(x*hpp + (2-a)*hp)
  · exact hn
  · have hn' : 0 <= -((-d*f)*(x*hpp + (2-a)*hp)) := by grind
    have H := Rat.mul_nonneg (Rat.le_of_lt hh2) hn'
    grind

end Shift50

#print axioms Shift50.foldCurvatureIdentity
#print axioms Shift50.foldCurvatureSign

#print axioms Shift50.foldParameterSign
#print axioms Shift50.foldDirection
