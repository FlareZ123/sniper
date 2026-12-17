import Std
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace OuyangFrontier16

-- Exactly the nonincreasing positive run-length partitions used by the search.
def partitions : Nat → Nat → Nat → List (List Nat)
  | rem, 0, _ => if rem = 0 then [[]] else []
  | rem, k+1, top =>
    let hi := min top (rem-k)
    let lo := (rem+k)/(k+1)
    ((List.range' lo (hi+1-lo)).reverse).flatMap (fun x =>
      (partitions (rem-x) k x).map (fun xs => x::xs))

def finalFive : List (List Nat) :=
  [[4,3,2,2,2,2,1], [4,2,2,2,2,2,2], [3,3,3,3,2,1,1],
   [3,3,3,2,2,2,1], [3,3,2,2,2,2,2]]

theorem partitionCount : (partitions 16 7 16).length = 28 := by decide
theorem exactFinalFive : (partitions 16 7 16).drop 23 = finalFive := by decide

-- The two kinds of loss used by the support-count filter: old hits and
-- disjoint antipodal pairs not counted as old hits. This checks the arithmetic
-- implication; the geometric identification of these counts is in the proof.
theorem crossPrune (old t hits merges : Nat)
    (h : old + (t - (hits+merges)) ≤ 20) : old+t ≤ 20+hits+merges := by omega

theorem lossNoByteOverflow (t hits merges : Nat) (ht : t ≤ 64)
    (hh : hits ≤ t) (hm : 2*merges ≤ t) : hits+merges < 256 := by omega

#print axioms partitionCount
#print axioms exactFinalFive
#print axioms crossPrune
#print axioms lossNoByteOverflow
end OuyangFrontier16
