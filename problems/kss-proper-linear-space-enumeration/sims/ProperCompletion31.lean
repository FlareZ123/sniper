import Std
namespace ProperCompletion31
def blocks : List (List Nat) :=
  [[0,2,3,4], [1,5,6,7], [2,5,8,9], [3,6,8,10], [4,7,9,10]]
def block (i : Fin 5) : List Nat :=
  #[[0,2,3,4], [1,5,6,7], [2,5,8,9], [3,6,8,10], [4,7,9,10]][i]
def intersection (A B : List Nat) : Nat := (A.filter (fun x => B.contains x)).length
def multiplicity (v : Nat) : Nat := (blocks.filter (fun B => B.contains v)).length
def pairMultiplicity (v w : Nat) : Nat :=
  (blocks.filter (fun B => B.contains v && B.contains w)).length
def degree (v : Nat) : Nat :=
  ((List.range 11).filter (fun w => v != w && pairMultiplicity v w > 0)).length
def edges : Nat := ((List.range 11).flatMap (fun v =>
  (List.range 11).filter (fun w => v < w && pairMultiplicity v w > 0))).length
theorem block_size : ∀ i : Fin 5, (block i).length = 4 := by decide
theorem block_nodup : ∀ i : Fin 5, (block i).Nodup := by decide
theorem at_most_one_intersection : ∀ i j : Fin 5, i ≠ j → intersection (block i) (block j) ≤ 1 := by decide
theorem pair_disjoint : ∀ v w : Fin 11, v ≠ w → pairMultiplicity v.val w.val ≤ 1 := by decide
theorem roots_nonadjacent : pairMultiplicity 0 1 = 0 := by decide
theorem root_aux_multiplicity : ∀ v : Fin 11, multiplicity v.val = if v.val < 2 then 1 else 2 := by decide
theorem root_aux_degree : ∀ v : Fin 11, degree v.val = if v.val < 2 then 3 else 6 := by decide
theorem odd_degree_roots : ∀ v : Fin 11, degree v.val % 2 = 1 ↔ v.val < 2 := by decide
theorem thirty_edges : edges = 30 := by decide
theorem correction_mod_three : ∀ r : Fin 3, (r.val + 30 - 30 + 30 - 10*r.val % 3) % 3 = 0 := by decide
theorem complete_edge_residue : ∀ r : Fin 6, (r.val * (r.val - 1) / 2) % 3 = if r.val % 3 = 2 then 1 else 0 := by decide
#print axioms block_size
#print axioms block_nodup
#print axioms at_most_one_intersection
#print axioms pair_disjoint
#print axioms roots_nonadjacent
#print axioms root_aux_multiplicity
#print axioms root_aux_degree
#print axioms odd_degree_roots
#print axioms thirty_edges
#print axioms correction_mod_three
#print axioms complete_edge_residue
end ProperCompletion31
