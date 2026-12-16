import Std.Tactic

namespace ClosestNeighbor105
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

-- Integer bounds for k, the number of bad core gaps.
theorem gap_sum (t d k : Int) (hd : 2 <= d) (hd' : d <= t + 1)
    (hk : 0 <= k) (hm : (d - 1) * k <= t) : d + k <= t + 2 := by
  by_cases hk1 : k <= 1
  · omega
  have h := Int.mul_nonneg (show 0 <= d - 2 by omega) (show 0 <= k - 1 by omega)
  simp [Int.sub_mul, Int.mul_sub] at h hm
  omega

theorem short_gap_sum (t d k : Int) (hd : 6 <= d) (hshort : 2 * d <= t)
    (hk : 0 <= k) (hm : (d - 1) * k <= t) : 2*d + 4*k <= t + 12 := by
  by_cases hk' : k <= 3
  · omega
  have h := Int.mul_nonneg (show 0 <= d - 5 by omega) (show 0 <= k - 2 by omega)
  simp [Int.sub_mul, Int.mul_sub] at h hm
  omega

theorem short_gap_sum2 (t d k : Int) (hd : 6 <= d) (hshort : 2*d <= t)
    (hk : 0 <= k) (hm : (d-1)*k <= t) : 2*d+k <= t+3 := by
  by_cases hk' : k <= 3
  · omega
  have h := Int.mul_nonneg (show 0 <= d-3 by omega) (show 0 <= k-2 by omega)
  simp [Int.sub_mul, Int.mul_sub] at h hm
  omega

theorem long_gap_count (t d k : Int) (hd : 6 <= d) (hlong : t < 2*d)
    (hk : 0 <= k) (hm : (d-1)*k <= t) : k <= 2 := by
  by_cases hk' : k <= 2
  · exact hk'
  have h := Int.mul_nonneg (show 0 <= d-1 by omega) (show 0 <= k-3 by omega)
  simp [Int.sub_mul, Int.mul_sub] at h hm
  omega

-- Radius r=3t-q, core s=r-q and surplus delta=t-2q.
variable (t q r s delta : Int)
variable (ht : 12 <= t) (hq : 0 <= q) (hdelta : 7 <= delta)
variable (hr : r = 3*t-q) (hs : s = r-q) (hrel : delta = t-2*q)
include ht hq hdelta hr hs hrel

theorem short_halves : r-2-2*t > 0 ∧ r-2-t > t ∧
    (r-2-2*t)+(r-2-t) > 2*t+2 ∧ r-2-t > 2*(q+3) := by omega

theorem short_isolation (d : Int) (hd : 1 <= d) (hd5 : d <= 5) :
    3*r+2-d > 2*(3*t+q+3) := by omega

theorem short_anchor (d : Int) (hd : d <= 5) : 2*s+1-d > 3*t := by omega

theorem core_neighbor : 2*r+1-s = 3*t+1 := by omega

theorem core_good (d k : Int) (hdk : d+k <= t+2) :
    2*s+1-d-2*t-k > t := by omega

theorem short_far (d k : Int) (hdk : 2*d+4*k <= t+12) :
    3*r+2-d > 2*(3*t+q+k) := by omega

theorem short_one_sign (d k : Int) (hk : 0 <= k) (hdk : 2*d+4*k <= t+12) :
    2*r+1-d-2*t-(q+k) > 2*t := by omega

theorem short_two_signs (d k : Int) (hdk : 2*d+k <= t+3) :
    2*r+1-d-2*t-(d+k-2*delta+1) > 2*t := by omega

theorem opposite_sign_count (d h : Int) (hlong : t < 2*d) (hh : 2*h <= d) :
    r-h-2*(t-d+1)-h > t := by omega

theorem same_sign_outside_excluded (d u2 v2 : Int)
    (hu : 2*q+d < u2) (hv : 2*s+2-d <= v2) : 2*r < u2+v2 := by omega

theorem long_cancellation (d k loss : Int) (hk : k <= 2) :
    2*r+1-d-2*t > (2*t-(d-1-loss)) + (2*q+k-loss) := by omega

theorem overshoot_inside (a d j : Int) (ha : 1 <= a) (haq : a <= q)
    (hlong : t < 2*d) (hj : a <= j) (hjd : j <= d) (hy : -s-a+d < 0) :
    -s <= -s-a+j ∧ -s-a+j <= s := by omega

theorem translated_label_core (x y d j : Int) (hd : 1 <= d) (hx : q < x) (hxd : x+d <= s)
    (hy : -r <= y+j) (hy0 : y+j <= 0) : -s <= -x-d-y-j ∧ -x-d-y-j <= s := by omega

theorem expansion_gain : s > 2*t ∧ (2*s-2*t) - 2*t = 2*(s-2*t) := by omega

end ClosestNeighbor105

#print axioms ClosestNeighbor105.gap_sum
#print axioms ClosestNeighbor105.short_gap_sum
#print axioms ClosestNeighbor105.short_gap_sum2
#print axioms ClosestNeighbor105.long_gap_count
#print axioms ClosestNeighbor105.short_halves
#print axioms ClosestNeighbor105.short_isolation
#print axioms ClosestNeighbor105.short_anchor
#print axioms ClosestNeighbor105.core_neighbor
#print axioms ClosestNeighbor105.core_good
#print axioms ClosestNeighbor105.short_far
#print axioms ClosestNeighbor105.short_one_sign
#print axioms ClosestNeighbor105.short_two_signs
#print axioms ClosestNeighbor105.opposite_sign_count
#print axioms ClosestNeighbor105.same_sign_outside_excluded
#print axioms ClosestNeighbor105.long_cancellation
#print axioms ClosestNeighbor105.overshoot_inside
#print axioms ClosestNeighbor105.translated_label_core
#print axioms ClosestNeighbor105.expansion_gain
