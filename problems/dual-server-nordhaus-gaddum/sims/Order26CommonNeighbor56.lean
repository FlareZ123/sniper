import Std

/-!
Exact graph-semantic bridges used in the order-26 dual-server audit.
No finite-order enumeration or numerical assumptions are hidden here.
-/
namespace Order26CommonNeighbor56

variable {V : Type}

/-- A common open neighbour of the pair (p,q) dominates every vertex
    when every triple has a common open neighbour. -/
theorem common_neighborhood_dominates
    (Adj : V → V → Prop) [DecidableRel Adj] [DecidableEq V] (p q : V)
    (hpq : p ≠ q)
    (pairCommon : ∃ w, Adj p w ∧ Adj q w)
    (tripleCommon : ∀ x y z, x ≠ y → x ≠ z → y ≠ z →
      ∃ w, Adj x w ∧ Adj y w ∧ Adj z w) :
    ∀ z, ∃ w, Adj p w ∧ Adj q w ∧ Adj z w := by
  intro z
  by_cases hzp : z = p
  · subst z
    rcases pairCommon with ⟨w, hp, hq⟩
    exact ⟨w, hp, hq, hp⟩
  · by_cases hzq : z = q
    · subst z
      rcases pairCommon with ⟨w, hp, hq⟩
      exact ⟨w, hp, hq, hq⟩
    · rcases tripleCommon p q z hpq (Ne.symm hzp) (Ne.symm hzq) with
        ⟨w, hp, hq, hz⟩
      exact ⟨w, hp, hq, hz⟩

/-- If a pair has no common G-neighbour and a triple has no common
    G-neighbour, every vertex outside the five seeds sees each opposite
    colour in the complement. This is the logical core of the order-26
    zero-common-pair reduction. -/
theorem zero_pair_zero_triple_give_complement_services
    (Adj : V → V → Prop) [DecidableRel Adj] (p q a b c w : V)
    (noPairCommon : ¬ (Adj p w ∧ Adj q w))
    (noTripleCommon : ¬ (Adj a w ∧ Adj b w ∧ Adj c w)) :
    (¬ Adj p w ∨ ¬ Adj q w) ∧
    (¬ Adj a w ∨ ¬ Adj b w ∨ ¬ Adj c w) := by
  constructor
  · by_cases hp : Adj p w
    · right
      intro hq
      exact noPairCommon ⟨hp, hq⟩
    · exact Or.inl hp
  · by_cases ha : Adj a w
    · by_cases hb : Adj b w
      · by_cases hc : Adj c w
        · exact False.elim (noTripleCommon ⟨ha, hb, hc⟩)
        · exact Or.inr (Or.inr hc)
      · exact Or.inr (Or.inl hb)
    · exact Or.inl ha

/-- Triple-common positivity moves a witness outside an anchor set
    whose three traces have empty intersection. -/
theorem triple_witness_outside_anchors
    (Adj : V → V → Prop) (InC : V → Prop) (a b c : V)
    (no_anchor_common : ∀ w, InC w →
      ¬ (Adj a w ∧ Adj b w ∧ Adj c w))
    (tripleCommon : ∃ w, Adj a w ∧ Adj b w ∧ Adj c w) :
    ∃ w, ¬ InC w ∧ Adj a w ∧ Adj b w ∧ Adj c w := by
  rcases tripleCommon with ⟨w, ha, hb, hc⟩
  refine ⟨w, ?_, ha, hb, hc⟩
  intro hw
  exact no_anchor_common w hw ⟨ha, hb, hc⟩

end Order26CommonNeighbor56

#print axioms Order26CommonNeighbor56.common_neighborhood_dominates
#print axioms Order26CommonNeighbor56.zero_pair_zero_triple_give_complement_services
#print axioms Order26CommonNeighbor56.triple_witness_outside_anchors
