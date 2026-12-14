import Std
import Init.Data.List.Nat.Range

/-!
# The actual Kneser graph KG(13,2) used at degree 211

Agent 40 author-team formal support. Vertices are exactly the pairs of natural
numbers i<j<13, representing unordered 2-subsets of a 13-element set.
Adjacency means the four cross-coordinate inequalities, exactly disjointness.
The enumerated list has no duplicates and has exactly 78 vertices. Each
vertex has exactly 55 distinct neighbors. Every two vertices have a common
vertex neighbor, so the graph is connected by walks of length two.

The finite checks use ordinary decide and are meant for standard-kernel replay.
This file does not formalize the coordinate-permutation action proving
vertex/edge transitivity, or the connectivity of the larger join graph.
Those are separate mathematical obligations; no such conclusion is assumed.
-/

namespace Kneser13Atom40

def vertices : List (Nat × Nat) :=
  [
    (0, 1), (0, 2), (0, 3), (0, 4), (0, 5), (0, 6), (0, 7), (0, 8), (0, 9), (0, 10), (0, 11), (0, 12),
    (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7), (1, 8), (1, 9), (1, 10), (1, 11), (1, 12),
    (2, 3), (2, 4), (2, 5), (2, 6), (2, 7), (2, 8), (2, 9), (2, 10), (2, 11), (2, 12),
    (3, 4), (3, 5), (3, 6), (3, 7), (3, 8), (3, 9), (3, 10), (3, 11), (3, 12),
    (4, 5), (4, 6), (4, 7), (4, 8), (4, 9), (4, 10), (4, 11), (4, 12),
    (5, 6), (5, 7), (5, 8), (5, 9), (5, 10), (5, 11), (5, 12),
    (6, 7), (6, 8), (6, 9), (6, 10), (6, 11), (6, 12),
    (7, 8), (7, 9), (7, 10), (7, 11), (7, 12),
    (8, 9), (8, 10), (8, 11), (8, 12),
    (9, 10), (9, 11), (9, 12),
    (10, 11), (10, 12),
    (11, 12)]

def Edge (x y : Nat × Nat) : Prop :=
  x.1 ≠ y.1 ∧ x.1 ≠ y.2 ∧ x.2 ≠ y.1 ∧ x.2 ≠ y.2

instance edgeDecidable (x y : Nat × Nat) : Decidable (Edge x y) := by
  unfold Edge
  infer_instance

def neighbors (x : Nat × Nat) : List (Nat × Nat) :=
  vertices.filter fun y => decide (Edge x y)

-- Six labels suffice to supply two labels outside any two 2-subsets.
def connectors : List (Nat × Nat) :=
  [(0, 1), (0, 2), (0, 3), (0, 4), (0, 5), (1, 2), (1, 3), (1, 4), (1, 5), (2, 3), (2, 4), (2, 5), (3, 4), (3, 5), (4, 5)]

def validityCheck : Bool :=
  vertices.all fun x => decide (x.1 < x.2 ∧ x.2 < 13)

def coverageCheck : Bool :=
  (List.range 13).all fun i =>
    (List.range 13).all fun j => decide (i < j → (i, j) ∈ vertices)

def degreeCheck : Bool :=
  vertices.all fun x => decide ((neighbors x).length = 55)

def connectorCheck : Bool :=
  connectors.all fun z => decide (z ∈ vertices)

def connectivityCheck : Bool :=
  vertices.all fun x => vertices.all fun y =>
    connectors.any fun z => decide (Edge x z ∧ Edge z y)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem vertex_count : vertices.length = 78 := by decide
theorem vertices_nodup : vertices.Nodup := by decide
theorem validity_checked : validityCheck = true := by decide
theorem coverage_checked : coverageCheck = true := by decide
theorem degrees_checked : degreeCheck = true := by decide
theorem connectors_checked : connectorCheck = true := by decide
theorem connectivity_checked : connectivityCheck = true := by decide

theorem vertex_membership (i j : Nat) :
    (i, j) ∈ vertices ↔ i < j ∧ j < 13 := by
  constructor
  · intro hmem
    have h := List.all_eq_true.mp validity_checked (i, j) hmem
    exact of_decide_eq_true h
  · intro hvalid
    have hi : i ∈ List.range 13 := List.mem_range.mpr (by omega)
    have hj : j ∈ List.range 13 := List.mem_range.mpr hvalid.2
    have hrow := List.all_eq_true.mp coverage_checked i hi
    have hentry := List.all_eq_true.mp hrow j hj
    exact (of_decide_eq_true hentry) hvalid.1

theorem edge_irrefl (x : Nat × Nat) : ¬ Edge x x := by
  intro h
  exact h.1 rfl

theorem edge_symmetric (x y : Nat × Nat) (h : Edge x y) : Edge y x := by
  rcases h with ⟨h11, h12, h21, h22⟩
  exact ⟨fun h => h11 h.symm, fun h => h21 h.symm,
    fun h => h12 h.symm, fun h => h22 h.symm⟩

theorem regular_degree55 (x : Nat × Nat) (hx : x ∈ vertices) :
    (neighbors x).length = 55 := by
  have h := List.all_eq_true.mp degrees_checked x hx
  exact of_decide_eq_true h

/-- An explicit path of length two exists inside the exact Kneser vertex set. -/
theorem common_neighbor (x y : Nat × Nat)
    (hx : x ∈ vertices) (hy : y ∈ vertices) :
    ∃ z, z ∈ vertices ∧ Edge x z ∧ Edge z y := by
  have hrow := List.all_eq_true.mp connectivity_checked x hx
  have hentry := List.all_eq_true.mp hrow y hy
  rcases List.any_eq_true.mp hentry with ⟨z, hz, hedges⟩
  have hvertex := List.all_eq_true.mp connectors_checked z hz
  exact ⟨z, of_decide_eq_true hvertex, of_decide_eq_true hedges⟩

end Kneser13Atom40

