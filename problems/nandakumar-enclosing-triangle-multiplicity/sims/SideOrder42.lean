import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace FourCubic42

-- The exact sign argument used after the geometric determinant identities.
-- Hanti is the non-strict form of the stable height's monotonicity.
theorem side_order_pos (a b c d t ha hb hc hd : Rat)
    (ha_pos : 0 < a) (hb_pos : 0 < b) (hc_pos : 0 < c)
    (t_pos : 0 < t) (Hc_pos : 0 < hc)
    (Hanti : c ≤ d → hd ≤ hc)
    (h1 : 2*c*hd = a*hb + b*ha + a*b*t)
    (h2 : 2*d*hc = a*hb + b*ha - a*b*t) : d < c := by
  have hdiff : c*hd-d*hc = a*b*t := by grind
  have habt : 0 < a*b*t := Rat.mul_pos (Rat.mul_pos ha_pos hb_pos) t_pos
  have hgt : d*hc < c*hd :=
    (Rat.lt_iff_sub_pos _ _).2 (by rw [show c*hd-d*hc = a*b*t from hdiff]; exact habt)
  by_cases hdc : d < c
  · exact hdc
  · have hcd : c ≤ d := Rat.not_lt.mp hdc
    have hHd : hd ≤ hc := Hanti hcd
    have hmul1 : c*hd ≤ c*hc := Rat.mul_le_mul_of_nonneg_left hHd (Rat.le_of_lt hc_pos)
    have hmul2 : c*hc ≤ d*hc := Rat.mul_le_mul_of_nonneg_right hcd (Rat.le_of_lt Hc_pos)
    have hle : c*hd ≤ d*hc := by grind
    grind

-- Reversing the orientation changes the sign of the edge-order conclusion.
theorem side_order_neg (a b c d t ha hb hc hd : Rat)
    (ha_pos : 0 < a) (hb_pos : 0 < b) (hd_pos : 0 < d)
    (t_neg : t < 0) (Hd_pos : 0 < hd)
    (Hanti : d ≤ c → hc ≤ hd)
    (h1 : 2*c*hd = a*hb + b*ha + a*b*t)
    (h2 : 2*d*hc = a*hb + b*ha - a*b*t) : c < d := by
  have hdiff : d*hc-c*hd = a*b*(-t) := by grind
  have hpos : 0 < a*b*(-t) := Rat.mul_pos (Rat.mul_pos ha_pos hb_pos) (by exact Rat.lt_iff_sub_pos _ _ |>.2 (by grind))
  have hgt : c*hd < d*hc :=
    (Rat.lt_iff_sub_pos _ _).2 (by rw [show d*hc-c*hd = a*b*(-t) from hdiff]; exact hpos)
  by_cases hdc : c < d
  · exact hdc
  · have hcd : d ≤ c := Rat.not_lt.mp hdc
    have hHd : hc ≤ hd := Hanti hcd
    have hmul1 : d*hc ≤ d*hd := Rat.mul_le_mul_of_nonneg_left hHd (Rat.le_of_lt hd_pos)
    have hmul2 : d*hd ≤ c*hd := Rat.mul_le_mul_of_nonneg_right hcd (Rat.le_of_lt Hd_pos)
    have hle : d*hc ≤ c*hd := by grind
    grind

#print axioms side_order_pos
#print axioms side_order_neg

end FourCubic42
