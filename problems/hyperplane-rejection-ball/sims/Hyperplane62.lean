import Std
namespace Hyperplane62

theorem rationalization (s t w tau r : Rat)
    (hs : s*s = 1-w) (ht : t*t = 1-tau) (hr : w = r*tau) :
    (1-s)*(1+s) = r*((1-t)*(1+t)) := by
  calc
    (1-s)*(1+s) = 1-s*s := by grind
    _ = w := by grind
    _ = r*tau := hr
    _ = r*((1-t)*(1+t)) := by
      have he : tau = (1-t)*(1+t) := by grind
      rw [← he]

theorem clipped_error (v z c e : Rat)
    (hv : 0 ≤ v) (hc : 1 ≤ c) (hlo : v ≤ z) (hhi : z ≤ c*v)
    (h1 : v-1 ≤ e) (h2 : 1-v ≤ e) :
    z-1 ≤ e+(c-1)*v ∧ 1-z ≤ e+(c-1)*v := by
  have hpos : 0 ≤ (c-1)*v := Rat.mul_nonneg (by grind) hv
  have hid : c*v = v+(c-1)*v := by grind
  constructor <;> grind

theorem ratio_error (s t r k e d : Rat)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (ht1 : t ≤ 1) (he : 0 ≤ e) (_hd : 0 ≤ d)
    (hr1 : r-1 ≤ e) (hr2 : 1-r ≤ e)
    (hst1 : s-t ≤ d) (hst2 : t-s ≤ d)
    (hk : k*(1+s) = r*(1+t)) :
    k-1 ≤ 2*e+d ∧ 1-k ≤ 2*e+d := by
  have htpos : 0 ≤ 1+t := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hr1 htpos
  have h2 := Rat.mul_le_mul_of_nonneg_right hr2 htpos
  have h3 := Rat.mul_le_mul_of_nonneg_left (show 1+t ≤ 2 by grind) he
  have h4 : 0 ≤ (2*e+d)*s := Rat.mul_nonneg (by grind) hs
  have id1 : (k-1)*(1+s) = (r-1)*(1+t)+(t-s) := by grind
  have id2 : (1-k)*(1+s) = (1-r)*(1+t)+(s-t) := by grind
  have b1 : (k-1)*(1+s) ≤ 2*e+d := by grind
  have b2 : (1-k)*(1+s) ≤ 2*e+d := by grind
  have pos : 0 < 1+s := by grind
  have hid : (2*e+d)*(1+s) = 2*e+d+(2*e+d)*s := by grind
  constructor
  · apply Rat.le_of_mul_le_mul_right (c := 1+s) _ pos
    grind
  · apply Rat.le_of_mul_le_mul_right (c := 1+s) _ pos
    grind

theorem square_root_error (s t w tau d : Rat)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hd : 0 ≤ d)
    (hsq : s*s = 1-w) (htq : t*t = 1-tau)
    (h1 : w-tau ≤ d*d) (h2 : tau-w ≤ d*d) :
    s-t ≤ d ∧ t-s ≤ d := by
  constructor
  · by_cases h : s-t ≤ d
    · exact h
    · have hlt : d < s-t := by grind
      have hp : 0 < s-t := by grind
      have hmul := Rat.mul_lt_mul_of_pos_right hlt hp
      have hmul2 := Rat.mul_le_mul_of_nonneg_left (show d ≤ s-t by grind) hd
      have hn : 0 ≤ 2*t*(s-t) := Rat.mul_nonneg (by grind) (by grind)
      have hid : tau-w = (s-t)*(s-t)+2*t*(s-t) := by grind
      grind
  · by_cases h : t-s ≤ d
    · exact h
    · have hlt : d < t-s := by grind
      have hp : 0 < t-s := by grind
      have hmul := Rat.mul_lt_mul_of_pos_right hlt hp
      have hmul2 := Rat.mul_le_mul_of_nonneg_left (show d ≤ t-s by grind) hd
      have hn : 0 ≤ 2*s*(t-s) := Rat.mul_nonneg (by grind) (by grind)
      have hid : w-tau = (t-s)*(t-s)+2*s*(t-s) := by grind
      grind

theorem threshold_inverse (y q : Rat)
    (_hy : 0 ≤ y) (hy1 : y ≤ 1) (_hq : 0 ≤ q) (_hq1 : q ≤ 1)
    (hw : y*(2-y) ≤ q*(2-q)) : y ≤ q := by
  by_cases h : y ≤ q
  · exact h
  · have hpos : 0 < y-q := by grind
    have hpos2 : 0 < 2-y-q := by grind
    have hp : 0 < (y-q)*(2-y-q) := Rat.mul_pos hpos hpos2
    have hid : y*(2-y)-q*(2-q) = (y-q)*(2-y-q) := by grind
    grind

#print axioms rationalization
#print axioms clipped_error
#print axioms ratio_error
#print axioms square_root_error
#print axioms threshold_inverse
end Hyperplane62
