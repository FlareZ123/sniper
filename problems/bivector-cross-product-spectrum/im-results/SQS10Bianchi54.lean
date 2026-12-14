import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace SQS10Bianchi54

def blocks : List (List Nat) := [
  [0,1,2,6], [0,1,3,4], [0,1,5,9], [0,1,7,8], [0,2,3,9],
  [0,2,4,7], [0,2,5,8], [0,3,5,7], [0,3,6,8], [0,4,5,6],
  [0,4,8,9], [0,6,7,9], [1,2,3,7], [1,2,4,5], [1,2,8,9],
  [1,3,5,8], [1,3,6,9], [1,4,6,8], [1,4,7,9], [1,5,6,7],
  [2,3,4,8], [2,3,5,6], [2,4,6,9], [2,5,7,9], [2,6,7,8],
  [3,4,5,9], [3,4,6,7], [3,7,8,9], [4,5,7,8], [5,6,8,9]
]

def quads : List (List Nat) :=
  (List.range 10).flatMap fun i =>
  (List.range 10).flatMap fun j =>
  (List.range 10).flatMap fun k =>
  (List.range 10).filterMap fun l =>
    if i < j && j < k && k < l then some [i,j,k,l] else none

def pairs (xs : List Nat) : List (Nat × Nat) :=
  xs.flatMap fun a => xs.filterMap fun b =>
    if a < b then some (a,b) else none

def triples : List (List Nat) :=
  (List.range 10).flatMap fun i =>
  (List.range 10).flatMap fun j =>
  (List.range 10).filterMap fun k =>
    if i < j && j < k then some [i,j,k] else none

def blockMultiplicity (t : List Nat) : Nat :=
  (blocks.filter fun b => t.all b.contains).length

def outsidePairs (q : List Nat) : List (Nat × Nat) :=
  pairs ((List.range 10).filter fun x => !(q.contains x))

def sameSet (xs ys : List Nat) : Bool :=
  xs.all ys.contains && ys.all xs.contains

def isBlock (xs : List Nat) : Bool := blocks.any (sameSet xs)

def countComplement (q p r : List Nat) : Nat :=
  ((outsidePairs q).filter fun ab =>
    let (a,b) := ab
    isBlock (p ++ [a,b]) && isBlock (r ++ [a,b])).length

def terms (q : List Nat) : List Nat :=
  match q with
  | [i,j,k,l] =>
      [ countComplement q [i,j] [k,l],
        countComplement q [i,k] [j,l],
        countComplement q [i,l] [j,k] ]
  | _ => []

def supportedTermCount : Nat := (quads.flatMap terms).filter (fun n => n > 0) |>.length

def allLocallyAdmissible : Bool := quads.all fun q =>
  let ts := terms q
  ts.length == 3 && ts.all (fun n => n ≤ 1) && ts.any (fun n => n > 0)

theorem block_count : blocks.length = 30 := by decide
theorem triple_count : triples.length = 120 := by decide
theorem every_triple_occurs_once : triples.all (fun t => blockMultiplicity t = 1) = true := by native_decide
theorem quadruple_count : quads.length = 210 := by decide
theorem local_partition_certificate : allLocallyAdmissible = true := by native_decide
theorem distinguished_quadruple_terms : terms [0,1,2,3] = [0,1,0] := by native_decide
theorem supported_partition_count : supportedTermCount = 270 := by native_decide
theorem bianchi_count_gap : 270 < 2 * 210 := by decide

end SQS10Bianchi54
