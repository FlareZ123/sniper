import Std.Tactic

set_option maxRecDepth 10000
set_option maxHeartbeats 0
-- The exact four independent uniform phases in the matching-conflict repair.
def misses (a b : Nat) : Nat := (if a = 0 then 0 else 1) + (if b = 0 then 0 else 1)
def minMissSum : Nat :=
  ((List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
    (List.range 4).flatMap fun c => (List.range 4).map fun d =>
      min (misses a b) (misses c d)).sum

theorem exactPhaseSum : minMissSum = 306 := by decide

theorem cutDeficiency (x q1 q3 deficit : Nat)
    (hcut : q1 + 3*q3 <= 3*x) (hdef : deficit+x <= q1+q3) :
    3*deficit <= 2*q1 := by omega

theorem cleanCharge (total : Nat) (h : total + 256 = minMissSum) : total = 50 := by
  have := exactPhaseSum
  omega

theorem sumCost (n w d c : Nat)
    (hD : d <= 3*w) (hC : c <= 2*w) :
    1177*n + 4096*d + 256*c <= 1177*n + 12800*w := by omega

theorem girth2048 (n m p c blocks w v : Nat)
    (hm : 6144*m <= 2*n)
    (hp : 2*p <= 3*m)
    (hc : 2048*c <= n)
    (hblocks : 2040*blocks <= n+2040*(p+c))
    (hw : w <= m+2*blocks)
    (hcost : 4096*v <= 1177*n+12800*w) : 500*v <= 149*n := by omega

theorem girth1650 (n m p c blocks w v : Nat)
    (hm : 4950*m <= 2*n)
    (hp : 2*p <= 3*m)
    (hc : 1650*c <= n)
    (hblocks : 1645*blocks <= n+1645*(p+c))
    (hw : w <= m+2*blocks)
    (hcost : 4096*v <= 1177*n+12800*w) : 10*v <= 3*n := by omega

#print axioms exactPhaseSum
#print axioms cutDeficiency
#print axioms cleanCharge
#print axioms sumCost
#print axioms girth2048
#print axioms girth1650
