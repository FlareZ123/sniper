import Std

/-! Finite certificate for the virtual-boundary deficit lemma.
The graph-to-corner-model reduction is mathematical, not formalized here.
Corner types 0 real triangle, 1 virtual triangle, 2 real quadrilateral,
3 virtual quadrilateral, 4 longer face. Charges are conservative lower bounds.
-/
namespace BoundaryDeficit

def words (alphabet : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (words alphabet n).flatMap (fun w => alphabet.map (fun x => x :: w))

def next (d i : Nat) : Nat := (i+1) % d

def adjacent (d i j t : Nat) : Bool :=
  (i == t && j == next d t) || (j == t && i == next d t)

def kindEdge (d : Nat) (k : List Nat) (kind i j : Nat) : Bool :=
  (List.range d).any (fun t => k[t]! == kind && adjacent d i j t)

def close (d : Nat) (k : List Nat) (i j : Nat) : Bool :=
  i == j || kindEdge d k 0 i j || kindEdge d k 2 i j ||
    (List.range d).any (fun t => kindEdge d k 0 i t && kindEdge d k 0 t j)

def isBoundary (b : List Nat) (i : Nat) : Bool := b[i]! == 1

def admissible (d : Nat) (b k : List Nat) : Bool :=
  b.sum <= 3 &&
  !(d == 2 && k.all (fun t => t < 2)) &&
  (List.range d).all (fun i =>
    (k[i]! != 1 || (isBoundary b i && isBoundary b (next d i))) &&
    (k[i]! != 3 || (isBoundary b i || isBoundary b (next d i)))) &&
  (List.range d).all (fun i => (List.range d).any (fun j => !(close d k i j)))

def charge (t : Nat) : Nat := if t < 2 then 0 else if t == 2 then 1 else 2
def deficit (d : Nat) (k : List Nat) : Nat := 6 - d - (k.map charge).sum
def conclusion (d : Nat) (b k : List Nat) : Bool :=
  let q := b.sum
  let delta := deficit d k
  delta <= q && (q == 0 || q == d || delta < q)

def check (d : Nat) : Bool :=
  (words [0,1] d).all (fun b =>
    (words [0,1,2,3,4] d).all (fun k =>
      !admissible d b k || conclusion d b k))

-- All cyclic corner configurations with d=2,3,4,5 are covered.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem check_all : check 2 = true ∧ check 3 = true ∧ check 4 = true ∧ check 5 = true := by
  native_decide

#print axioms check_all

-- Independent finite counts (admissible cases).
def countValid (d : Nat) : Nat :=
  ((words [0,1] d).map (fun b => ((words [0,1,2,3,4] d).filter (admissible d b)).length)).sum
#eval [2,3,4,5].map countValid
end BoundaryDeficit
