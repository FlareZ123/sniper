import Std

namespace FullOverlapResilience58

-- Use integer parameters throughout so half-coordinate bounds are doubled.
theorem shortHalves (t q a m : Int) (ha : a = t - 2*q)
    (_hm : 0 <= m) (hD : 2*m <= a-4) (ht : 0 < t)
    (_hq : 0 <= q) :
    0 < t-q-m ∧ t < 2*t-q-m ∧
    2*t+2 < (t-q-m)+(2*t-q-m) ∧
    2*(q+m+1) < 2*t-q-m := by omega

theorem shortFar (t q a r d m : Int) (ha : a=t-2*q)
    (hr : r=3*t-q) (hd : 1 <= d) (hD : d <= a-4)
    (_hm : 0 <= m) (hm2 : 2*m <= d) (ht : 0 < t) :
    2*(3*t+q+m+1) < 3*r+2-d := by omega

theorem coreNeighbor (t q r s d : Int) (hr : r=3*t-q)
    (hs : s=r-q) (hd : d <= s) :
    3*t+1 <= 2*r+1-d ∧ 3*t+1 = 2*r+1-s := by omega

theorem shortAnchor (t a s d : Int) (hs : s=2*t+a)
    (hd : d <= a-4) (ht : 0 < t) (ha : 0 <= a) :
    3*t < 2*s+1-d := by omega

theorem centralPrune (t a s d k : Int) (ha : 1 <= a)
    (hs : s=2*t+a) (hdk : d+k <= t+2) :
    3*t+k < 2*s+1-d := by omega

theorem sameSideOuter (q r s x y d : Int) (hs : s=r-q)
    (hx : q < x) (hy : s < y+d) : r < x+y+d := by omega

theorem badEndpoint (t q r d x k : Int) (hr : r=3*t-q)
    (hN : 2*r+1-d-x <= 3*t+q+k) :
    3*t-3*q+1-k <= x+d := by omega

-- The deleted interior points above the admissible start endpoint contribute
-- at most one destroyed start rather than two. The count E is max(0, ...).
theorem savedHoleCount (r d x y E : Int) (hd : 1 <= d)
    (hxy : x+y+d <= r) (hE : E = max 0 (x+y+2*d-r-1)) :
    0 <= E ∧ E <= d-1 ∧ x+y+2*d-r-1 <= E := by omega

theorem sameSignImpossible (t q r a d x y k E : Int)
    (hr : r=3*t-q) (ha : a=t-2*q) (ha0 : 0 <= a)
    (hk : 4*k <= t) (hx : 3*t-3*q+1-k <= x+d)
    (hE : x+y+2*d-r-1 <= E)
    (hy : 2*r+1-d-y <= 3*t+q+k-E) : False := by omega

-- For opposite bad starts, both translated endpoints lie in the core,
-- regardless of how far the noncore neighbor overshoots it.
theorem bothTranslatedEndpoints (r q s x y d j : Int)
    (hs : s=r-q) (hq : 0 <= q) (hx : q < x) (hx2 : x+d <= s)
    (hy : -r <= y) (hy2 : y+d < -q) (hd : 0 <= j) (hj : j <= d) :
    -s <= -x-y-d-j ∧ -x-y-d-j <= s ∧
    -s <= -x-y-j ∧ -x-y-j <= s := by omega

theorem shortEndpointLengths (d j : Int) (h1 : 1 <= j) (h2 : j < d) :
    1 <= d-j ∧ d-j < d := by omega

-- Pure equation cancellation for the translated pair of literal triples.
-- The manuscript uses the identical cancellation in any abelian group.
theorem twoEndpointCancellation (a0 a1 b c0 c1 c : Int)
    (h0 : a1+b+c0=0) (h1 : a0+b+c1=0)
    (hc0 : c0=c) (hc1 : c1=c) : a0=a1 := by omega

theorem overlapContradiction (t a s d k : Int) (hs : s=2*t+a)
    (hk : k < 2*a) (h : 2*s+1-d-2*t-k <= 2*t-d+1) : False := by omega

theorem extendCore (t S r : Int) (hS : 2*t < S) (hSr : S < r) :
    S < min r (2*S-2*t) ∧ 2*t < 2*S+1-min r (2*S-2*t) := by omega

#print axioms shortHalves
#print axioms shortFar
#print axioms coreNeighbor
#print axioms shortAnchor
#print axioms centralPrune
#print axioms sameSideOuter
#print axioms badEndpoint
#print axioms savedHoleCount
#print axioms sameSignImpossible
#print axioms bothTranslatedEndpoints
#print axioms shortEndpointLengths
#print axioms twoEndpointCancellation
#print axioms overlapContradiction
#print axioms extendCore

end FullOverlapResilience58
