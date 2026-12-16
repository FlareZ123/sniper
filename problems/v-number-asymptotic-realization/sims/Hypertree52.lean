import Std

namespace Hypertree52
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def facets : List (List Nat) := [
 [1,2,3,4,5],[1,2,3,4,7],[1,2,3,4,8],[1,2,3,4,9],[1,2,3,5,6],
 [1,2,3,5,7],[1,2,3,5,8],[1,2,3,6,7],[1,2,3,6,8],[1,2,3,7,8],
 [1,2,3,7,9],[1,2,4,5,6],[1,2,4,5,8],[1,2,4,6,8],[1,2,4,7,9],
 [1,2,4,8,9],[1,2,5,6,7],[1,2,5,6,9],[1,2,5,7,9],[1,2,5,8,9],
 [1,2,6,7,8],[1,2,6,7,9],[1,3,4,5,7],[1,3,4,6,8],[1,3,4,6,9],
 [1,3,4,7,8],[1,3,5,6,8],[1,3,5,7,8],[1,3,5,7,9],[1,3,5,8,9],
 [1,3,6,7,8],[1,3,6,8,9],[1,4,5,6,7],[1,4,5,6,9],[1,4,5,7,8],
 [1,4,5,8,9],[1,4,6,7,8],[1,4,6,7,9],[1,4,6,8,9],[1,5,6,8,9],
 [1,5,7,8,9],[1,6,7,8,9],[2,3,4,5,9],[2,3,4,6,7],[2,3,4,6,9],
 [2,3,4,8,9],[2,3,5,6,7],[2,3,5,8,9],[2,3,6,8,9],[2,3,7,8,9],
 [2,4,5,6,7],[2,4,5,6,8],[2,4,5,6,9],[2,4,5,7,8],[2,4,7,8,9],
 [2,5,6,7,8],[2,5,7,8,9],[2,6,7,8,9],[3,4,5,6,7],[3,4,5,6,8],
 [3,4,5,7,9],[3,4,5,8,9],[3,4,7,8,9],[3,5,6,7,9],[3,5,6,8,9],
 [3,5,7,8,9],[3,6,7,8,9],[4,5,6,7,9],[4,6,7,8,9],[5,6,7,8,9]]

def choose : Nat → List Nat → List (List Nat)
 | 0, _ => [[]]
 | _+1, [] => []
 | k+1, x::xs => (choose k xs).map (x :: ·) ++ choose (k+1) xs

def vertices : List Nat := (List.range 9).map (·+1)
def ridges := choose 4 vertices
def rows := choose 4 (vertices.drop 1)
def containsAll (r f : List Nat) : Bool := r.all (fun x => f.contains x)
def degree (r : List Nat) := (facets.filter (containsAll r)).length

theorem facet_count : facets.length = 70 := by decide
theorem ridges_covered : ridges.length = 126 ∧ ridges.all (fun r => degree r ≥ 2) = true := by decide
theorem distinct_facets : facets.Nodup := by decide
theorem valid_facets : facets.all (fun f => (choose 5 vertices).contains f) = true := by decide
theorem deletion_counts : vertices.map (fun x => (facets.filter (fun f => !f.contains x)).length) = [28,32,32,34,31,32,31,29,31] := by decide

def entry (r f : List Nat) : Int :=
  ((List.range f.length).map (fun i => if f.eraseIdx i == r then if i % 2 == 0 then (1 : Int) else -1 else 0)).foldl (· + ·) 0

-- Unit columns for facets containing vertex 1 may be removed together with
-- their rows. The remaining minor has 28 rows and columns.
def nonapex := facets.filter (fun f => !f.contains 1)
def minorRows := rows.filter (fun r => !facets.contains (1::r))
def mat : List (List Int) := minorRows.map (fun r => nonapex.map (entry r))

def elim : List (List Int) → List Nat → Option Int
 | [], [] => some 1
 | [], _::_ => none
 | _::_, [] => none
 | m@(_::_), p::ps =>
   match m[p]? with
   | none => none
   | some [] => none
   | some (v::row) =>
     if v != 1 && v != -1 then none else
     let rest := (m.take p) ++ (m.drop (p+1))
     let next := rest.map fun r =>
       match r with
       | [] => []
       | q::xs => List.zipWith (fun a b => a - q*v*b) xs row
     (elim next ps).map fun d => if p % 2 == 0 then v*d else -v*d

def pivots : List Nat := [1,0,0,0,15,1,1,6,0,2,0,0,0,0,5,2,0,0,0,3,0,0,0,0,3,0,0,0]

theorem minor_size : minorRows.length = 28 ∧ nonapex.length = 28 := by decide

theorem elimination_check : elim mat pivots = some (-1) := by decide

theorem improved_ratio (s : Nat) (hs : 7 ≤ s) : 25 * (22*s+1) < 19 * (29*s+1) := by omega

theorem improved_limit : 25 * 22 < 29 * 19 := by decide

#print axioms elimination_check
#print axioms ridges_covered
#print axioms improved_ratio
end Hypertree52
