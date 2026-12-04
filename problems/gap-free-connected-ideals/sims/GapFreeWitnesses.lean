import Std

/- Finite checks for the two AJM witnesses. The algebraic arguments are separate. -/
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace GapFreeWitnesses

-- Outer pentagon, inner pentagram and spokes.
def pAdj (u v : Fin 10) : Bool :=
  let a := u.val; let b := v.val
  if a < 5 && b < 5 then (a+1)%5 == b || (b+1)%5 == a
  else if a >= 5 && b >= 5 then (a+2)%5 == b%5 || (b+2)%5 == a%5
  else a%5 == b%5

def pEdge (u v : Fin 10) : Prop := pAdj u v = true
instance (u v : Fin 10) : Decidable (pEdge u v) := inferInstanceAs (Decidable (pAdj u v = true))

theorem p_loopless : ∀ u : Fin 10, ¬ pEdge u u := by decide
theorem p_symm : ∀ u v : Fin 10, pEdge u v ↔ pEdge v u := by decide
theorem p_triangle_free : ∀ u v w : Fin 10, ¬ (pEdge u v ∧ pEdge v w ∧ pEdge w u) := by decide
theorem p_common_neighbor_unique : ∀ u v a b : Fin 10,
  u ≠ v → pEdge u a → pEdge v a → pEdge u b → pEdge v b → a = b := by decide

def pNeighbors (u : Fin 10) : List (Fin 10) := (List.finRange 10).filter (pAdj u)
theorem p_cubic : ∀ u : Fin 10, (pNeighbors u).length = 3 := by decide

def iAdj (u v : Fin 12) : Bool :=
  let a := u.val; let b := v.val
  if a == 0 then 2 <= b && b < 7
  else if b == 0 then 2 <= a && a < 7
  else if a == 1 then 7 <= b && b < 12
  else if b == 1 then 7 <= a && a < 12
  else if a < 7 && b < 7 then (a-2+1)%5 == b-2 || (b-2+1)%5 == a-2
  else if a >= 7 && b >= 7 then (a-7+1)%5 == b-7 || (b-7+1)%5 == a-7
  else if a < 7 then b-7 == a-2 || b-7 == (a-2+1)%5
  else a-7 == b-2 || a-7 == (b-2+1)%5

def iEdge (u v : Fin 12) : Prop := iAdj u v = true
instance (u v : Fin 12) : Decidable (iEdge u v) := inferInstanceAs (Decidable (iAdj u v = true))

theorem i_loopless : ∀ u : Fin 12, ¬ iEdge u u := by decide
theorem i_symm : ∀ u v : Fin 12, iEdge u v ↔ iEdge v u := by decide
theorem i_no_induced_square : ∀ u v a b : Fin 12,
  u ≠ v → ¬ iEdge u v → a ≠ b → iEdge u a → iEdge v a → iEdge u b → iEdge v b → iEdge a b := by decide

theorem i_no_four_clique : ∀ a b c d : Fin 12,
  ¬ (iEdge a b ∧ iEdge a c ∧ iEdge a d ∧ iEdge b c ∧ iEdge b d ∧ iEdge c d) := by decide

def iNeighbors (u : Fin 12) : List (Fin 12) := (List.finRange 12).filter (iAdj u)
theorem i_degree : ∀ u : Fin 12, (iNeighbors u).length = 5 := by decide

#print axioms p_loopless
#print axioms p_symm
#print axioms p_triangle_free
#print axioms p_common_neighbor_unique
#print axioms p_cubic
#print axioms i_loopless
#print axioms i_symm
#print axioms i_no_induced_square
#print axioms i_no_four_clique
#print axioms i_degree
end GapFreeWitnesses
