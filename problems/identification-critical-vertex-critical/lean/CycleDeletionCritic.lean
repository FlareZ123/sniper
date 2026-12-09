import Lean

namespace CycleDeletionCritic

-- A clockwise arc between surviving endpoints has old length k + holes.
-- The run-length constraints give the last two hypotheses.
theorem compressed_edge (r k holes : Nat)
    (hr : 1 <= r) (hshort : holes = 0 -> k + 1 <= r)
    (hlong : 2 <= holes -> r <= k) :
    k + holes <= r ↔ k <= r - 1 := by
  constructor
  · intro h
    by_cases hz : holes = 0
    · have := hshort hz; omega
    · omega
  · intro h
    by_cases htwo : 2 <= holes
    · have := hlong htwo; omega
    · omega

-- Three run lengths with maximum r and total 3r-1 or 3r.
theorem balanced_runs (r a b c n : Nat)
    (ha : a <= r) (hb : b <= r) (hc : c <= r)
    (hs : a + b + c + 3 = n) (hn : 3*r+2 <= n) :
    r-1 <= a ∧ r-1 <= b ∧ r-1 <= c ∧ n <= 3*r+3 := by
  omega

-- For the balanced three-deletion case, the smaller power is in the
-- undeleted sharp-formula interval.
theorem compressed_range (r n : Nat) (hr : 4 <= r)
    (hlo : 3*r+2 <= n) (hhi : n <= 3*r+3) :
    3*(r-1)+2 <= n-3 ∧ n-3 <= 4*(r-1)+1 ∧
    (n-3+2*(r-1)+2)/3 = (n-3+2*r)/3 := by
  omega

-- At n=3r+1 a branch avoiding the full singleton arc has just one
-- possible partner if it is connected and covers every singleton.
theorem boundary_pair (r x y : Int) (hr : 1 <= r)
    (hy : -r <= y ∧ y <= -1) (hx : r+1 <= x ∧ x <= 2*r)
    (hedge : x-y <= r ∨ 2*r+1 <= x-y)
    (hcover : x-r <= y+r+1) : x-y = 2*r+1 := by
  omega

-- A connected pair avoiding the common neighborhood leaves an entire
-- interval of L = n-3r-1 consecutive nonneighbors in the singleton arc.
theorem longer_gap (r n d x y : Int) (hr : 1 <= r)
    (hn : 3*r+2 <= n) (hd : 0 <= d ∧ d <= r)
    (hy : -r <= y ∧ y <= d-r-1) (hx : r+1 <= x ∧ x <= d+r)
    (hconn : n-r <= x-y) (z : Int)
    (hz : y+r+1 <= z ∧ z <= y+r+1+(n-3*r-1)-1) :
    1 <= z ∧ z <= d-1 ∧ r+1 <= z-y ∧ z-y <= n-r-1 ∧
    r+1 <= x-z ∧ x-z <= n-r-1 := by
  omega

-- Count refinement after charging deleted common-neighborhood positions.
theorem refined_count (N r s p k delta : Nat)
    (hsize : 3*k <= N+2*s+p) (hp : p+2*s+delta <= 2*r+2) :
    3*k+delta <= N+2*r+2 := by
  omega

-- Equality at the even-deletion boundary forces a full singleton arc
-- and a spanning model of singleton and pair branches (via its size bound).
theorem boundary_equality (r t N k s : Nat)
    (hN : N+t = 3*r+1) (ht : t % 2 = 0)
    (hk : k = (N+r+1)/2) (hs : s <= r+1)
    (hsize : 2*k <= N+s) : s = r+1 ∧ 2*k = N+s := by
  omega

#print axioms compressed_edge
#print axioms balanced_runs
#print axioms compressed_range
#print axioms boundary_pair
#print axioms longer_gap
#print axioms refined_count
#print axioms boundary_equality

end CycleDeletionCritic
