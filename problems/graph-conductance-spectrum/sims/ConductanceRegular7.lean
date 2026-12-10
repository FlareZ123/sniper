import Std

namespace ConductanceRegular7
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- A finite certificate for the arithmetic constraints on maximal induced
-- edge counts of a connected regular graph. See the accompanying proof for
-- the graph argument and the derivation of the bound n <= 17.
def ceilDiv (a b : Nat) := (a+b-1)/b
def initial (n d k : Nat) : Nat :=
  max (if d>=2 then k-1 else 0) (ceilDiv (d*k*(k-1)) (2*(n-1)))

-- Given a hypothetical optimal k0-subset of e0 edges, propagate every
-- necessary lower bound upwards to floor(n/2).
def lowerBounds (n d k0 e0 : Nat) : List (Nat × Nat) := Id.run do
  let mut out : List (Nat × Nat) := []
  let mut l := 0
  for j in List.range (n/2) do
    let k := j+1
    let fromPrev := if j==0 then 0 else l+ceilDiv (d*j-2*l) (n-j)
    l := max (initial n d k) (max fromPrev (if k==k0 then e0 else 0))
    out := (k,l)::out
  return out

def candidates (n d : Nat) : List (Nat × Nat) :=
  (List.range (n/2)).flatMap fun j =>
    let k := j+1
    ((List.range (k*(k-1)/2+1)).filter fun e =>
      9*e < 2*d*k && (lowerBounds n d k e).all (fun (t,l) => l*k <= e*t)).map (k,·)

def feasibleOrders : List Nat := [2,3,4,5,6,7,8,9,11,13,15,17]
def cases : List (Nat × Nat × Nat × Nat) :=
  feasibleOrders.flatMap fun n =>
    ((List.range n).filter fun d => d>0 && (n*d)%2==0).flatMap fun d =>
      (candidates n d).map fun (k,e) => (n,d,k,e)

def listed : List (Nat × Nat × Nat × Nat) := [
  (2,1,1,0),(3,2,1,0),(4,3,2,1),(5,4,2,1),(6,5,3,3),
  (7,6,3,3),(8,7,4,6),(9,6,4,5),(9,8,4,6),(11,10,5,10),
  (13,12,6,15),(15,14,7,21),(17,16,8,28)]

theorem exactCandidateList : cases = listed := by decide +kernel

def rate (d k e : Nat) : Rat := ((d*k-2*e : Nat) : Rat)/(d*k : Nat)
def spectrum : List Rat := [1,3/4,2/3,5/8,3/5,7/12,4/7,9/16]
theorem candidateRates : cases.all (fun (_,d,k,e) => spectrum.contains (rate d k e)) = true := by decide +kernel

def cliqueRate (n : Nat) : Rat := ((n-n/2 : Nat) : Rat)/(n-1 : Nat)
theorem completeWitnesses : spectrum.all (fun h => feasibleOrders.any (fun n => cliqueRate n == h)) = true := by decide +kernel

-- Every partition of four vertices among the three independent triples
-- of K_{3,3,3}, and every smaller nonempty subset.
def tripartiteCases : List (Nat × Nat) :=
  (List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
    ((List.range 4).filter fun c => 0<a+b+c && a+b+c<=4).map fun c =>
      (a+b+c,a*b+a*c+b*c)
theorem tripartiteRate : tripartiteCases.all (fun (k,e) => (7:Rat)/12 <= rate 6 k e) = true ∧
    tripartiteCases.any (fun (k,e) => (7:Rat)/12 == rate 6 k e) = true := by decide +kernel

#print axioms exactCandidateList
#print axioms candidateRates
#print axioms completeWitnesses
#print axioms tripartiteRate

end ConductanceRegular7
