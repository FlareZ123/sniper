import Std

/-!
Agent 6 review support for the all-a≥3, all-n≥4 Mader construction.

Across two surviving layers, the actual adjacency criterion is inequality of
column labels.  The first theorem proves the exact no-cross-edge condition for
arbitrary nonempty predicates, with no cardinality assumption.  The remaining
theorems verify the requested arithmetic for every natural a≥3.

The cycle/path quotient, extraction of surviving layers, graph degree and
orbit statements, and source/priority clearance remain separate analytic
obligations.  This file is not a full graph-construction formalization.
-/

namespace MaderThreeReview6

universe u

/-- Nonempty surviving column sets have no cross-layer edge exactly when
    both are the same singleton.  Adjacency across layers is column inequality. -/
theorem no_cross_edges_iff_same_singleton {C : Type u} (S T : C → Prop)
    (hS : ∃ x, S x) (hT : ∃ y, T y) :
    (∀ x y, S x → T y → x = y) ↔
      ∃ c, (∀ x, S x ↔ x = c) ∧ (∀ y, T y ↔ y = c) := by
  constructor
  · intro h
    obtain ⟨x₀, hx₀⟩ := hS
    obtain ⟨y₀, hy₀⟩ := hT
    have hxy := h x₀ y₀ hx₀ hy₀
    subst y₀
    refine ⟨x₀, ?_, ?_⟩
    · intro x
      constructor
      · intro hx
        exact h x x₀ hx hy₀
      · intro heq
        subst x
        exact hx₀
    · intro y
      constructor
      · intro hy
        exact (h x₀ y hx₀ hy).symm
      · intro heq
        subst y
        exact hy₀
  · intro h
    obtain ⟨c, hSc, hTc⟩ := h
    intro x y hx hy
    exact ((hSc x).mp hx).trans ((hTc y).mp hy).symm

theorem first_layer_deletion_bound (a : Nat) (ha : 3 ≤ a) :
    2*a ≤ a+2*(a-1) := by omega

theorem three_layer_deletion_bound (a : Nat) (ha : 3 ≤ a) :
    2*a ≤ 3*(a-1) := by omega

theorem common_neighbor_orbit_counts_differ (a : Nat) (ha : 3 ≤ a) :
    3*(a-2) ≠ 2*(a-2) := by omega

theorem degree_connectivity_identity (a d : Nat) (ha : 3 ≤ a)
    (hd : d = 3*(a-1)) : 2*(d/3)+2 = 2*a := by
  rw [hd, Nat.mul_div_cancel_left _ (by decide : 0 < 3)]
  omega

#print no_cross_edges_iff_same_singleton
#print degree_connectivity_identity
#print axioms no_cross_edges_iff_same_singleton
#print axioms first_layer_deletion_bound
#print axioms three_layer_deletion_bound
#print axioms common_neighbor_orbit_counts_differ
#print axioms degree_connectivity_identity

end MaderThreeReview6
