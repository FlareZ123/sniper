import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace RoutedOrbit21

/-- Opposite-sign cross-tag pairs always lie in the literal interval. -/
theorem opposite_valid (r x y : Int) (hx0 : 0<=x) (hx : x<=r)
    (hy0 : y<=0) (hy : -r<=y) : -r<=x+y /\ x+y<=r := by omega

/-- If all four cross-tag neighbors of a nonnegative hole are invalid,
    their strict inequalities contradict balance. -/
theorem nonisolated_positive (r x x' a b c d : Int)
    (hx : x<=r) (hx' : -r<=x') (hs : x+x'+a+b+c+d=0)
    (ha : r<x+a) (hb : r<x+b) (hc : r<x+c) (hd : r<x+d) : False := by omega

theorem nonisolated_negative (r x x' a b c d : Int)
    (hx : -r<=x) (hx' : x'<=r) (hs : x+x'+a+b+c+d=0)
    (ha : x+a < -r) (hb : x+b < -r) (hc : x+c < -r) (hd : x+d < -r) : False := by omega

theorem invalid_upper_signs (r x y : Int) (hx : x<=r) (hy : y<=r)
    (h : r<x+y) : 0<x /\ 0<y := by omega

theorem invalid_lower_signs (r x y : Int) (hx : -r<=x) (hy : -r<=y)
    (h : x+y< -r) : x<0 /\ y<0 := by omega

/-- A cross pair of two disjoint old edges cannot query either old third label. -/
theorem cross_query_fresh_root (a b c a' b' c' : Int)
    (h1 : a+b+c=0) (h2 : a'+b'+c'=0)
    (ha : a ≠ a') (hb : b ≠ b') : -a-b' ≠ c /\ -a-b' ≠ c' := by omega

theorem pivot_sum (a b x y z : Int) (h1 : a+b+z=0) (h2 : x+y+z=0) :
    a+b=x+y := by omega

/-- The outgoing pair uses one newest hole and one distinct older hole.
    It cannot query the latest old edge's already used third coordinate. -/
theorem newest_no_self_query (x y z u : Int) (h : x+y+z=0) (hu : u ≠ y) :
    -x-u ≠ z := by omega

theorem latest_pair_no_hole_triple (x y z u : Int) (h : x+y+z=0) (hu : u ≠ z) :
    x+y+u ≠ 0 := by omega

/-- Subsets containing both replaced holes keep their sum. -/
theorem subset_both_conserved (a b x y s : Int) (h : a+b=x+y) :
    s+a+b=s+x+y := by omega

/-- Subsets containing exactly one newest hole pin its free coordinate. -/
theorem subset_one_pin (x x' s t : Int) (h1 : s+x=t) (h2 : s+x'=t) : x=x' := by omega

/-- A nonempty exponent range, scaled by 100: b=24/100, gamma=51/100. -/
theorem exponent_witness : (50:Nat)<51 /\ 51+2*24<100 := by decide

#print axioms opposite_valid
#print axioms nonisolated_positive
#print axioms nonisolated_negative
#print axioms invalid_upper_signs
#print axioms invalid_lower_signs
#print axioms cross_query_fresh_root
#print axioms pivot_sum
#print axioms newest_no_self_query
#print axioms latest_pair_no_hole_triple
#print axioms subset_both_conserved
#print axioms subset_one_pin
#print axioms exponent_witness

end RoutedOrbit21
