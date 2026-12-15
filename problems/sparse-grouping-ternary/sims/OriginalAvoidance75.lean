import Std

namespace OriginalAvoidance75

-- Arithmetic interface for the relative mean-oscillation stopping lemma.
-- All rational statements are exact; the manuscript proves the tree/real lemmas.
theorem stopping_overshoot (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1 / 32) :
    4*x + 3*x*(1+4*x) ≤ 8*x := by
  have h := Rat.mul_le_mul_of_nonneg_right h1 h0
  grind

theorem variance_recurrence (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1 / 32) :
    16 + (64 + 64*(1+8*x)^2)/4 ≤ 64 := by
  have h : 1+8*x ≤ 5/4 := by grind
  have hz : 0 ≤ 1+8*x := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right h hz
  have h3 := Rat.mul_le_mul_of_nonneg_left h (show (0:Rat) ≤ 5/4 by grind)
  grind

theorem coarse_oscillation_budget (t r a b c d : Rat)
    (hr : r ≤ t/2) (ha : a ≤ 2*r+4*t) (hb : b ≤ 4*t)
    (hc : c ≤ 4*t) (hd : d ≤ 2*4*t) : a+b+c+d ≤ 21*t := by
  grind

theorem coarse_oscillation_sharp_budget (t r u v w z : Rat)
    (hr : r ≤ t/2) (hu : u ≤ 2*r+4*t) (hv : v ≤ 4*t)
    (hw : w ≤ 4*t) (hz : z ≤ 2*t) : u+v+w+v+z ≤ 19*t := by
  grind

theorem affinity_positive (t : Rat) (h0 : 0 ≤ t) (h1 : t ≤ 1/640) :
    (1:Rat)/2 ≤ 1-12800*t^2 := by
  have h := Rat.mul_le_mul_of_nonneg_right h1 h0
  grind

theorem tail_rounding (m k r : Nat) (_hm : 0 < m) (hk : 0 < k) (hr : r < m) :
    2*(m*k) ≥ m*k+r := by
  have h : m ≤ m*k := by
    have := Nat.mul_le_mul_left m (show 1 ≤ k by omega)
    simpa using this
  omega

theorem heavy_overlap_bound (m k : Nat) (_hm : 0 < m) (_hk : 0 < k) (hkm : k ≤ m)
    (r : Nat) (hr : r*k ≤ m+2*k) : r*k ≤ 3*m := by
  omega

#print axioms stopping_overshoot
#print axioms variance_recurrence
#print axioms coarse_oscillation_budget
#print axioms coarse_oscillation_sharp_budget
#print axioms affinity_positive
#print axioms tail_rounding
#print axioms heavy_overlap_bound
end OriginalAvoidance75
