import Std

namespace EdgeSearch86

/-- The conservative uniform logarithmic-convexity threshold, denominator-cleared. -/
theorem threshold (t : Rat) (ht : 15 ≤ t) :
    16*t+8 < (t+1)*(t+1) := by
  have h0 : 0 ≤ (t-15)*(t+1) := Rat.mul_nonneg (by grind) (by grind)
  grind

/-- Positive-a, one-bridge ratio convexity: the exact numerator of h''. -/
theorem one_bridge_positive (t c : Rat) (ht : 2 ≤ t) (hc0 : 0 < c) (hc1 : c < 1) :
    0 < 2*t*t-4*c*t+c*c-c := by
  have h0 : 0 ≤ 2*(t-2)*(t+2-2*c) := by
    apply Rat.mul_nonneg
    · apply Rat.mul_nonneg <;> grind
    · grind
  have h1 : 0 < (1-c)*(8-c) := Rat.mul_pos (by grind) (by grind)
  grind

/-- Negative fractional-a, one-bridge ratio convexity after two small sizes. -/
theorem one_bridge_negative (t c : Rat) (ht : 4 ≤ t) (hc0 : 1 < c) (hc1 : c < 2) :
    0 < 2*t*t-4*c*t+c*c-c := by
  have h0 : 0 ≤ 2*(t-4)*(t+4-2*c) := by
    apply Rat.mul_nonneg
    · apply Rat.mul_nonneg <;> grind
    · grind
  have h1 : 0 < c*(c-1) := Rat.mul_pos (by grind) (by grind)
  have h2 : 0 ≤ 16*(2-c) := Rat.mul_nonneg (by grind) (by grind)
  grind

/-- Identity underlying the weighted pair monotonicity (without division). -/
theorem pair_mean_identity (wl wr hl hr : Rat) :
    2*(wl*hl+wr*hr) = (wl+wr)*(hl+hr)+(wl-wr)*(hl-hr) := by grind

end EdgeSearch86
#print axioms EdgeSearch86.threshold
#print axioms EdgeSearch86.one_bridge_positive
#print axioms EdgeSearch86.one_bridge_negative
#print axioms EdgeSearch86.pair_mean_identity
