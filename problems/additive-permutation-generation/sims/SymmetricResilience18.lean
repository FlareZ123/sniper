import Lean

namespace SymmetricResilience18

-- All statements concern integer scalar estimates.  The graph argument and
-- passage to the integral quotient are supplied separately in the manuscript.

theorem short_halves (t r D d h : Int)
    (ht : 64 <= t) (hr : 17*t+32 <= 8*r)
    (hD : 0 <= D ∧ 8*D <= t) (hd : 1 <= d ∧ d <= D)
    (hh : 2*h <= d ∧ d < 2*(h+1)) :
    r-h-t >= t+2 ∧ 2*r+1-d > 3*t := by omega

theorem minimal_gap_ranges (t r d k : Int)
    (ht : 64 <= t) (hr : 17*t+32 <= 8*r)
    (hd : 1 <= d ∧ d <= t+1) (hk : 0 <= k ∧ k <= 9) :
    2*r+1-d > 3*t+k ∧ 3*r-6*t+1 > 2*k ∧ 2*r-4*t > k := by omega

theorem same_sign_gap (t r k p q : Int)
    (hs : 3*r-6*t+1 > 2*k)
    (hp : p >= 2*r-3*t+1-k) (hq : q >= 2*r-3*t+1-k) :
    p+q-r-1 > 0 ∧ 2*r+1-q > 3*t+k-(p+q-r-1) := by omega

theorem opposite_sign_gap (t r k d : Int) (h : 2*r-4*t > k) :
    2*r+1-d-2*t-k > 2*t-(d-1) := by omega

theorem reflected_gap_budget (t r d : Int)
    (hr : 17*t+32 <= 8*r) (hd : 2*r-4*t <= d) :
    4*(d-1)>t := by omega

theorem central_gap (t r d e : Int)
    (hr : 17*t+32 <= 8*r) (hd : 2*r-4*t <= d)
    (he : e <= t-2*d+3) :
    3*(e-d+1) < 2*r+1-e-3*t := by omega

theorem core_width (t r d x P v : Int)
    (hr : 17*t+32 <= 8*r) (hd : 2*r-4*t <= d)
    (hx : x >= 2*r-3*t+1-d) (hP : 2*P<=t)
    (hv : v = t-2*(d-1)) : x > P+v := by omega

theorem merge_bound (t r d x v L R' : Int)
    (hr : 17*t+32 <= 8*r) (hd : 2*d<=t+2)
    (hx : x>=2*r-3*t+1-d) (hv : v=t-2*(d-1))
    (hL : L<=t ∧ L<=2*t-2*R')
    (hR : R'=r-x-d ∨ R'=x-1) : 2*x>2*L+v+2 := by
  rcases hR with hR|hR
  · by_cases h : 2*x > 2*t+v+2
    · omega
    · omega
  · omega

theorem negative_neighbour_window (r x d R' z : Int)
    (hx : 1<=x) (hd : 1<=d) (hR : 0<=R' ∧ R'<=r-x-d ∧ R'<=x-1)
    (hz : r-x-d-R'<=z ∧ z<=r-x-d) :
    -r<=-r+z ∧ -r+z+d<=-x ∧ 0<=r-x-d-z ∧ r-x-d-z<=x-1 := by omega

theorem extension_window (M x j : Int) (hx : 1<=x) (hM : x<=M)
    (hj : M+1-x<=j ∧ j<=M) :
    1<=j ∧ 1<=M+1-j ∧ M+1-j<=x := by omega

#print axioms short_halves
#print axioms minimal_gap_ranges
#print axioms same_sign_gap
#print axioms opposite_sign_gap
#print axioms reflected_gap_budget
#print axioms central_gap
#print axioms core_width
#print axioms merge_bound
#print axioms negative_neighbour_window
#print axioms extension_window

end SymmetricResilience18
