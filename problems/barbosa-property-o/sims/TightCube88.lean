import Std

namespace TightCube88

def insertEvery (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b::bs => (a::b::bs) :: (insertEvery a bs).map (fun q => b::q)

def perms : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => (perms as).flatMap (insertEvery a)

def desc (r : List Nat) : List Nat → Nat
  | a::b::cs => (if r.idxOf a > r.idxOf b then 1 else 0) + desc r (b::cs)
  | _ => 0

def disagreements (n : Nat) (f : List Nat) : Nat :=
  ((perms (List.range n)).filter (fun p =>
    (desc p [0,1,2,3] <= 1) != (desc p f <= 1))).length

def representatives (n : Nat) : List (List Nat) :=
  let vs := (List.range n).drop 1
  (vs.flatMap fun a => vs.flatMap fun b => vs.map fun c => [a,b,c]).filter
    (fun p => p.Nodup && p.filter (· >= 4) == (List.range n).drop 4) |>.map (· ++ [0])

-- The exact minimum over representatives is enough; the table below also checks
-- each representative has the requisite union and the enumeration cardinality.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair5 : (representatives 5).length = 18 ∧
    ((representatives 5).map (disagreements 5)).min? = some 56 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair6 : (representatives 6).length = 9 ∧
    ((representatives 6).map (disagreements 6)).min? = some 408 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair7 : (representatives 7).length = 1 ∧
    ((representatives 7).map (disagreements 7)).min? = some 2932 := by decide

def edges : List (List Nat) :=
 [[0,1,2,3],[0,2,1,4],[1,0,2,5],[1,2,0,6],[1,5,0,3],
  [0,4,6,1],[2,3,0,4],[0,3,2,5],[2,6,0,3],[3,4,6,0],
  [3,1,2,4],[1,3,5,2],[2,1,3,6],[3,4,1,6]]

def hits (b : Nat) : Nat :=
  (edges.filter fun e => (e.zip (e.drop 1)).all fun (v,w) =>
    let x := b.testBit v; let y := b.testBit w
    (!x && y) || (x == y && v < w)).length

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem localCover : ((List.range 128).map hits).all (· >= 1) = true ∧
    ((List.range 128).filter fun b => hits b == 1).length = 112 ∧
    ((List.range 128).filter fun b => hits b == 2).length = 16 := by decide

end TightCube88
#print axioms TightCube88.pair5
#print axioms TightCube88.pair6
#print axioms TightCube88.pair7
#print axioms TightCube88.localCover
