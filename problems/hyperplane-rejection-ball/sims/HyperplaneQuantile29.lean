import Std

set_option autoImplicit false

namespace HyperplaneQuantile29

-- Algebraic parametrization: h=1-r and s=1-r^2.
theorem gap_sandwich (r s h : Rat) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (hs : s = (1-r)*(1+r)) (hh : h = 1-r) : s ≤ 2*h ∧ h ≤ s := by
  have h0 : 0 ≤ 1-r := by grind
  have hle := Rat.mul_le_mul_of_nonneg_left (show 1+r ≤ (2:Rat) by grind) h0
  have hge := Rat.mul_le_mul_of_nonneg_left (show (1:Rat) ≤ 1+r by grind) h0
  grind

theorem difference_of_squares (r x t s : Rat)
    (ht : t = 1-x*x) (hs : s = 1-r*r) : (r-x)*(r+x) = t-s := by
  grind

-- k represents 1/sqrt(a), so k^2=1/a in the analytic application.
theorem small_coordinate (r x t k : Rat)
    (hrx : x ≤ r) (ht : 1/2 ≤ t) (hk : 0 ≤ k)
    (h2 : (r-x)*(r-x) ≤ 3*t*k*k) : r-x ≤ 3*t*k := by
  have ht0 : 0 ≤ t := by grind
  have h3t : 0 ≤ 3*t := by grind
  have hu : 0 ≤ 3*t*k := Rat.mul_nonneg h3t hk
  have hv : 0 ≤ 3*t*k*k := Rat.mul_nonneg hu hk
  have hs : (1:Rat) ≤ 3*t := by grind
  have hv2 := Rat.mul_le_mul_of_nonneg_right hs hv
  have hsq : 3*t*k*k ≤ (3*t*k)*(3*t*k) := by grind
  by_cases hn : r-x ≤ 3*t*k
  · exact hn
  · exfalso
    have hlt : 3*t*k < r-x := Rat.not_le.mp hn
    have hp : 0 < r-x := by grind
    have hlt1 := Rat.mul_lt_mul_of_pos_right hlt hp
    have hle2 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hlt) hu
    grind

theorem large_coordinate (r x t k : Rat)
    (hrx : x ≤ r) (hx : 0 < x) (_ht : 0 ≤ t) (_hk : 0 ≤ k)
    (h2 : (r-x)*(r+x) ≤ 3*t*k*x) : r-x ≤ 3*t*k := by
  have hdiff : 0 ≤ r-x := by grind
  have hsum : x ≤ r+x := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hsum hdiff
  have hle : (r-x)*x ≤ (3*t*k)*x := Rat.le_trans hm h2
  exact Rat.le_of_mul_le_mul_right hle hx

theorem relative_gap (r x t s k : Rat)
    (hrx : x ≤ r) (_hr1 : r ≤ 1) (_hs0 : 0 ≤ s) (hk : 0 ≤ k)
    (hgap : r-x ≤ 3*t*k) (hts : t ≤ 4*s) (hsr : s ≤ 2*(1-r)) :
    0 ≤ (1-x)-(1-r) ∧ (1-x)-(1-r) ≤ 24*k*(1-r) := by
  have ht1 := Rat.mul_le_mul_of_nonneg_right hts hk
  have ht2 := Rat.mul_le_mul_of_nonneg_right hsr hk
  grind

theorem reflect_error (q q0 e : Rat) (hq : q0 ≤ q) (_h0 : 0 ≤ q0)
    (h1 : q0 ≤ 1) (he : 0 ≤ e) (hgap : q-q0 ≤ e*q0) :
    0 ≤ (2-q0)-(2-q) ∧ (2-q0)-(2-q) ≤ e*(2-q0) := by
  have hle : q0 ≤ 2-q0 := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hle he
  grind

-- Exact identity behind comparing h(s) and h(tau).
theorem ratio_bridge (w a b q : Rat)
    (hb : 1 ≤ b) (ha : a ≤ 2) (ha0 : 0 ≤ a)
    (hq : q*b = w*a) (_hw : 0 ≤ w)
    (d e : Rat) (hd : w-1 ≤ d) (hd' : 1-w ≤ d)
    (he : a-b ≤ e) (he' : b-a ≤ e) :
    q-1 ≤ 2*d+e ∧ 1-q ≤ 2*d+e := by
  have hd0 : 0 ≤ d := by grind
  have he0 : 0 ≤ e := by grind
  have hda := Rat.mul_le_mul_of_nonneg_right hd ha0
  have hda' := Rat.mul_le_mul_of_nonneg_right hd' ha0
  have had := Rat.mul_le_mul_of_nonneg_left ha hd0
  have hde : 0 ≤ 2*d+e := by grind
  have hdb := Rat.mul_le_mul_of_nonneg_left hb hde
  have hupper : (q-1)*b ≤ (2*d+e)*b := by grind
  have hlower : (1-q)*b ≤ (2*d+e)*b := by grind
  have hb0 : 0 < b := by grind
  exact ⟨Rat.le_of_mul_le_mul_right hupper hb0, Rat.le_of_mul_le_mul_right hlower hb0⟩

#print axioms gap_sandwich
#print axioms difference_of_squares
#print axioms small_coordinate
#print axioms large_coordinate
#print axioms relative_gap
#print axioms reflect_error
#print axioms ratio_bridge

end HyperplaneQuantile29
