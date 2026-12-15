import Std

namespace ChuDense62

def has (m i : Nat) : Bool := i == 0 || (i > 0 && m.testBit (i-1))
def rep (m n k : Nat) : Bool := (List.range (k+1)).any fun i => has m i && has n (k-i)
def cnt (m n : Nat) : Nat := ((List.range 6).filter fun k => rep m n k).length

def fringeCheck : Bool := (List.range 32).all fun l => (List.range 32).all fun r =>
  cnt l l + cnt r r <= 2 * cnt l r
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem universalFringe : fringeCheck = true := by decide

theorem pathCover (v : Nat) (hv : 2 <= v) : v <= 3 * (v/2) := by omega
theorem coverExcludesLow (n h : Nat) (hh : 0 < h) (hn : 4*h <= n) (hcover : n <= 3*h) : False := by omega
theorem disjointFringes (n h : Nat) (hn : 4*h <= n) : 2*h + 2*h <= n := by omega
theorem countExcess (h l r d : Int) : 2*(h-d)-(4*h-l-r) = l+r-2*d-2*h := by omega
theorem trimSpan (h n s : Nat) (hn : 4*h <= n) (hs : s <= h) : 4*(h-s) <= n-s := by omega

def lowCover (n d : Nat) : Nat := (d - n%d) * ((n/d)/2) + (n%d) * ((n/d+1)/2)
def exceptions : List (Nat × Nat) := (List.range 3).flatMap fun i =>
  ((List.range 6).filter fun j => lowCover (16+i) (j+1) <= 6).map fun j => (16+i,j+1)
theorem exactShortExceptions : exceptions = [(16,5),(16,6),(17,6),(18,6)] := by decide

#print axioms universalFringe
#print axioms pathCover
#print axioms coverExcludesLow
#print axioms disjointFringes
#print axioms countExcess
#print axioms trimSpan
#print axioms exactShortExceptions
end ChuDense62
