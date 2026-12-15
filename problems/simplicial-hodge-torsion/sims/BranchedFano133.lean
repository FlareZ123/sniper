import Std

/-! Finite exact certificate: 7 x 7 Fano action and reversible Smith matrices.
The simplicial template, graph cycle-lattice argument and all-prime extension
are mathematical proofs in the companion manuscript. -/
namespace BranchedFano133

abbrev Mat := List (List Int)
def entry (A : Mat) (i j : Nat) : Int := (A[i]?.getD [])[j]?.getD 0
def build (f : Nat → Nat → Int) : Mat := (List.range 7).map (fun i => (List.range 7).map (f i))
def mul (A B : Mat) : Mat := build (fun i j => ((List.range 7).map (fun k => entry A i k * entry B k j)).sum)
def ident : Mat := build (fun i j => if i = j then 1 else 0)
def diag (v : List Int) : Mat := build (fun i j => if i = j then v[i]?.getD 0 else 0)
def perm (v : List Nat) : Mat := build (fun i j => if i = v[j]?.getD 7 then 1 else 0)
def add (A B : Mat) : Mat := build (fun i j => entry A i j + entry B i j)
def sub (A B : Mat) : Mat := build (fun i j => entry A i j - entry B i j)
def rel (p : List (List Nat)) : Mat :=
  sub (sub (add (add ident (perm (p[1]?.getD []))) (perm (p[2]?.getD [])))
    (perm (p[3]?.getD []))) (perm (p[4]?.getD []))

def C : Mat := [[0, 1, 0, 1, 0, 1, 0],
  [1, 0, 0, 1, 1, 0, 0],
  [0, 0, 1, 1, 0, 0, 1],
  [1, 1, 1, 0, 0, 0, 0],
  [0, 1, 0, 0, 1, 0, 1],
  [1, 0, 0, 0, 0, 1, 1],
  [0, 0, 1, 0, 1, 1, 0]]
def P : List (List Nat) := [[0, 1, 2, 3, 4, 5, 6],
  [6, 0, 5, 4, 1, 3, 2],
  [1, 6, 4, 2, 0, 3, 5],
  [0, 2, 1, 4, 3, 5, 6],
  [2, 6, 3, 5, 4, 0, 1]]
def L : List (List Nat) := [[0, 1, 2, 3, 4, 5, 6],
  [1, 4, 6, 5, 3, 2, 0],
  [2, 3, 6, 4, 5, 0, 1],
  [6, 1, 4, 3, 2, 5, 0],
  [5, 6, 0, 2, 4, 3, 1]]
def J : Mat := build (fun _ _ => 1)
def order : List Nat := [0,1,4,3,2]
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem gram : mul C C = add (add ident ident) J := by decide
theorem row_sums : C.map List.sum = List.replicate 7 3 := by decide
theorem actions : (List.range 5).all (fun k => mul C (perm (P[k]?.getD [])) == mul (perm (L[k]?.getD [])) C) = true := by decide
def noAdjacent (p : List (List Nat)) : Bool := (List.range 5).all (fun i => (List.range 7).all (fun j => (((p[order[i]?.getD 0]?.getD [])[j]?.getD 7) != ((p[order[(i+1)%5]?.getD 0]?.getD [])[j]?.getD 7))))
theorem adjacentP : noAdjacent P = true := by decide
theorem adjacentL : noAdjacent L = true := by decide
def UP : Mat := [[1, 0, 0, 0, 0, 0, 0],
  [-1, 1, 0, 0, 0, 0, 0],
  [0, 1, 1, 0, 0, 0, 0],
  [0, 1, 1, -1, 0, 0, 0],
  [0, 0, 0, -1, 0, -1, 0],
  [-1, 2, 1, 1, 0, 2, -1],
  [-2, 3, 1, 1, 1, 2, -2]]
