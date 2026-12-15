import Std

/-!
Exact graph-semantic bridges used in the order-26 dual-server audit.
No finite-order enumeration or numerical assumptions are hidden here.
-/
namespace Order26CommonNeighbor56

variable {V : Type}

def ComplementAdjacent (Adj : V → V → Prop) (x y : V) : Prop :=
  x ≠ y ∧ ¬ Adj x y

/-- A common open-neighbour set of a pair (p,q) dominates every vertex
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

/-- A zero-common pair and a triple without a common neighbour provide
    opposite-colour neighbours in the complement for every white vertex.
    This is the logical core of the order-26 zero-common-pair reduction. -/
theorem zero_pair_zero_triple_give_complement_services
    (Adj : V → V → Prop) [DecidableRel Adj] (p q a b c w : V)
    (symm : ∀ x y, Adj x y → Adj y x)
    (hw : w ≠ p ∧ w ≠ q ∧ w ≠ a ∧ w ≠ b ∧ w ≠ c)
    (noPairCommon : ¬ (Adj p w ∧ Adj q w))
    (noTripleCommon : ¬ (Adj a w ∧ Adj b w ∧ Adj c w)) :
    (ComplementAdjacent Adj w p ∨ ComplementAdjacent Adj w q) ∧
    (ComplementAdjacent Adj w a ∨ ComplementAdjacent Adj w b ∨
      ComplementAdjacent Adj w c) := by
  constructor
  · by_cases hp : Adj p w
    · right
      refine ⟨hw.2.1, ?_⟩
      intro hq
      exact noPairCommon ⟨hp, symm w q hq⟩
    · left
      exact ⟨hw.1, by
        intro h
        exact hp (symm w p h)⟩
  · by_cases ha : Adj a w
    · by_cases hb : Adj b w
      · right
        right
        refine ⟨hw.2.2.2.2, ?_⟩
        intro hc
        exact noTripleCommon ⟨ha, hb, symm w c hc⟩
      · right
        left
        exact ⟨hw.2.2.2.1, by
          intro h
          exact hb (symm w b h)⟩
    · left
      exact ⟨hw.2.2.1, by
        intro h
        exact ha (symm w a h)⟩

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
