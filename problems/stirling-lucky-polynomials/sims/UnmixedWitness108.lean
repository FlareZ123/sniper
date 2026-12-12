import Std
namespace UnmixedWitness108

def carry (c : List Nat) : List Nat :=
  (c.foldl (fun (q, qs) x => let q' := q+x-1; (q', q'::qs)) (0, [])).2.reverse

def gap (c : List Nat) (j : Nat) : Option Nat :=
  let q := carry (c ++ List.replicate c.length 0)
  ((q.drop j).findIdx? (· == 0)).map (· + j)

def legal (c : List Nat) (j : Nat) : Bool :=
  j < c.length && c[j]! > 0 && c[j]! ≤ 2 &&
    !(c.drop (j+1)).contains 1

def replay (c : List Nat) : List Nat → Option (List Nat × List Nat)
  | [] => if c.all (· == 0) then some ([],[]) else none
  | j::js => do
    if !legal c j then none else do
      let b ← gap c j
      let (ds,bs) ← replay (c.set j (c[j]! - 1)) js
      pure ((b-j)::ds,b::bs)

def P := [9,9,5,5,4,4,3,3,2,2,7,7,6,6,8,8,1,1,0,0]
def Q := [9,9,5,5,4,4,3,3,8,8,1,1,0,0,2,2,7,7,6,6]
def W := [10,9,12,11,11,10,10,9,3,2,4,3,1,0,1,0,2,1,1,0]
def BP := [19,18,17,16,15,14,13,12,5,4,11,10,7,6,9,8,3,2,1,0]
def BQ := [19,18,17,16,15,14,13,12,11,10,5,4,1,0,3,2,9,8,7,6]
def ext (bs : List Nat) := ((W.zip bs).filter (fun x => x.2 ≥ 10)).map Prod.fst

def noSplit (ls bs : List Nat) : Bool :=
  (List.range 10).all fun j =>
    let es := (ls.zip bs).filter (fun x => x.1 == j)
    es.length == 2 && ((es.all fun x => x.2 ≥ 10) || (es.all fun x => x.2 < 10))

theorem witness :
  replay (List.replicate 10 2) P = some (W,BP) ∧
  replay (List.replicate 10 2) Q = some (W,BQ) ∧
  noSplit P BP = true ∧ noSplit Q BQ = true ∧
  ext BP ≠ ext BQ := by decide
#print axioms witness
end UnmixedWitness108