def VP : Mat := [[0, 1, 0, 1, -2, -1, 0],
  [1, 0, 0, 0, -1, -1, 2],
  [0, 0, 0, 1, -2, -2, 4],
  [0, 0, 1, 0, -1, -1, 1],
  [0, 0, 0, 0, 1, 1, -1],
  [0, 0, 0, 0, 0, 0, 1],
  [0, 0, 0, 0, 0, 1, -3]]
def UiP : Mat := [[1, 0, 0, 0, 0, 0, 0],
  [1, 1, 0, 0, 0, 0, 0],
  [-1, -1, 1, 0, 0, 0, 0],
  [0, 0, 1, -1, 0, 0, 0],
  [0, 0, 0, 1, -2, -2, 1],
  [0, 0, -1, 1, -1, 0, 0],
  [0, 1, 0, 1, -2, -1, 0]]
def ViP : Mat := [[0, 1, 0, 0, 1, -1, 0],
  [1, 0, -1, 0, 0, 1, -1],
  [0, 0, 0, 1, 1, 0, 0],
  [0, 0, 1, 0, 2, -2, 0],
  [0, 0, 0, 0, 1, -2, -1],
  [0, 0, 0, 0, 0, 3, 1],
  [0, 0, 0, 0, 0, 1, 0]]
theorem smithP : mul (mul UP (rel P)) VP = diag [1, 1, 1, 1, 1, 1, 4] := by decide
theorem UinvP : mul UP UiP = ident ∧ mul UiP UP = ident := by decide
theorem VinvP : mul VP ViP = ident ∧ mul ViP VP = ident := by decide
def UL : Mat := [[1, 0, 0, 0, 0, 0, 0],
  [-1, 1, 0, 0, 0, 0, 0],
  [-1, 2, -1, 0, 0, 0, 0],
  [0, 0, 0, 1, 0, 0, 0],
  [2, -1, 0, 1, 0, 0, 1],
  [1, -1, 1, 0, 0, 1, 0],
  [2, -1, -1, 1, 1, -2, 2]]
def VL : Mat := [[1, 1, 0, 0, 0, 0, 0],
  [0, 0, 0, 1, -1, 2, 1],
  [0, 1, 0, 0, 0, 1, 0],
  [0, 0, 1, 0, -1, 3, 1],
  [0, 0, 0, 0, 1, -1, -1],
  [0, 0, 0, 0, 0, 1, 0],
  [0, 0, 0, 0, 0, 0, 1]]
def UiL : Mat := [[1, 0, 0, 0, 0, 0, 0],
  [1, 1, 0, 0, 0, 0, 0],
  [1, 2, -1, 0, 0, 0, 0],
  [0, 0, 0, 1, 0, 0, 0],
  [0, -1, 1, 1, -2, 2, 1],
  [-1, -1, 1, 0, 0, 1, 0],
  [-1, 1, 0, -1, 1, 0, 0]]
def ViL : Mat := [[1, 0, -1, 0, 0, 1, 0],
  [0, 0, 1, 0, 0, -1, 0],
  [0, 0, 0, 1, 1, -2, 0],
  [0, 1, 0, 0, 1, -1, 0],
  [0, 0, 0, 0, 1, 1, 1],
  [0, 0, 0, 0, 0, 1, 0],
  [0, 0, 0, 0, 0, 0, 1]]
theorem smithL : mul (mul UL (rel L)) VL = diag [1, 1, 1, 1, 1, 2, 2] := by decide
theorem UinvL : mul UL UiL = ident ∧ mul UiL UL = ident := by decide
theorem VinvL : mul VL ViL = ident ∧ mul ViL VL = ident := by decide
end BranchedFano133
#print axioms BranchedFano133.gram
#print axioms BranchedFano133.row_sums
#print axioms BranchedFano133.actions
#print axioms BranchedFano133.adjacentP
#print axioms BranchedFano133.adjacentL
#print axioms BranchedFano133.smithP
#print axioms BranchedFano133.UinvP
#print axioms BranchedFano133.VinvP
#print axioms BranchedFano133.smithL
#print axioms BranchedFano133.UinvL
#print axioms BranchedFano133.VinvL
