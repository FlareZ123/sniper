import Std
import Lean

namespace SchneiderGodbersenChord106

theorem volume_four (p q : Rat) :
    (2+8*p+6*q)/16 = (1+4*p+3*q)/8 := by grind

theorem af_factor (p : Rat) :
    1+4*p+3*p*p = (1+p)*(1+3*p) := by grind

theorem godbersen_envelope (p q s : Rat)
    (hp : 1 <= p) (hs : 1 <= s) (hs2 : 6 <= s*s)
    (haf : q <= p*p) (hg : q <= 6) :
    1+4*p+3*q <= (1+p)*(1+3*s) := by
  by_cases h : p <= s
  · have h1 := Rat.mul_le_mul_of_nonneg_left h (show 0 <= p by grind)
    grind
  · have h1 : s <= p := by grind
    have h2 := Rat.mul_le_mul_of_nonneg_left h1 (show 0 <= s-1 by grind)
    grind

theorem rational_ratio (p q : Rat)
    (hp : 1 <= p) (haf : q <= p*p) (hg : q <= 6) :
    5*(1+4*p+3*q) < 42*(1+p) := by
  by_cases h : p < 37/15
  · have h1 := Rat.mul_lt_mul_of_pos_left h (show 0 < 1+p by grind)
    grind
  · grind

theorem endpoint_volume_bound (d b v : Rat)
    (hv : v = 1-2*d+b) (haf : (3-d)*(3*b-d) <= 4*d*d) :
    (3-d)*v <= 3*(1-d)*(1-d) := by
  rw [hv]
  grind

theorem endpoint_volume_bound_strict (d b v : Rat)
    (hv : v = 1-2*d+b) (haf : (3-d)*(3*b-d) < 4*d*d) :
    (3-d)*v < 3*(1-d)*(1-d) := by
  rw [hv]
  grind

theorem chord_deficit_bound (d b v c : Rat)
    (hd : d < 1) (hv : v = 1-2*d+b)
    (haf : (3-d)*(3*b-d) <= 4*d*d)
    (hc : c*(1-d) <= 4*v) :
    (12-c)*d <= 12-3*c := by
  have h1 := endpoint_volume_bound d b v hv haf
  have h2 := Rat.mul_le_mul_of_nonneg_left hc (show 0 <= 3-d by grind)
  have h3 : (1-d)*(c*(3-d)-12*(1-d)) <= 0 := by grind
  by_cases hn : (12-c)*d <= 12-3*c
  · exact hn
  · have h4 : 0 < c*(3-d)-12*(1-d) := by grind
    have h5 := Rat.mul_pos (show 0 < 1-d by grind) h4
    grind

theorem chord_deficit_bound_strict (d b v c : Rat)
    (hd : d < 1) (hv : v = 1-2*d+b)
    (haf : (3-d)*(3*b-d) <= 4*d*d)
    (hc : c*(1-d) < 4*v) :
    (12-c)*d < 12-3*c := by
  have h1 := endpoint_volume_bound d b v hv haf
  have h2 := Rat.mul_lt_mul_of_pos_left hc (show 0 < 3-d by grind)
  have h3 : (1-d)*(c*(3-d)-12*(1-d)) < 0 := by grind
  by_cases hn : (12-c)*d < 12-3*c
  · exact hn
  · have h4 : 0 <= c*(3-d)-12*(1-d) := by grind
    have h5 := Rat.mul_nonneg (show 0 <= 1-d by grind) h4
    grind

theorem chord_three (d : Rat) (h : (12-3)*d < 12-3*3) : d < 1/3 := by grind
theorem chord_three_half (d : Rat) (h : (12-7/2)*d < 12-3*(7/2)) : d < 3/17 := by grind

#print axioms volume_four
#print axioms af_factor
#print axioms godbersen_envelope
#print axioms rational_ratio
#print axioms endpoint_volume_bound
#print axioms endpoint_volume_bound_strict
#print axioms chord_deficit_bound
#print axioms chord_deficit_bound_strict
#print axioms chord_three
#print axioms chord_three_half

end SchneiderGodbersenChord106
