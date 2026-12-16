import Std

namespace RobustPhase99

-- All arithmetic is over integers. Centered start coordinates are doubled.
theorem parameters (r t k d : Int)
    (ht : 0 ≤ t) (hk : 1 ≤ k) (hr : r ≥ 3*t+3*k)
    (hd : 1 ≤ d ∧ d ≤ t+2*k) :
    d ≤ r ∧ 2*d ≤ 2*r ∧ 2*r+1-d-3*t ≥ 2*t+4*k+1 ∧
    3*(2*r+1-d-3*t) ≥ 2*r+1 := by omega

theorem short_halves (r t k d p q : Int)
    (hr : r ≥ 3*t+3*k) (hd : 0 ≤ d ∧ d ≤ 4*k)
    (hp : p ≥ r-d/2-2*t) (hq : q ≥ r-d/2-2*t)
    (hs : p+q ≥ 2*r+1-d-2*t) :
    p ≥ t+k ∧ q ≥ t+k ∧ (p ≥ 2*t+k ∨ q ≥ 2*t+k) := by omega

theorem raw_count (r d i : Int)
    (hi : -r ≤ i ∧ i ≤ r-d) (hd : 1 ≤ d ∧ d ≤ r) :
    2*r+1-d-max 0 (-i-d)-max 0 i ≥ r+1 := by omega

theorem center_has_good (r t k d i : Int)
    (ht : 0 ≤ t) (hk : 1 ≤ k) (hr : r ≥ 3*t+3*k)
    (hd : 1 ≤ d ∧ d ≤ t+2*k)
    (hi : -r ≤ i ∧ i ≤ r-d)
    (hmid : -r ≤ 2*i+d ∧ 2*i+d ≤ r) :
    2*r+1-d-max 0 (-i-d)-max 0 i - 4*t ≥ k := by omega

theorem poor_is_far (r t k d i : Int)
    (ht : 0 ≤ t) (hk : 1 ≤ k) (hr : r ≥ 3*t+3*k)
    (hd : 1 ≤ d ∧ d ≤ t+2*k)
    (hi : -r ≤ i ∧ i ≤ r-d)
    (hpoor : 2*r+1-d-max 0 (-i-d)-max 0 i - 4*t < k) :
    2*i+d > r ∨ 2*i+d < -r := by omega

theorem opposite_raw (r d u v : Int)
    (hd : 0 ≤ d)
    (hu : -2*r+d ≤ u ∧ u ≤ 2*r-d)
    (hv : -2*r+d ≤ v ∧ v ≤ 2*r-d)
    (hopp : u ≥ 0 ∧ v ≤ 0 ∨ u ≤ 0 ∧ v ≥ 0) :
    -2*r ≤ u+v ∧ u+v ≤ 2*r := by omega

theorem far_edge_opposite (r u v : Int)
    (hr : 0 ≤ r)
    (hu : u > r ∨ u < -r) (hv : v > r ∨ v < -r)
    (he : -2*r ≤ u+v ∧ u+v ≤ 2*r) :
    u > r ∧ v < -r ∨ u < -r ∧ v > r := by omega

theorem no_poor_edge (r t k d g p q : Int)
    (hk : 1 ≤ k) (hr : r ≥ 3*t+3*k)
    (hd : d ≤ t+2*k)
    (hg : g ≥ 2*r+1-d-3*t)
    (hcover : p+q ≥ g-2*t)
    (hp : p < k) (hq : q < k) : False := by omega

theorem ample_degree (r t k raw : Int)
    (hr : r ≥ 3*t+3*k) (hraw : raw ≥ r+1) : raw-3*t ≥ 3*k+1 := by omega

theorem retained_rank_span (t k x y rankDiff : Int)
    (hx : x ≤ y) (hholes : y-x-rankDiff ≤ t)
    (hrank : rankDiff ≤ 2*k-1) : y-x ≤ t+2*k-1 := by omega

theorem balanced_block_min (k b : Int)
    (hk : k ≥ 6) (hb : 2*b ≥ k-2) : 3*b ≥ k := by omega

#print axioms parameters
#print axioms short_halves
#print axioms raw_count
#print axioms center_has_good
#print axioms poor_is_far
#print axioms opposite_raw
#print axioms far_edge_opposite
#print axioms no_poor_edge
#print axioms ample_degree
#print axioms retained_rank_span
#print axioms balanced_block_min

end RobustPhase99
