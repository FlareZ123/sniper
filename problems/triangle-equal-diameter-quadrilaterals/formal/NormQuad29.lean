import Std

/- Arithmetic bounds in the arbitrary-norm quadrangulation theorem.
   Normalized diameter D = 1. Geometry and convexity supply the hypotheses
   in the manuscript; this file does not formalize normed-plane topology. -/
namespace NormQuad29

set_option maxHeartbeats 2000000

theorem balance_margin (s t l : Rat)
    (hs : 1/4 <= s) (hs1 : s <= 1) (ht : 0 <= t)
    (hb : t <= 1-s*t) (hl : l <= 1) :
    1/20 <= s*(1-t) ∧ 1/20 <= (1-s*t)-(1-s)*l := by
  have hst := Rat.mul_le_mul_of_nonneg_right hs ht
  have hT : t <= 4/5 := by grind
  have h1 : (1/5 : Rat) <= 1-t := by grind
  have hs0 : 0 <= s := by grind
  have hp := Rat.mul_le_mul_of_nonneg_left h1 hs0
  have hq := Rat.mul_le_mul_of_nonneg_right hs (show (0:Rat) <= 1/5 by decide +kernel)
  have hp' : (1/20:Rat) <= s*(1-t) := by grind
  have he := Rat.mul_le_mul_of_nonneg_left hl (show 0 <= 1-s by grind)
  constructor <;> grind

theorem tilt_margin (p b c d : Rat) (hp : 1/20 <= p)
    (hc : b+p/4 <= c) (hconv : 3*c <= b+2*d) : 1/160 <= d-c := by
  grind

theorem root_window (delta f fstar : Rat)
    (hd : delta <= 1/8960) (hstar : 1/160 <= fstar)
    (hlip : fstar-f <= 28*delta) : 1/320 <= f := by grind

-- h is the balanced diameter at s1, a0 the A-diameter at t=0 there,
-- a2 the A-diameter at the transported old q=s1*t1, evaluated at s2.
-- u is the shift from transported t to the new balancing t.
theorem quantitative_slope (s1 s2 t1 l h a0 a2 u : Rat)
    (hs : 1/4 <= s1) (hs12 : s1 <= s2) (hs2 : s2 <= 1)
    (ht : 0 <= t1) (hb : t1 <= 1-s1*t1) (hl : l <= 1)
    (hh : h = 1-s1*t1) (ha0 : a0 = (1-s1)*l)
    (hu : 0 <= u)
    (hconv : (s2-s1)*(h-a0) <= s2*(h-a2))
    (hlip : h-a2 <= (2+s2)*u) :
    (s2-s1)/60 <= s2*u := by
  have hs1 : s1 <= 1 := by grind
  have hm := (balance_margin s1 t1 l hs hs1 ht hb hl).2
  rw [←hh,←ha0] at hm
  have hdelta : 0 <= s2-s1 := by grind
  have hlow := Rat.mul_le_mul_of_nonneg_left hm hdelta
  have hmiddle := Rat.le_trans hlow hconv
  have hs20 : 0 <= s2 := by grind
  have hupper := Rat.mul_le_mul_of_nonneg_left hlip hs20
  have hsu : 0 <= s2*u := Rat.mul_nonneg hs20 hu
  have hlast := Rat.mul_le_mul_of_nonneg_right (show 2+s2 <= 3 by grind) hsu
  have hassoc : s2*((2+s2)*u) = (2+s2)*(s2*u) := by grind
  rw [hassoc] at hupper
  have hall := Rat.le_trans (Rat.le_trans hmiddle hupper) hlast
  grind

theorem uniform_interval (alpha beta : Rat)
    (h : (1/8960:Rat)/60 <= beta-alpha) : 1/537600 <= beta-alpha := by
  grind

#print axioms balance_margin
#print axioms tilt_margin
#print axioms root_window
#print axioms quantitative_slope
#print axioms uniform_interval
end NormQuad29
