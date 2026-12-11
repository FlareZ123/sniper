import Std

namespace TorsionWitness103
abbrev Facet := Nat × Nat × Nat
abbrev Edge := Nat × Nat
abbrev Mat := List (List Int)

def es : List Edge := (List.range 9).flatMap fun i =>
  (List.range 9).filterMap fun j => if 0<i ∧ i<j then some (i+1,j+1) else none

def allEdges : List Edge := (List.range 9).flatMap fun i =>
  (List.range 9).filterMap fun j => if i<j then some (i+1,j+1) else none

def decode (t : Nat) : Facet := (t/100,(t/10)%10,t%10)

def coef (e : Edge) (f : Facet) : Int :=
  if e=(f.1,f.2.1) ∨ e=(f.2.1,f.2.2) then 1
  else if e=(f.1,f.2.2) then -1 else 0

def mat (fs : List Nat) : Mat := es.map fun e => fs.map fun t => coef e (decode t)

def valid (fs : List Nat) : Bool :=
  fs.length == 28 && fs.Nodup && fs.all (fun t => let (a,b,c) := decode t; decide (1≤a ∧ a<b ∧ b<c ∧ c≤9)) &&
  allEdges.all (fun e => fs.any (fun t => coef e (decode t) != 0))

def entry (A : Mat) (i j : Nat) : Int := (A[i]?.getD [])[j]?.getD 0

def pivot (A : Mat) : Option (Nat × Nat) :=
  ((List.range A.length).flatMap fun i => (List.range A.length).map fun j => (i,j)).find? fun (i,j) =>
    (entry A i j).natAbs == 1

def eliminate (A : Mat) (i j : Nat) : Mat :=
  let pr := A[i]?.getD []
  let u := pr[j]?.getD 0
  (A.eraseIdx i).map fun row =>
    let c := (row[j]?.getD 0)*u
    ((row.zipWith (fun x y => x-c*y) pr).eraseIdx j)

def reduce : Nat → Mat → Mat
  | 0,A => A
  | n+1,A => match pivot A with
    | none => A
    | some (i,j) => reduce n (eliminate A i j)

def addRow (A : Mat) (target source : Nat) (k : Int) : Mat :=
  (List.range A.length).map fun r =>
    (List.range A.length).map fun c =>
      if r=target then entry A r c+k*entry A source c else entry A r c

def f5 := [123,135,137,146,149,156,178,179,235,237,247,249,256,259,278,345,346,348,358,367,369,389,457,568,569,579,678,789]
def f6 := [124,126,127,134,138,148,156,158,159,179,238,239,249,257,259,268,356,358,369,379,458,467,468,479,567,578,689,789]
def f7 := [124,127,136,137,145,158,168,169,235,236,245,248,249,267,269,278,347,348,357,359,389,456,467,468,479,569,578,789]
def f8 := [123,129,134,145,147,156,167,168,189,235,247,249,257,268,269,278,346,349,356,358,378,379,458,459,468,579,679,789]
def f9 := [123,129,134,147,157,159,167,168,189,235,247,249,257,268,269,278,346,349,356,358,378,379,458,459,468,569,679,789]
def f10 := [123,127,136,139,145,147,158,159,167,168,234,239,248,256,257,269,278,347,356,358,378,389,456,468,479,489,579,679]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem valid_all : [f5,f6,f7,f8,f9,f10].all valid = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness5 : reduce 27 (mat f5) = [[5]] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness6 : reduce 27 (mat f6) = [[6]] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness7a : reduce 26 (mat f7) = [[4,3],[-3,-4]] := by decide

theorem witness7b : reduce 1 (addRow [[4,3],[-3,-4]] 1 0 1) = [[7]] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness8 : reduce 27 (mat f8) = [[-8]] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness9 : reduce 27 (mat f9) = [[9]] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness10a : reduce 26 (mat f10) = [[-2,4],[0,5]] := by decide

theorem witness10b : reduce 1 (addRow [[-2,4],[0,5]] 1 0 (-1)) = [[-10]] := by decide

-- A connected pure reduced 2-core with rationally independent boundaries,
-- no rational H1, and no free edge has at least six vertices.
theorem core_vertex_bound (v e t : Nat) (hv : 1≤v) (he : 2*e≤v*(v-1))
    (ht : t+v=e+1) (hd : 2*e≤3*t) (hn : 1≤t) : 6≤v := by
  by_cases h : 6≤v
  · exact h
  · have hh : v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 := by omega
    rcases hh with h|h|h|h|h <;> subst v <;> simp at he <;> omega

-- For every possible core at most eight vertices, some vertex meets at
-- most seven faces: otherwise 8*v <= 3*t, contrary to rank and edge bound.
theorem core_link_bound (v e t : Nat) (hv : 6≤v ∧ v≤8) (he : 2*e≤v*(v-1))
    (ht : t+v=e+1) : 3*t<8*v := by
  have h : v=6 ∨ v=7 ∨ v=8 := by omega
  rcases h with h|h|h <;> subst v <;> simp at he <;> omega

#print axioms valid_all
#print axioms witness5
#print axioms witness6
#print axioms witness7a
#print axioms witness7b
#print axioms witness8
#print axioms witness9
#print axioms witness10a
#print axioms witness10b
#print axioms core_vertex_bound
#print axioms core_link_bound
end TorsionWitness103
