import Std

/-!
# Actual edge-list cut deletion

This file formalizes the graph-to-algebra identity used by the component and
port arguments.  Vertices have an arbitrary type, sets are Boolean membership
functions, and a finite list records the graph's edges.  For a simple graph,
list each unordered edge exactly once in either orientation.  The identity
also holds for repeated edges, counted with multiplicity; loops contribute
zero to all cuts and to all disjoint-set edge counts used below.

For A ⊆ B ⊆ U, let q count edges from A to B\A, r count edges from A to the
complement of B, and t count edges from A to U\B.  The theorem proves

    c(U\A) + r = c(U) + q + 2t.

Every quantity is evaluated from the same literal edge list.  The equation
uses natural-number addition, avoiding truncated subtraction.  Connectivity,
component existence, and the internal-forest bound remain analytic in the
manuscript; they are not assumed as disguised formal conclusions here.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CutDeletion120

universe u

def bit (b : Bool) : Nat := if b then 1 else 0

/-- Contribution of one edge to an ordinary undirected cut. -/
def cutBit (left right : Bool) : Nat := bit (left != right)

/-- Contribution of one edge to the edge count between two vertex sets.
    It is counted once when either orientation joins the two sets. -/
def betweenBit (aLeft aRight bLeft bRight : Bool) : Nat :=
  bit ((aLeft && bRight) || (aRight && bLeft))

theorem cut_bit_orientation : ∀ a b : Bool, cutBit a b = cutBit b a := by
  decide

theorem between_bit_orientation : ∀ a b c d : Bool,
    betweenBit a b c d = betweenBit b a d c := by
  decide

/-- Complete endpoint truth table for A ⊆ B ⊆ U. -/
theorem deletion_bit_identity : ∀ a₀ a₁ b₀ b₁ u₀ u₁ : Bool,
    (a₀ = true → b₀ = true) →
    (a₁ = true → b₁ = true) →
    (b₀ = true → u₀ = true) →
    (b₁ = true → u₁ = true) →
    cutBit (u₀ && !a₀) (u₁ && !a₁) +
      betweenBit a₀ a₁ (!b₀) (!b₁) =
    cutBit u₀ u₁ +
      betweenBit a₀ a₁ (b₀ && !a₀) (b₁ && !a₁) +
      2 * betweenBit a₀ a₁ (u₀ && !b₀) (u₁ && !b₁) := by
  decide

abbrev VertexSet (V : Type u) := V → Bool
abbrev Edge (V : Type u) := V × V

def SetSubset {V : Type u} (A B : VertexSet V) : Prop :=
  ∀ v, A v = true → B v = true

def difference {V : Type u} (A B : VertexSet V) : VertexSet V :=
  fun v => A v && !(B v)

def complement {V : Type u} (A : VertexSet V) : VertexSet V :=
  fun v => !(A v)

def edgeCut {V : Type u} (S : VertexSet V) (e : Edge V) : Nat :=
  cutBit (S e.1) (S e.2)

def edgeBetween {V : Type u} (A B : VertexSet V) (e : Edge V) : Nat :=
  betweenBit (A e.1) (A e.2) (B e.1) (B e.2)

def cut {V : Type u} (edges : List (Edge V)) (S : VertexSet V) : Nat :=
  (edges.map (edgeCut S)).sum

def between {V : Type u} (edges : List (Edge V)) (A B : VertexSet V) : Nat :=
  (edges.map (edgeBetween A B)).sum

theorem edge_deletion_identity {V : Type u} (e : Edge V)
    (A B U : VertexSet V) (hAB : SetSubset A B) (hBU : SetSubset B U) :
    edgeCut (difference U A) e + edgeBetween A (complement B) e =
    edgeCut U e + edgeBetween A (difference B A) e +
      2 * edgeBetween A (difference U B) e := by
  exact deletion_bit_identity
    (A e.1) (A e.2) (B e.1) (B e.2) (U e.1) (U e.2)
    (hAB e.1) (hAB e.2) (hBU e.1) (hBU e.2)

/-- Exact deletion identity for the actual finite edge list. -/
theorem cut_deletion_identity {V : Type u} (edges : List (Edge V))
    (A B U : VertexSet V) (hAB : SetSubset A B) (hBU : SetSubset B U) :
    cut edges (difference U A) + between edges A (complement B) =
    cut edges U + between edges A (difference B A) +
      2 * between edges A (difference U B) := by
  induction edges with
  | nil =>
      simp [cut, between]
  | cons e edges ih =>
      have hlocal := edge_deletion_identity e A B U hAB hBU
      simp only [cut, between, List.map_cons, List.sum_cons] at ih ⊢
      omega

/-- An edge-level absence statement, rather than a precomputed sum assumption. -/
def NoEdgesBetween {V : Type u} (edges : List (Edge V)) (A B : VertexSet V) : Prop :=
  ∀ e ∈ edges, edgeBetween A B e = 0

theorem between_zero_of_no_edges {V : Type u} (edges : List (Edge V))
    (A B : VertexSet V) : NoEdgesBetween edges A B → between edges A B = 0 := by
  induction edges with
  | nil =>
      intro _
      simp [between]
  | cons e edges ih =>
      intro hnone
      have hfirst : edgeBetween A B e = 0 := hnone e (by simp)
      have htail : NoEdgesBetween edges A B := by
        intro f hf
        exact hnone f (by simp [hf])
      have hsum := ih htail
      simp only [between, List.map_cons, List.sum_cons] at hsum ⊢
      omega

/-- For an internal connected component A of B, its defining no-boundary
    property supplies `hcomponent`; no connectivity assertion is inferred
    solely from a numerical equality. -/
theorem component_deletion_identity {V : Type u} (edges : List (Edge V))
    (A B U : VertexSet V) (hAB : SetSubset A B) (hBU : SetSubset B U)
    (hcomponent : NoEdgesBetween edges A (difference B A)) :
    cut edges (difference U A) + between edges A (complement B) =
    cut edges U + 2 * between edges A (difference U B) := by
  have hdelete := cut_deletion_identity edges A B U hAB hBU
  have hzero := between_zero_of_no_edges edges A (difference B A) hcomponent
  omega

/-- For either side A of a tree edge inside B, the manuscript proves the
    literal internal boundary count is one.  This specializes the same
    graph identity to the port argument, without changing its cut semantics. -/
theorem one_edge_deletion_identity {V : Type u} (edges : List (Edge V))
    (A B U : VertexSet V) (hAB : SetSubset A B) (hBU : SetSubset B U)
    (hboundary : between edges A (difference B A) = 1) :
    cut edges (difference U A) + between edges A (complement B) =
    cut edges U + 1 + 2 * between edges A (difference U B) := by
  have hdelete := cut_deletion_identity edges A B U hAB hBU
  omega

#print axioms cut_bit_orientation
#print axioms between_bit_orientation
#print axioms deletion_bit_identity
#print axioms edge_deletion_identity
#print axioms cut_deletion_identity
#print axioms between_zero_of_no_edges
#print axioms component_deletion_identity
#print axioms one_edge_deletion_identity

end CutDeletion120
