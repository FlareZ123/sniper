import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ComposedLabels36

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def vertices : List Nat := List.range 8 |>.map (·+1)
def facets : List (List Nat) := [
  [1,2,3,7],[1,2,3,8],[1,2,4,5],[1,2,4,7],[1,2,4,8],
  [1,2,5,6],[1,2,6,7],[1,2,6,8],[1,3,4,6],[1,3,4,7],
  [1,3,4,8],[1,3,5,7],[1,3,5,8],[1,3,6,8],[1,3,7,8],
  [1,4,5,7],[1,4,6,7],[1,5,6,8],[1,5,7,8],[2,3,4,5],
  [2,3,4,6],[2,3,5,8],[2,3,6,7],[2,3,6,8],[2,4,5,7],
  [2,4,5,8],[2,4,6,7],[2,5,6,7],[2,5,7,8],[2,6,7,8],
  [3,4,5,6],[3,4,7,8],[3,5,6,7],[4,5,6,8],[4,6,7,8]]

def contained (a b : List Nat) : Bool := a.all (fun x => b.contains x)
def ridges : List (List Nat) := choose 3 vertices
def missing : List (List Nat) := (choose 4 vertices).filter (fun t => !(facets.contains t))
def ridgeDegree (r : List Nat) : Nat := (facets.filter (contained r)).length

theorem facet_data : facets.length = 35 ∧ facets.Nodup ∧
    facets.all (fun f => (choose 4 vertices).contains f) = true := by decide

theorem no_free_ridge : ridges.all (fun r => decide (2 ≤ ridgeDegree r)) = true := by decide

theorem missing_data : missing.length = 35 ∧
    (choose 2 vertices).all (fun p => missing.any (contained p)) = true := by decide

theorem deletion_one : (facets.filter (fun f => !(f.contains 1))).length = 16 := by decide

theorem principal_replacements : facets.contains [3,4,5,6] = true := by decide

def boundary (r f : List Nat) : Int :=
  ((List.range f.length).map (fun i =>
    if f.eraseIdx i == r then (if i % 2 == 0 then 1 else -1) else 0)).foldl (·+·) 0

def matrix : List (List Int) := (choose 3 (vertices.drop 1)).map (fun r => facets.map (boundary r))

def pivots : List (Nat × Nat × Int) := [
  (3,0,1),(7,3,1),(7,3,1),(14,6,1),(14,6,1),(15,6,1),(15,6,1),
  (16,6,1),(16,6,1),(17,6,1),(20,21,1),(21,7,1),(21,7,1),(3,0,1),
  (5,1,1),(8,2,1),(2,8,-1),(9,2,1),(13,2,1),(0,3,-1),(0,3,-1),(0,0,1),
  (1,3,-1),(0,4,-1),(2,5,-1),(4,2,1),(5,2,1),(5,7,1),(5,2,1),(3,4,-1),
  (1,0,1),(1,0,1),(1,1,1),(0,0,-1),(0,0,1)]

def entry (m : List (List Int)) (i j : Nat) : Int := ((m[i]?).getD [])[j]?.getD 0

def step (m : List (List Int)) (i j : Nat) (a : Int) : List (List Int) :=
  ((List.range m.length).filter (· != i)).map (fun k =>
    ((List.range m.length).filter (· != j)).map (fun l =>
      entry m k l - entry m k j * entry m i l * a))

def check : List (List Int) → List (Nat × Nat × Int) → Bool
  | m, [] => m.isEmpty
  | m, (i,j,a)::ps =>
    decide (i < m.length ∧ j < m.length) && (a == 1 || a == -1) &&
      (entry m i j == a) && check (step m i j a) ps

theorem unit_elimination : check matrix pivots = true := by decide

-- Exact constants of the ideal-composition and complement-square arithmetic.
theorem block_constants :
    min 24 (2*12-1) = 23 ∧ 2+18 = 20 ∧ 3+23 = 26 := by decide

theorem trimmed_constants : min 22 (2*12-1) = 22 ∧ 3+22 = 25 := by decide

#print axioms facet_data
#print axioms no_free_ridge
#print axioms missing_data
#print axioms deletion_one
#print axioms principal_replacements
#print axioms unit_elimination
#print axioms block_constants
#print axioms trimmed_constants
end ComposedLabels36
