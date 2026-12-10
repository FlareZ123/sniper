import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Critic42Witness

-- A choice is a list of triples that a source edge makes bad.
abbrev Choice := List Nat
abbrev Domain := List Choice

def disjoint (a b : List Nat) : Bool := a.all (fun x => !b.contains x)

def feasible : List Domain → List Nat → Prop
  | [], _ => True
  | d :: ds, used => ∃ c ∈ d, disjoint c used = true ∧ feasible ds (c ++ used)

def search : List Domain → List Nat → Bool
  | [], _ => true
  | d :: ds, used => d.any (fun c => disjoint c used && search ds (c ++ used))

theorem search_correct (ds : List Domain) (used : List Nat) :
    search ds used = true ↔ feasible ds used := by
  induction ds generalizing used with
  | nil => simp [search, feasible]
  | cons d ds ih => simp [search, feasible, List.any_eq_true, ih]

-- The exact universal model uses 8-bit vertex masks.
def edges : List (BitVec 8) := (List.range 8).flatMap (fun a =>
  ((List.range 8).filter (fun b => a < b)).map (fun b => BitVec.ofNat 8 (2^a+2^b)))
def triples : List (BitVec 8) := (List.range 8).flatMap (fun a =>
  ((List.range 8).filter (fun b => a < b)).flatMap (fun b =>
    ((List.range 8).filter (fun c => b < c)).map (fun c => BitVec.ofNat 8 (2^a+2^b+2^c))))

def edge (i : Nat) : BitVec 8 := edges[i]!
def triple (i : Nat) : BitVec 8 := triples[i]!
def badList (i j : Nat) : Choice := (List.range 56).filter (fun t =>
  (edge i &&& triple t) == edge i && (edge j &&& triple t) == 0)
def domain (h : List Nat) (i : Nat) : Domain :=
  ((h.filter (fun j => (edge i &&& edge j) == 0)).map (badList i))

def idx (a b : Nat) : Nat := ((List.range 28).find? (fun i => edge i == BitVec.ofNat 8 (2^a+2^b))).getD 28

def pPairs : List (Nat × Nat) := [
 (idx 0 1,idx 2 3),(idx 0 2,idx 1 3),(idx 0 3,idx 2 7),(idx 1 2,idx 3 5),
 (idx 1 3,idx 0 2),(idx 2 3,idx 5 7),(idx 2 5,idx 0 7),(idx 3 7,idx 1 4),
 (idx 4 5,idx 2 7),(idx 4 6,idx 5 7),(idx 4 7,idx 5 6),(idx 5 6,idx 2 4),
 (idx 5 7,idx 3 6),(idx 6 7,idx 3 5)]
def sPairs : List (Nat × Nat) := [
 (idx 0 1,idx 2 3),(idx 0 2,idx 3 6),(idx 0 3,idx 1 4),(idx 0 4,idx 1 2),
 (idx 1 2,idx 0 4),(idx 1 3,idx 2 6),(idx 1 4,idx 0 3),(idx 2 3,idx 0 1),
 (idx 2 6,idx 1 3),(idx 3 6,idx 0 2),(idx 5 6,idx 2 3),(idx 5 7,idx 2 6)]

def valid (f : List (Nat × Nat)) : Bool :=
  f.all (fun (i,j) => i < 28 && j < 28 && (edge i &&& edge j) == 0) &&
  (f.map Prod.fst).Nodup &&
  (List.range 56).all (fun t => (f.filter (fun (i,j) => (badList i j).contains t)).length <= 1)

def closed (f : List (Nat × Nat)) : Bool := f.all (fun (_,j) => (f.map Prod.fst).contains j)

theorem p_witness : pPairs.length = 14 ∧ valid pPairs = true := by decide
theorem s_witness : sPairs.length = 12 ∧ valid sPairs = true ∧ closed sPairs = true := by decide

end Critic42Witness
#print axioms Critic42Witness.search_correct
#print axioms Critic42Witness.p_witness
#print axioms Critic42Witness.s_witness
