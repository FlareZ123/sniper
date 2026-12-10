import Std

set_option maxHeartbeats 1500000
namespace PhaseEnvelope25

theorem sub_nn {a b : Rat} (h : a ≤ b) : 0 ≤ b-a := (Rat.le_iff_sub_nonneg a b).mp h

theorem product_le {a b x y : Rat} (ha : 0 ≤ a) (hy : 0 ≤ y)
    (hax : a ≤ x) (hby : b ≤ y) : a*b ≤ x*y :=
  Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hby ha) (Rat.mul_le_mul_of_nonneg_right hax hy)

/-- The extra inverse denominator is supermultiplicative under parallel
    terminal-degree multiplication, after cross multiplication. -/
theorem inverse_denom_gap {s a b : Rat} (hs : 0 ≤ s) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    1-s*(a*b-1) ≤ (1-s*(a-1))*(1-s*(b-1)) := by
  have p := Rat.mul_nonneg (Rat.mul_nonneg hs (show 0 ≤ 1+s by grind))
    (Rat.mul_nonneg (sub_nn ha) (sub_nn hb))
  grind

/-- The internal degree budget controls the sum as well as product. -/
theorem inner_sum {y z E : Rat} (hy : 1 ≤ y) (hz : 1 ≤ z) (hp : y*z ≤ E) :
    y+z ≤ E+1 := by
  have h := Rat.mul_nonneg (sub_nn hy) (sub_nn hz)
  grind

theorem inner_product_cap {y z E K : Rat} (hy : 1 ≤ y) (hz : 1 ≤ z)
    (hp : y*z ≤ E) (hk : 0 ≤ K) :
    (y+K)*(z+K) ≤ (1+K)*E+K+K*K := by
  have h := inner_sum hy hz hp
  have hh := Rat.mul_le_mul_of_nonneg_left h hk
  grind

/-- The limiting absolute-deviation comparison in the nondegenerate series
    case, with X=x^A and t=|F2|/Q. -/
theorem deviation_limit {X t m : Rat} (hX : 1 ≤ X) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (hm : m ≤ 1 ∨ m ≤ X-1) : m*t ≤ X-1+t := by
  rcases hm with hm|hm
  · have h := Rat.mul_le_mul_of_nonneg_right hm ht0
    grind
  · have h := Rat.mul_le_mul_of_nonneg_right hm ht0
    have h' := Rat.mul_nonneg (sub_nn hX) (sub_nn ht1)
    grind

/-- Small normalized inner modulus: the slack of the blended bound pays
    the two additive units in |F1-1| <= x+1. -/
theorem magnitude_small_t {x t w d beta : Rat}
    (hx : 1 ≤ x) (ht : 0 ≤ t) (hw : t ≤ w) (hd : 0 ≤ d)
    (htd : 2*t ≤ d) (hden : d ≤ 1-t) (hb : 0 ≤ beta)
    (hbd : 2 ≤ beta*d) :
    (x+1)*t ≤ (x-1+beta*w)*(1-t) := by
  have p := Rat.mul_nonneg (sub_nn hx) (sub_nn (show t ≤ 1-t by grind))
  have bw := Rat.mul_le_mul_of_nonneg_left hw hb
  have p2 := Rat.mul_le_mul_of_nonneg_right hbd ht
  have p3 := Rat.mul_le_mul_of_nonneg_left hden (show 0 ≤ beta*t by exact Rat.mul_nonneg hb ht)
  have p4 := Rat.mul_le_mul_of_nonneg_right bw (show 0 ≤ 1-t by grind)
  grind

/-- Large normalized inner modulus: the internal budget gives numerator
    at most r+t, which is covered by beta*w*(1-t). -/
theorem magnitude_large_t {r t w beta : Rat}
    (hr : 0 ≤ r) (hr1 : r ≤ 1) (ht : 0 ≤ t) (htr : t ≤ r)
    (hw : t ≤ w) (hbig : 1-r ≤ 2*t) (hb : 0 ≤ beta)
    (hbeta : 4*r ≤ beta*(1-r)*(1-r)) :
    r+t ≤ beta*w*(1-t) := by
  have hp := Rat.mul_le_mul_of_nonneg_right hbig (Rat.mul_nonneg hb (sub_nn hr1))
  have hden := Rat.mul_le_mul_of_nonneg_left (show 1-r ≤ 1-t by grind) (Rat.mul_nonneg hb ht)
  have hwt := Rat.mul_le_mul_of_nonneg_right (Rat.mul_le_mul_of_nonneg_left hw hb) (show 0 ≤ 1-t by grind)
  grind

/-- If the high-inner child has deviation >1, the other internal
    terminal exponent is uniformly bounded. -/
theorem high_inner_budget {c Y z r m : Rat}
    (hc : 0 < c) (hY : 0 < Y) (hz : 0 ≤ z)
    (hden : 0 < 1-c*Y) (hm : 1 < m) (hmul : m*(1-c*Y) ≤ c*Y)
    (hprod : Y*z ≤ r) : z ≤ 2*c*r := by
  have h := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hm) (Rat.le_of_lt hden)
  have hp := Rat.mul_le_mul_of_nonneg_right (show 1 ≤ 2*c*Y by grind) hz
  have hp2 := Rat.mul_le_mul_of_nonneg_left hprod (show 0 ≤ 2*c by grind)
  grind

/-- The bounded outer, high-inner phase case for w >= 2. -/
theorem large_outer_compare {w r beta : Rat} (hw : 2 ≤ w) (hr : 0 ≤ r)
    (hb : 0 ≤ beta) (hbeta : 2 ≤ beta*(1-r)) :
    1+w+beta*r ≤ 1+beta*(w-1) := by
  have hb1 : 1 ≤ beta := by
    have h := Rat.mul_nonneg hb hr
    grind
  have h := Rat.mul_nonneg (sub_nn hw) (sub_nn hb1)
  grind

#print axioms inverse_denom_gap
#print axioms inner_sum
#print axioms inner_product_cap
#print axioms deviation_limit
#print axioms magnitude_small_t
#print axioms magnitude_large_t
#print axioms high_inner_budget
#print axioms large_outer_compare
end PhaseEnvelope25
