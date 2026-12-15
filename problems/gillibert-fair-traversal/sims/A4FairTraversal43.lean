import Std
namespace A4FairTraversal43
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def mulTable : Array (Array Nat) := #[
  #[0,1,2,3,4,5,6,7,8,9,10,11],
  #[1,2,0,6,8,7,9,11,10,3,4,5],
  #[2,0,1,9,10,11,3,5,4,6,8,7],
  #[3,5,4,0,2,1,10,9,11,7,6,8],
  #[4,3,5,7,6,8,0,1,2,10,11,9],
  #[5,4,3,10,11,9,7,8,6,0,2,1],
  #[6,7,8,1,0,2,4,3,5,11,9,10],
  #[7,8,6,4,5,3,11,10,9,1,0,2],
  #[8,6,7,11,9,10,1,2,0,4,5,3],
  #[9,11,10,2,1,0,8,6,7,5,3,4],
  #[10,9,11,5,3,4,2,0,1,8,7,6],
  #[11,10,9,8,7,6,5,4,3,2,1,0]
]
def permutationTable : Array (Array Nat) := #[
  #[0,1,2,3], #[0,2,3,1], #[0,3,1,2], #[1,0,3,2],
  #[1,2,0,3], #[1,3,2,0], #[2,0,1,3], #[2,1,3,0],
  #[2,3,0,1], #[3,0,2,1], #[3,1,0,2], #[3,2,1,0]
]
def mul (x y : Fin 12) : Fin 12 :=
  Fin.ofNat 12 ((mulTable.getD x.val #[]).getD y.val 0)
def permAt (g : Fin 12) (i : Fin 4) : Fin 4 :=
  Fin.ofNat 4 ((permutationTable.getD g.val #[]).getD i.val 0)
def rowIsPermutation (g : Fin 12) : Bool :=
  (List.finRange 4).all (fun i =>
    ((List.finRange 4).filter (fun j => permAt g j == permAt g i)).length == 1)

def inversions (g : Fin 12) : Nat :=
  (List.range 4).foldl (fun acc i =>
    (List.range 4).foldl (fun acc' j =>
      if i < j && permAt g (Fin.ofNat 4 i) > permAt g (Fin.ofNat 4 j)
      then acc' + 1 else acc') acc) 0
def inverseTable : List Nat := [0,2,1,3,6,9,4,10,8,5,7,11]
def groupInv (x : Fin 12) : Fin 12 := Fin.ofNat 12 (inverseTable[x.val]!)
def edgeList : List (Nat × Nat) := [
  (0,3),(0,4),(0,6),(1,6),(1,8),(1,9),(2,3),(2,9),(2,10),
  (3,10),(4,6),(4,7),(5,7),(5,10),(5,11),(7,11),(8,9),(8,11)
]
def normEdge (x y : Nat) : Nat × Nat := if x ≤ y then (x,y) else (y,x)
def adjacent (x y : Fin 12) : Bool :=
  mul x 3 == y || mul x 4 == y || mul x 6 == y ||
  mul y 3 == x || mul y 4 == x || mul y 6 == x
def edgeListAdjacent (x y : Fin 12) : Bool := edgeList.contains (normEdge x.val y.val)
def pathP : List (Fin 12) := [0,4,6,1,8,9,2,3,10,5,11,7]
def pathR : List (Fin 12) := [0,3,2,9,8,1,6,4,7,11,5,10]
def translate (g : Fin 12) (p : List (Fin 12)) : List (Fin 12) := p.map (mul g)
def paths : List (List (Fin 12)) := (List.finRange 12).flatMap fun g =>
  [translate g pathP, translate g pathP, translate g pathR]
def pathEdges (p : List (Fin 12)) : List (Nat × Nat) :=
  (List.zip p (List.drop 1 p)).map fun q => normEdge q.1.val q.2.val
def allPathEdges : List (Nat × Nat) := paths.flatMap pathEdges
def countEdge (e : Nat × Nat) : Nat :=
  allPathEdges.foldl (fun n q => if q == e then n + 1 else n) 0
def isHamilton (p : List (Fin 12)) : Bool :=
  p.length == 12 &&
  (List.finRange 12).all (fun v => (p.filter (fun x => x == v)).length == 1) &&
  (List.zip p (List.drop 1 p)).all (fun q => adjacent q.1 q.2)

def edgeList2 : List (Nat × Nat) := [
  (0,1),(0,2),(0,4),(0,6),(1,2),(1,8),(1,9),(2,3),(2,10),(3,4),
  (3,5),(3,10),(4,5),(4,6),(5,7),(5,11),(6,7),(6,8),(7,8),(7,11),
  (8,9),(9,10),(9,11),(10,11)
]
def adjacent2 (x y : Fin 12) : Bool :=
  mul x 1 == y || mul x 2 == y || mul x 4 == y || mul x 6 == y ||
  mul y 1 == x || mul y 2 == x || mul y 4 == x || mul y 6 == x
def edgeListAdjacent2 (x y : Fin 12) : Bool := edgeList2.contains (normEdge x.val y.val)
def pathQ : List (Fin 12) := [0,1,2,10,9,11,5,3,4,6,8,7]
def pathT : List (Fin 12) := [0,4,6,8,1,9,10,2,3,5,11,7]
def paths2 : List (List (Fin 12)) := (List.finRange 12).flatMap fun g =>
  [translate g pathQ, translate g pathT]
def pathEdges2 (p : List (Fin 12)) : List (Nat × Nat) :=
  (List.zip p (List.drop 1 p)).map fun q => normEdge q.1.val q.2.val
def allPathEdges2 : List (Nat × Nat) := paths2.flatMap pathEdges2
def countEdge2 (e : Nat × Nat) : Nat :=
  allPathEdges2.foldl (fun n q => if q == e then n + 1 else n) 0
def isHamilton2 (p : List (Fin 12)) : Bool :=
  p.length == 12 &&
  (List.finRange 12).all (fun v => (p.filter (fun x => x == v)).length == 1) &&
  (List.zip p (List.drop 1 p)).all (fun q => adjacent2 q.1 q.2)

theorem group_identity_left : ∀ x : Fin 12, mul 0 x = x := by decide
theorem group_identity_right : ∀ x : Fin 12, mul x 0 = x := by decide
theorem group_associative : ∀ x y z : Fin 12, mul (mul x y) z = mul x (mul y z) := by decide
theorem group_inverse_left : ∀ x : Fin 12, mul (groupInv x) x = 0 := by decide
theorem group_inverse_right : ∀ x : Fin 12, mul x (groupInv x) = 0 := by decide
theorem table_is_permutation_composition : ∀ x y : Fin 12, ∀ i : Fin 4,
    permAt (mul x y) i = permAt x (permAt y i) := by decide
theorem all_rows_are_permutations : (List.finRange 12).all rowIsPermutation = true := by decide
theorem all_twelve_permutations_even :
    (List.finRange 12).all (fun x => inversions x % 2 == 0) = true := by decide
theorem permutations_distinct :
    ∀ x y : Fin 12, x ≠ y → ∃ i : Fin 4, permAt x i ≠ permAt y i := by decide
theorem edge_list_exact : ∀ x y : Fin 12, adjacent x y = edgeListAdjacent x y := by decide
theorem all_36_paths_hamiltonian : paths.all isHamilton = true := by decide
theorem every_edge_occurs_22_times : ∀ e, e ∈ edgeList → countEdge e = 22 := by decide
theorem edge_list2_exact : ∀ x y : Fin 12, adjacent2 x y = edgeListAdjacent2 x y := by decide
theorem all_24_paths2_hamiltonian : paths2.all isHamilton2 = true := by decide
theorem every_edge2_occurs_11_times : ∀ e, e ∈ edgeList2 → countEdge2 e = 11 := by decide
theorem path_count2 : paths2.length = 24 := by decide
theorem graph_edge_count2 : edgeList2.length = 24 := by decide

theorem path_count : paths.length = 36 := by decide
theorem graph_edge_count : edgeList.length = 18 := by decide

#print axioms group_associative
#print axioms table_is_permutation_composition
#print axioms all_twelve_permutations_even
#print axioms edge_list_exact
#print axioms all_36_paths_hamiltonian
#print axioms every_edge_occurs_22_times
end A4FairTraversal43

#print axioms A4FairTraversal43.edge_list2_exact
#print axioms A4FairTraversal43.all_24_paths2_hamiltonian
#print axioms A4FairTraversal43.every_edge2_occurs_11_times

#print axioms A4FairTraversal43.all_rows_are_permutations
