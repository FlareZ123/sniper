import Std

namespace BearingGrafts30
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Cyc := Nat × Nat -- outdegree, permutation-cycle length

def splits {α : Type} : List α → List (List α × List α)
  | [] => [([], [])]
  | a :: as => (splits as).flatMap (fun (l,r) => [(a::l,r),(l,a::r)])

def orbitWeight (cap : Nat) (cs : List Cyc) : Nat :=
  let len := cs.foldl (fun s z => s+z.2) 0
  let maxDeg := cs.foldl (fun s z => max s z.1) 0
  let common := cs.foldl (fun s z => Nat.gcd s z.2) 0
  ((List.range common).map (fun q => q+1)).foldl
    (fun s q => s + if common % q = 0 && len ≤ (cap-maxDeg)*q
      then q^(cs.length-1) else 0) 0

def fixedCount (cap : Nat) : Nat → List Cyc → Nat
  | _, [] => 1
  | 0, _::_ => 0
  | fuel+1, a::as => (splits as).foldl
      (fun s (l,r) => s + orbitWeight cap (a::l) * fixedCount cap fuel r) 0

def side : List Cyc := [(1,1),(1,1),(2,1),(3,1),(4,1)]

theorem identityCount : fixedCount 9 8 ([(0,1),(0,1),(0,1)] ++ side) = 4089 := by decide
theorem swapCount : fixedCount 9 8 ([(0,1),(0,2)] ++ side) = 1051 := by decide
theorem threeCycleCount : fixedCount 9 8 ([(0,3)] ++ side) = 237 := by decide
theorem graftOrbits : (4089+3*1051+2*237 : Nat) = 6*1286 := by decide
theorem bellSeven : fixedCount 9 7 (List.replicate 7 (0,1)) = 877 := by decide
theorem amplification : (1286*2*3*5 : Nat) = 38580 := by decide
theorem entropyGap : 2*877^4 < (1286 : Nat)^4 := by decide
theorem improvesEight : 16110^19 < (38580 : Nat)^18 := by decide

#print axioms identityCount
#print axioms swapCount
#print axioms threeCycleCount
#print axioms graftOrbits
#print axioms bellSeven
#print axioms amplification
#print axioms entropyGap
#print axioms improvesEight


-- Degree ten: independent enumeration of the tight graft's S3 Burnside data.
def sideTen : List Cyc := [(1,1),(1,1),(2,1),(3,1),(3,1),(4,1)]
theorem tenIdentityCount : fixedCount 10 9 ([(0,1),(0,1),(0,1)] ++ sideTen) = 21081 := by decide
theorem tenSwapCount : fixedCount 10 9 ([(0,1),(0,2)] ++ sideTen) = 4977 := by decide
theorem tenThreeCycleCount : fixedCount 10 9 ([(0,3)] ++ sideTen) = 1053 := by decide
theorem tenGraftOrbits : (21081+3*4977+2*1053 : Nat) = 6*6353 := by decide
theorem bellEight : fixedCount 10 8 (List.replicate 8 (0,1)) = 4140 := by decide
theorem tenAmplification : (6353*2*3*5*8 : Nat) = 1524720 := by decide
theorem tenEntropyGap : 2*4140^4 < (6353 : Nat)^4 := by decide
theorem improvesNine : 38580^25 < (1524720 : Nat)^19 := by decide
#print axioms tenIdentityCount
#print axioms tenSwapCount
#print axioms tenThreeCycleCount
#print axioms tenGraftOrbits
#print axioms bellEight
#print axioms tenAmplification
#print axioms tenEntropyGap
#print axioms improvesNine
end BearingGrafts30
