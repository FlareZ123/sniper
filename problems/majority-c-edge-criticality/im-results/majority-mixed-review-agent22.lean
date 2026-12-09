import Std

namespace MajorityMixed

abbrev Edge := Nat × Nat

def coreEdges : List Edge := [(0,1),(1,2),(0,2),
  (3,4),(4,5),(5,6),(6,7),(7,8),(8,9),(3,9),
  (0,3),(0,4),(1,5),(1,6),(2,7),(2,8)]

def pendantEdges : List Edge := [(3,10),(3,11),(4,12),(4,13),
  (5,14),(5,15),(6,16),(6,17),(7,18),(7,19),(8,20),(8,21),(9,22)]

def edges : List Edge := coreEdges ++ pendantEdges

def adj (es : List Edge) (u v : Nat) : Bool :=
  es.any (fun e => e == (u,v) || e == (v,u))

def deg (es : List Edge) (v : Nat) : Nat :=
  ((List.range 23).filter (adj es v)).length

def after (e : Option Edge) : List Edge := edges.filter (fun f => some f != e)

def coreAdj (es : List Edge) (v : Nat) : Nat :=
  ((List.range 10).filter (adj es v)).foldl (fun m u => m ||| (1 <<< u)) 0

def leafCount (es : List Edge) (v : Nat) : Nat :=
  ((List.range 13).filter (fun j => adj es v (j+10))).length

def threshold (es : List Edge) (v : Nat) : Nat :=
  (deg es v + 1) / 2 - leafCount es v

def pop (m : Nat) : Nat := ((List.range 10).filter m.testBit).length

def feasible (a t : Array Nat) (m : Nat) : Bool :=
  (List.range 10).all (fun v => !m.testBit v || pop (a[v]! &&& m) >= t[v]!)

-- Computes the max number of feasible nonempty classes of the ten-vertex
-- reduced core. All proper submasks are numerically smaller than the mask.
def coreNumber (es : List Edge) : Nat := Id.run do
  let a := (List.range 10).toArray.map (coreAdj es)
  let t := (List.range 10).toArray.map (threshold es)
  let good := (List.range 1024).toArray.map (feasible a t)
  let mut dp := Array.replicate 1024 0
  -- dp[s] = zero if no partition exists, else its max class count.
  for s in [1:1024] do
    let mut c := s
    let mut best := 0
    while c != 0 do
      let rem := s ^^^ c
      if good[c]! && (rem == 0 || dp[rem]! > 0) then
        best := max best (dp[rem]! + 1)
      c := (c-1) &&& s
    dp := dp.set! s best
  return dp[1023]!

def isolatedLeaves (es : List Edge) : Nat :=
  ((List.range 13).filter (fun j => deg es (j+10) == 0)).length

def reducedNumber (e : Option Edge) : Nat :=
  let es := after e
  coreNumber es + isolatedLeaves es

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exactReducedValues :
  reducedNumber none = 4 ∧
  (edges.take 3).map (fun e => reducedNumber (some e)) = [3,3,3] ∧
  (edges.drop 3).map (fun e => reducedNumber (some e)) = List.replicate 26 5 := by
  native_decide

-- Original simple graph arithmetic, separately kernel checked.
theorem arithmetic : edges.length = 29 ∧
  (List.range 23).map (deg edges) = [4,4,4,5,5,5,5,5,5,3,1,1,1,1,1,1,1,1,1,1,1,1,1] := by
  decide

#print axioms exactReducedValues
#print axioms arithmetic

end MajorityMixed
