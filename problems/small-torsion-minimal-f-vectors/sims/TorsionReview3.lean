import Std

namespace TorsionReview3
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Edge := Nat × Nat
abbrev Tri := Nat × Nat × Nat

def triples3 : List Tri := [(1,2,5),(1,2,7),(1,3,5),(1,3,6),(1,4,6),(1,4,8),(1,7,8),(2,4,7),(2,4,8),(2,5,8),(3,4,5),(3,4,8),(3,6,8),(4,5,6),(4,5,7),(5,6,8),(5,7,8)]
def triples4 : List Tri := [(1,2,3),(1,2,5),(1,3,7),(1,4,5),(1,4,8),(1,7,8),(2,3,8),(2,5,6),(2,6,7),(2,7,8),(3,4,5),(3,4,8),(3,5,6),(3,6,7),(4,5,7),(4,6,7),(4,6,8),(5,6,8),(5,7,8)]
def allEdges (ts : List Tri) : List Edge := (ts.flatMap fun (a,b,c) => [(a,b),(b,c),(a,c)]).eraseDups

def tree3 : List Edge := (List.range' 2 7).map (fun i => (1,i))
def tree4 : List Edge := [(1,2),(1,3),(1,4),(1,5),(1,7),(1,8),(2,6)]
def valid (ts : List Tri) (tr : List Edge) : Bool :=
  decide ts.Nodup && ts.all (fun (a,b,c) => decide (1 ≤ a ∧ a < b ∧ b < c ∧ c ≤ 8)) &&
  tr.all (fun (a,b) => (allEdges ts).contains (a,b) && decide (a < b)) &&
  tr.length == 7 && (List.range' 2 7).all (fun i => (tr.filter (fun e => e.2 == i)).length == 1)

def coeff (a b : Nat) (t : Tri) : Int :=
  let (i,j,k) := t
  if (a,b) == (i,j) || (a,b) == (j,k) then 1 else if (a,b) == (i,k) then -1 else 0

def matrix (ts : List Tri) (tr : List Edge) : List (List Int) :=
  ((allEdges ts).filter (fun e => !(tr.contains e))).map (fun (a,b) => ts.map (coeff a b))

def entry (m : List (List Int)) (i j : Nat) : Int := (m[i]?.getD [])[j]?.getD 0

def pivot (m : List (List Int)) : Option (Nat × Nat) :=
  ((List.range m.length).flatMap (fun j => (List.range m.length).map (fun i => (i,j)))).find? (fun (i,j) => (entry m i j).natAbs == 1)

def elim (m : List (List Int)) (i j : Nat) : List (List Int) :=
  ((List.range m.length).filter (· != i)).map (fun r =>
    ((List.range m.length).filter (· != j)).map (fun c => entry m r c - entry m r j * entry m i j * entry m i c))

def reduce (fuel : Nat) (m : List (List Int)) : Nat × List (List Int) :=
  match fuel with
  | 0 => (0,m)
  | n+1 => match pivot m with
    | none => (0,m)
    | some (i,j) => let (k,r) := reduce n (elim m i j); (k+1,r)

theorem witness3 : valid triples3 tree3 = true ∧ (allEdges triples3).length = 24 ∧ triples3.length = 17 ∧
  (reduce 17 (matrix triples3 tree3) = (16,[[3]]) ∨ reduce 17 (matrix triples3 tree3) = (16,[[-3]])) := by decide

theorem witness4 : valid triples4 tree4 = true ∧ (allEdges triples4).length = 26 ∧ triples4.length = 19 ∧
  (reduce 19 (matrix triples4 tree4) = (18,[[4]]) ∨ reduce 19 (matrix triples4 tree4) = (18,[[-4]])) := by decide

theorem f_bounds (v e t D : Nat) (hr : t+v ≤ e+1) (hd : 3*t = 2*e+D) (hD : 6 ≤ D) : 3*v+3 ≤ e ∧ 2*v+4 ≤ t := by omega

theorem nine_low_edges (v e t D : Nat) (hv : 9 ≤ v) (he : e ≤ 31) (hr : t+v ≤ e+1) (hd : 3*t = 2*e+D) (hD : 6 ≤ D) :
  (v=9 ∧ e=30 ∧ t=22 ∧ D=6) ∨ (v=9 ∧ e=31 ∧ t=23 ∧ D=7) := by omega

theorem stronger_triangle (e t D : Nat) (he : 32 ≤ e) (hD : 6 ≤ D) (hd : 3*t=2*e+D) : 24 ≤ t := by omega

#print axioms witness3
#print axioms witness4
#print axioms f_bounds
#print axioms nine_low_edges
#print axioms stronger_triangle
end TorsionReview3
