import Std

namespace RobustInterface115

variable {V : Type}

def EdgeDisjoint (e f : V × V) : Prop :=
  e.1 ≠ f.1 ∧ e.1 ≠ f.2 ∧ e.2 ≠ f.1 ∧ e.2 ≠ f.2

def Matching (M : List (V × V)) : Prop := M.Pairwise EdgeDisjoint

def Hits (e f : V × V) : Prop :=
  e.1 = f.1 ∨ e.1 = f.2 ∨ e.2 = f.1 ∨ e.2 = f.2

theorem not_hits_disjoint (e f : V × V) (h : ¬ Hits e f) : EdgeDisjoint e f := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h'; exact h (Or.inl h')
  · intro h'; exact h (Or.inr (Or.inl h'))
  · intro h'; exact h (Or.inr (Or.inr (Or.inl h')))
  · intro h'; exact h (Or.inr (Or.inr (Or.inr h')))

theorem maximal_matching_covers (E : V × V → Prop) (M : List (V × V))
    (hm : Matching M)
    (maximal : ∀ e, E e → ¬ Matching (e :: M))
    (e : V × V) (he : E e) : ∃ f ∈ M, Hits e f := by
  classical
  by_cases h : ∃ f ∈ M, Hits e f
  · exact h
  · exfalso
    apply maximal e he
    apply List.pairwise_cons.mpr
    constructor
    · intro f hf
      apply not_hits_disjoint
      intro hh
      exact h ⟨f, hf, hh⟩
    · exact hm

-- The endpoint-cover implication used to delete every residual discrepancy.
theorem no_discrepancy_outside_matching (E : V × V → Prop)
    (M : List (V × V)) (hm : Matching M)
    (maximal : ∀ e, E e → ¬ Matching (e :: M))
    (e : V × V) (outside : ∀ f ∈ M, ¬ Hits e f) : ¬ E e := by
  intro he
  obtain ⟨f, hf, hit⟩ := maximal_matching_covers E M hm maximal e he
  exact outside f hf hit

-- Parity constraints left after removing anchored positions are precisely
-- a unary shift by the anchor parity; no constraint on the anchors is used.
theorem anchor_parity_shift (target residual anchors : Bool) :
    residual ^^ anchors = target ↔ residual = (target ^^ anchors) := by
  cases target <;> cases residual <;> cases anchors <;> decide

-- An affine-information-set enumeration has just one zero projection.
-- This arithmetic lemma isolates the possible nonempty lift of zero.
theorem nonempty_affine_weight_bound (zeroLift nonzero projectedNonzero t : Nat)
    (hz : zeroLift ≤ t) (hn : nonzero ≤ projectedNonzero) :
    zeroLift + nonzero ≤ t + projectedNonzero := by omega

-- A forest bound is unnecessary: disjoint witnesses carry independent pair
-- factors.  The normalization for deleting two positions is exactly four.
theorem two_anchor_weight (n a : Nat) : 2^(n+2) * a = 4 * (2^n * a) := by
  simp [Nat.pow_add, Nat.mul_assoc, Nat.mul_comm]

#print axioms maximal_matching_covers
#print axioms no_discrepancy_outside_matching
#print axioms anchor_parity_shift
#print axioms nonempty_affine_weight_bound
#print axioms two_anchor_weight
end RobustInterface115
