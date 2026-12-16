import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace InvariantBinaryGap81

-- A matrix row represents a linear functional on the entries of B over F_2.
def bit (i : Nat) : Nat := 1 <<< i

def tensor (d a b : Nat) : Nat :=
  (List.range d).foldl (fun row i =>
    if a.testBit i then row ^^^ (b <<< (i*d)) else row) 0

def generators (f h r : Nat) : List (Nat × Nat) :=
  (List.range f).map (fun i => (bit i, bit i)) ++
  (List.range h).map (fun j =>
    let u := if j < r then bit (f+j) else 0
    (u, u ^^^ bit j))

def constraints (f h r : Nat) : List Nat :=
  let d := f+r
  let gs := generators f h r
  (gs.zipIdx).flatMap (fun ((a,b),i) =>
    (gs.take i).flatMap (fun (c,e) =>
      [tensor d a e ^^^ tensor d c b, tensor d b c ^^^ tensor d e a]))

-- Elimination only uses XOR, and every reduction removes the current top bit.
def reduceRow (pivots : List (Nat × Nat)) : Nat → Nat → Nat
  | 0, v => v
  | fuel+1, v =>
    if v == 0 then 0 else
      match pivots.find? (fun p => p.1 == v.log2) with
      | none => v
      | some p => reduceRow pivots fuel (v ^^^ p.2)

def addRow (fuel : Nat) (pivots : List (Nat × Nat)) (row : Nat) : List (Nat × Nat) :=
  let v := reduceRow pivots fuel row
  if v == 0 then pivots else (v.log2, v) :: pivots

def rank (f h r : Nat) : Nat :=
  ((constraints f h r).foldl (addRow ((f+r)^2+1)) []).length

def choose2 (n : Nat) : Nat := n*(n-1)/2

def codim (f h r : Nat) : Nat :=
  choose2 f + f*h - choose2 (h-r) + r*(h-r) + choose2 r

def types : List (Nat × Nat × Nat) :=
  (List.range 6).flatMap (fun h =>
    (List.range (h+1)).map (fun r => (10-h,h,r)))

-- Exact Gaussian coefficients via counting ordered independent tuples.
def gaussian (n k : Nat) : Nat :=
  ((List.range k).foldl (fun a i => a*(2^(n-i)-1)) 1) /
  ((List.range k).foldl (fun a i => a*(2^(k-i)-1)) 1)

def mapsRank (n h r : Nat) : Nat :=
  gaussian n r * (List.range r).foldl (fun a i => a*(2^h-2^i)) 1

def multiplicity (f h r : Nat) : Nat :=
  gaussian 31 f * gaussian f h * mapsRank (31-f) h r

def scaledTerm (f h r : Nat) : Nat :=
  multiplicity f h r * 2^(270-6*codim f h r)

def scaledUnion : Nat :=
  types.foldl (fun a (f,h,r) => a+scaledTerm f h r) 0

theorem exact_type_count : types.length = 21 := by decide

theorem rank_table_matches :
    types.all (fun (f,h,r) => rank f h r == codim f h r) = true := by decide

theorem denominator_safe :
    types.all (fun (f,h,r) => 6*codim f h r <= 270) = true := by decide

theorem gaussian_divisibility :
    types.all (fun (f,h,r) =>
      let ok := fun n k =>
        ((List.range k).foldl (fun a i => a*(2^(n-i)-1)) 1) %
        ((List.range k).foldl (fun a i => a*(2^(k-i)-1)) 1) == 0
      ok 31 f && ok f h && ok (31-f) r) = true := by decide

theorem union_below_one_percent : 100 * scaledUnion < 2^270 := by decide

theorem witness_parameters :
    2*(31+6)+1 = 75 ∧ 31+2*6 = 43 ∧ 9+2*6 = 21 ∧ 2*21 < 43 := by decide

#print axioms exact_type_count
#print axioms rank_table_matches
#print axioms denominator_safe
#print axioms gaussian_divisibility
#print axioms union_below_one_percent
#print axioms witness_parameters

end InvariantBinaryGap81
