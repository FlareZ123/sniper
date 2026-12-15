import Std

/-! Kernel-checkable certificates for the finite local part of the proof.
The arbitrary-order graph-theoretic argument is in the companion manuscript. -/
namespace RegularTournament24

def baseIndex (i j : Nat) : Nat :=
  if i == 0 then j - 1 else if i == 1 then j + 1 else 5

def edge (b : Nat) (ts : List Nat) (e45 : Bool) (i j : Nat) : Bool :=
  if i == j then false else
  let x := min i j
  let y := max i j
  let q := if y < 4 then b.testBit (baseIndex x y)
    else if x < 4 then (ts[y-4]?.getD 0).testBit x
    else e45
  if i < j then q else !q

def transitive (n : Nat) (e : Nat → Nat → Bool) (s : List Nat) : Bool :=
  s.length == 3 && s.eraseDups.length == 3 && s.all (· < n) &&
  s.any (fun a => s.all (fun b => a == b || e a b))

def slide (e : Nat → Nat → Bool) (s t : List Nat) : Bool :=
  match s.filter (fun a => !t.contains a), t.filter (fun a => !s.contains a) with
  | [a], [b] => e a b
  | _, _ => false

def steps (e : Nat → Nat → Bool) : List (List Nat) → Bool
  | [] => true
  | [_] => true
  | s::t::rest => slide e s t && steps e (t::rest)

def check (b : Nat) (ts : List Nat) (e45 : Bool) (p : List (List Nat)) : Bool :=
  p.head? == some [0,1,3] && p.getLast? == some [0,1,2] && p.length ≤ 7 &&
  p.all (transitive (4+ts.length) (edge b ts e45)) && steps (edge b ts e45) p

structure Row where
  base : Nat
  types : List Nat
  path : List (List Nat)
  deriving Repr

def validBase (b : Nat) : Bool :=
  let e := edge b [] false
  e 0 1 && e 2 3 && transitive 4 e [0,1,2] && transitive 4 e [0,1,3]

