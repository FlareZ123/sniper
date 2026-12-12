import Std.Tactic

-- All vertices are numbered as in the manuscript. Vertex 4 is deleted in H.
def distRows : List (List Nat) :=
[[0,1,2,3,2,2,1,2,1,1],
 [1,0,1,2,1,1,2,3,2,2],
 [2,1,0,1,2,2,3,4,3,3],
 [3,2,1,0,3,3,4,5,4,4],
 [2,1,2,3,0,2,3,4,3,3],
 [2,1,2,3,2,0,3,4,3,3],
 [1,2,3,4,3,3,0,1,2,2],
 [2,3,4,5,4,4,1,0,3,3],
 [1,2,3,4,3,3,2,3,0,2],
 [1,2,3,4,3,3,2,3,2,0]]
def verts : List Nat := List.range 10
def vertsH := verts.filter (· != 4)
def subsets : List Nat → List (List Nat)
 | [] => [[]]
 | a::as => let q := subsets as; q ++ q.map (a::·)
def code (v : Nat) (s : List Nat) : List Nat :=
 (List.range 6).map fun d => (s.filter fun u => (distRows[v]![u]! == d)).length
def resolves (vs s : List Nat) : Bool :=
 let cs := vs.map fun v => code v s
 cs.Nodup
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem leaf_obstruction :
  resolves verts [0,3,4,7,8] = true ∧
  ((subsets verts).filter (fun s => s.length < 5)).all (fun s => !resolves verts s) = true ∧
  resolves vertsH [3,7,8] = true ∧
  ((subsets vertsH).filter (fun s => s.length < 3)).all (fun s => !resolves vertsH s) = true := by decide
#print axioms leaf_obstruction
