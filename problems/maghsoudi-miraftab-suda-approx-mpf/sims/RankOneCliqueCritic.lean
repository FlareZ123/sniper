import Lean

/-!
# The exact six-vertex positive rank-one clique error witness

This standalone certificate uses ordinary natural-number matrix multiplication
of symmetric loopless Boolean adjacency matrices.  It enumerates all 36 ordered
positions, including the diagonal, without duplication.  Every proof is by
kernel reduction (`decide`) or by combining already proved declarations; no
`native_decide`, `sorry`, axiom, or abstract product/count premise is used.

This is the finite exceptional witness, not a formalization of the unbounded
uniform-core or weighted-core obstruction theorem.
-/

namespace RankOneCliqueCritic

abbrev Vertex := Fin 6

def bEdges : List (Nat × Nat) :=
  [(0, 3), (0, 4), (0, 5), (1, 3), (1, 5), (2, 3), (2, 4)]

def cEdges : List (Nat × Nat) :=
  [(0, 1), (0, 2), (0, 3), (1, 4), (2, 5), (3, 4), (3, 5)]

/-- Turn the literal unordered edge list into Boolean adjacency. -/
def adjacency (edges : List (Nat × Nat)) (i j : Vertex) : Bool :=
  edges.contains (i.val, j.val) || edges.contains (j.val, i.val)

def B : Vertex → Vertex → Bool := adjacency bEdges

def C : Vertex → Vertex → Bool := adjacency cEdges

/-- A transparent natural-number sum, avoiding external compiled specializations. -/
def sumN : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumN xs

/-- The ordinary natural-number matrix product: count every witness vertex. -/
def product (i j : Vertex) : Nat :=
  sumN ((List.finRange 6).map fun k => if B i k && C k j then 1 else 0)

/-- The adjacency of the target clique; its diagonal is zero. -/
def clique (i j : Vertex) : Nat := if i == j then 0 else 1

/-- The characteristic vector of the two-element error core {0,3}. -/
def coreIndicator (i : Vertex) : Nat :=
  if i.val == 0 || i.val == 3 then 1 else 0

/-- Every ordered matrix position, with the first coordinate outermost. -/
def positions : List (Vertex × Vertex) :=
  (List.finRange 6).flatMap fun i => (List.finRange 6).map fun j => (i, j)

/-- A position counts once whenever its integer product differs from the target. -/
def wrongPositions : List (Vertex × Vertex) :=
  positions.filter fun p => decide (product p.1 p.2 ≠ clique p.1 p.2)

def errorCount : Nat := wrongPositions.length

def IsSimpleUndirected (M : Vertex → Vertex → Bool) : Prop :=
  (∀ i j : Vertex, M i j = M j i) ∧ (∀ i : Vertex, M i i = false)

theorem B_symmetric : ∀ i j : Vertex, B i j = B j i := by decide

theorem C_symmetric : ∀ i j : Vertex, C i j = C j i := by decide

theorem B_loopless : ∀ i : Vertex, B i i = false := by decide

theorem C_loopless : ∀ i : Vertex, C i i = false := by decide

theorem B_simple : IsSimpleUndirected B := ⟨B_symmetric, B_loopless⟩

theorem C_simple : IsSimpleUndirected C := ⟨C_symmetric, C_loopless⟩

theorem positions_length : positions.length = 36 := by decide

theorem positions_nodup : positions.Nodup := by decide

theorem positions_complete : ∀ i j : Vertex, (i, j) ∈ positions := by decide

/-- Exact ordinary matrix equality BC = J-I + 1_{0,3} 1_{0,3}^T. -/
theorem product_rank_one :
    ∀ i j : Vertex,
      product i j = clique i j + coreIndicator i * coreIndicator j := by
  decide

/-- All four core positions are wrong, and every other position is correct. -/
theorem error_location :
    ∀ i j : Vertex,
      (product i j ≠ clique i j) ↔
        (coreIndicator i = 1 ∧ coreIndicator j = 1) := by
  decide

theorem wrongPositions_exact :
    wrongPositions = [(0, 0), (0, 3), (3, 0), (3, 3)] := by
  decide

theorem exactly_four_ordered_errors : errorCount = 4 := by decide

theorem both_diagonal_errors :
    product 0 0 = 1 ∧ product 3 3 = 1 ∧
      clique 0 0 = 0 ∧ clique 3 3 = 0 := by
  decide

theorem both_excess_errors :
    product 0 3 = 2 ∧ product 3 0 = 2 ∧
      clique 0 3 = 1 ∧ clique 3 0 = 1 := by
  decide

theorem fewer_errors_than_vertices : errorCount < 6 := by decide

theorem sharp_two_thirds : 3 * errorCount = 2 * 6 := by decide

theorem order_is_nonfactorizable_residue : 6 % 4 ≠ 1 := by decide

/-- Full finite witness statement with literal factors, product, and count. -/
theorem six_vertex_exception :
    IsSimpleUndirected B ∧ IsSimpleUndirected C ∧
    (∀ i j : Vertex,
      product i j = clique i j + coreIndicator i * coreIndicator j) ∧
    errorCount = 4 ∧ errorCount < 6 ∧ 3 * errorCount = 2 * 6 := by
  exact ⟨B_simple, C_simple, product_rank_one,
    exactly_four_ordered_errors, fewer_errors_than_vertices, sharp_two_thirds⟩

#print axioms B_simple
#print axioms C_simple
#print axioms positions_nodup
#print axioms positions_complete
#print axioms product_rank_one
#print axioms error_location
#print axioms wrongPositions_exact
#print axioms exactly_four_ordered_errors
#print axioms both_diagonal_errors
#print axioms both_excess_errors
#print axioms fewer_errors_than_vertices
#print axioms sharp_two_thirds
#print axioms six_vertex_exception

end RankOneCliqueCritic