theorem valid_bases : (List.range 64).filter validBase = [33,35,37,39,43,47,53,55,63] := by decide
def rows : List Row := [
  ⟨35, [], [[0, 1, 3], [1, 2, 3], [0, 1, 2]]⟩,
  ⟨47, [], [[0, 1, 3], [0, 2, 3], [0, 1, 2]]⟩,
  ⟨33, [8], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨33, [9], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨33, [10], [[0, 1, 3], [0, 3, 4], [0, 2, 3], [0, 1, 2]]⟩,
  ⟨33, [11], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨63, [8], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨63, [9], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨63, [10], [[0, 1, 3], [1, 2, 3], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨63, [11], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨37, [2], [[0, 1, 3], [0, 3, 4], [0, 2, 3], [0, 1, 2]]⟩,
  ⟨37, [3], [[0, 1, 3], [0, 3, 4], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨37, [11], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨39, [2], [[0, 1, 3], [0, 3, 4], [0, 2, 3], [0, 1, 2]]⟩,
  ⟨39, [6], [[0, 1, 3], [1, 2, 3], [2, 3, 4], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨39, [14], [[0, 1, 3], [1, 2, 3], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨53, [8], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨53, [9], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨53, [11], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨55, [8], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨55, [12], [[0, 1, 3], [1, 2, 3], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨55, [14], [[0, 1, 3], [1, 2, 3], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨43, [1], [[0, 1, 3], [1, 3, 4], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨43, [2], [[0, 1, 3], [0, 3, 4], [2, 3, 4], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨43, [5], [[0, 1, 3], [1, 3, 4], [2, 3, 4], [0, 2, 4], [0, 1, 2]]⟩,
  ⟨43, [6], [[0, 1, 3], [0, 3, 4], [2, 3, 4], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨43, [8], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨43, [9], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨43, [11], [[0, 1, 3], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨43, [13], [[0, 1, 3], [0, 1, 4], [0, 2, 4], [0, 1, 2]]⟩,
  ⟨43, [14], [[0, 1, 3], [0, 3, 4], [2, 3, 4], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨43, [0, 10], [[0, 1, 3], [0, 3, 5], [0, 3, 4], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨43, [0, 12], [[0, 1, 3], [0, 1, 5], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨43, [0, 15], [[0, 1, 3], [0, 1, 5], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨43, [10, 15], [[0, 1, 3], [0, 1, 5], [1, 2, 5], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨43, [3, 15], [[0, 1, 3], [0, 1, 5], [0, 1, 4], [0, 1, 2]]⟩,
  ⟨43, [10, 3], [[0, 1, 3], [0, 3, 4], [3, 4, 5], [1, 4, 5], [0, 1, 5], [0, 1, 2]]⟩,
  ⟨43, [10, 7], [[0, 1, 3], [0, 3, 4], [3, 4, 5], [1, 4, 5], [1, 2, 5], [1, 2, 4], [0, 1, 2]]⟩,
  ⟨43, [4, 10], [[0, 1, 3], [0, 3, 5], [0, 3, 4], [2, 3, 4], [2, 4, 5], [1, 2, 5], [0, 1, 2]]⟩,
  ⟨43, [12, 10], [[0, 1, 3], [0, 3, 5], [0, 4, 5], [2, 4, 5], [1, 2, 5], [0, 1, 2]]⟩
]
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_local_paths : rows.all (fun r => check r.base r.types false r.path) = true := by decide

-- Finite sets of external patterns that can contribute positively to the
-- required regularity degree differences after deleting certified rows.
def excluded (b t : Nat) : Bool := rows.any (fun r => r.base == b && r.types == [t])
def possiblePositive (b i j : Nat) : List Nat :=
  (List.range 16).filter (fun t => !excluded b t && t.testBit j && !t.testBit i)
def degree (b i : Nat) : Nat := ((List.range 4).filter (edge b [] false i)).length

theorem degree_cases :
  degree 33 2 = degree 33 3 + 1 ∧ possiblePositive 33 2 3 = [] ∧
  degree 63 2 = degree 63 3 + 1 ∧ possiblePositive 63 2 3 = [] ∧
  degree 37 2 = degree 37 1 + 3 ∧ possiblePositive 37 2 1 = [10] ∧
  degree 39 0 = degree 39 1 + 3 ∧ possiblePositive 39 0 1 = [10] ∧
  degree 53 2 = degree 53 3 + 3 ∧ possiblePositive 53 2 3 = [10] ∧
  degree 55 0 = degree 55 3 + 3 ∧ possiblePositive 55 0 3 = [10] := by decide

theorem case43_types : (List.range 16).filter (fun t => !excluded 43 t) = [0,3,4,7,10,12,15] := by decide

theorem cross_blocks : ([37,39,53,55] : List Nat).all
    (fun b => ([0,2] : List Nat).all (fun i => ([1,3] : List Nat).all (edge b [] false i))) = true := by decide

-- The degree equations for base 43, and the two forced-degree contradictions.
theorem count43 (x0 x3 x4 x7 x10 x12 x15 : Int)
    (h10 : x10 = 1) (h47 : x4 + x7 - x10 = 1)
    (h3712 : x3 + x7 - x12 = 1)
    (hbalance : -2*x0 - x4 + x7 + 2*x15 = 0) :
    x4 + x7 = 2 ∧ x3 = 1+x12-x7 ∧ x0 = x7+x15-1 := by omega

theorem zero_type_impossible (x0 x3 x4 x7 x12 x15 : Int)
    (h7 : 0 ≤ x7) (h15 : 0 ≤ x15)
    (h47 : x4+x7=2) (h3 : x3=1+x12-x7)
    (bound : 9+x0+2*x12+2*x15 ≤ 3+(x0+x3+x4+x7+1+x12+x15)) : False := by omega

theorem fifteen_type_impossible (x3 x4 x7 x12 x15 : Int)
    (h15 : 0 < x15) (h7 : 0 ≤ x7) (h0 : x7+x15=1)
    (h47 : x4+x7=2) (h3 : x3=1+x12-x7)
    (bound : 3+(x3+x4+x7+1+x12+x15) ≤ x15-1+2*(x4+x7+x12)) : False := by omega

theorem cut_no_C (l y : Int) (hl : 2 ≤ l) (hy : 2*l-3 ≤ y) (hc : y ≤ l-2) : False := by omega

theorem cut_size (l x y : Int) (hl : 2 ≤ l) (hx : x ≤ l)
    (hxy : x+y=2*l) (hd : 2*(l+1)=x-1+2*y) : l ≤ 3 ∧ x=2*l-3 := by omega

theorem cut_exact (l x y : Int) (hl : 3 ≤ l) (hx : x ≤ l)
    (hxy : x+y=2*l) (hd : 2*(l+1)=x-1+2*y) : l=3 ∧ x=3 ∧ y=3 := by omega

theorem shortest_path_bound (k da db : Int) (h : k-2 ≤ db-da) (h' : db-da ≤ 3) : k ≤ 5 := by omega

#print axioms valid_bases
#print axioms all_local_paths
#print axioms degree_cases
#print axioms case43_types
#print axioms cross_blocks
#print axioms count43
#print axioms zero_type_impossible
#print axioms fifteen_type_impossible
#print axioms cut_no_C
#print axioms cut_size
#print axioms cut_exact
#print axioms shortest_path_bound
end RegularTournament24
