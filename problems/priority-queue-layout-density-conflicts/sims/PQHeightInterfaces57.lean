import Std

namespace PQHeightInterfaces57

def Edge (e h : Nat → Nat) (u v : Nat) : Prop :=
  u < v ∧ v ≤ e u ∧ h u < h v

-- External interface: among lower-height sources in a preceding anchor block,
-- an attained maximum endpoint is a complete conflict test.
theorem externalMax (e h : Nat → Nat) (P : Nat → Prop) (v M : Nat)
    (before : ∀ u, P u → u < v ∧ h u < h v)
    (bound : ∀ u, P u → e u ≤ M)
    (attain : ∃ u, P u ∧ e u = M) :
    (∃ u, P u ∧ Edge e h u v) ↔ v ≤ M := by
  constructor
  · rintro ⟨u, hu, _, huv, _⟩
    exact Nat.le_trans huv (bound u hu)
  · intro hm
    obtain ⟨u, hu, he⟩ := attain
    obtain ⟨ha, hh⟩ := before u hu
    exact ⟨u, hu, ha, he.symm ▸ hm, hh⟩

-- Internal interface of a permutation-complete block: lower height is
-- automatic, so an attained minimum anchor is a complete conflict test.
theorem internalMin (e h : Nat → Nat) (P : Nat → Prop) (v M : Nat)
    (complete : ∀ u, P u → (Edge e h u v ↔ u < v))
    (bound : ∀ u, P u → M ≤ u)
    (attain : P M) :
    (∃ u, P u ∧ Edge e h u v) ↔ M < v := by
  constructor
  · rintro ⟨u, hu, huv⟩
    exact Nat.lt_of_le_of_lt (bound u hu) ((complete u hu).mp huv)
  · intro hm
    exact ⟨M, attain, (complete M attain).mpr hm⟩

-- A vanished interface has no future effect, and can restart empty.
theorem forget (P Q : Nat → Prop) (e h : Nat → Nat)
    (none : ¬ ∃ u v, P u ∧ Q v ∧ Edge e h u v) :
    ∀ v, Q v → ¬ ∃ u, P u ∧ Edge e h u v := by
  intro v hv contra
  obtain ⟨u, hu, he⟩ := contra
  exact none ⟨u, v, hu, hv, he⟩

-- Lower-to-higher neighbors are a consecutive interval of future anchors.
theorem consecutive (e h : Nat → Nat) (u a b c : Nat)
    (ha : Edge e h u a) (hc : Edge e h u c)
    (hab : a ≤ b) (hbc : b ≤ c) (hb : h u < h b) : Edge e h u b := by
  unfold Edge at *
  omega

-- A missed future anchor between two nonempty source neighborhoods separates
-- the geometric projections, not just their sampled future neighborhoods.
theorem separatedSources (e h : Nat → Nat) (u v a g b : Nat)
    (hu : Edge e h u a) (hv : Edge e h v b)
    (ag : a < g) (gb : g < b)
    (highU : h u < h g) (highV : h v < h g)
    (missU : ¬ Edge e h u g) (missV : ¬ Edge e h v g) :
    e u < v ∧ ¬ Edge e h u v ∧ ¬ Edge e h v u := by
  unfold Edge at *
  omega

-- Restricting to sources that have an actual outgoing edge loses no witness.
theorem sourceFilter (E : Nat → Nat → Prop) (P : Nat → Prop) (v : Nat) :
    (∃ u, P u ∧ E u v) ↔ (∃ u, (P u ∧ ∃ w, E u w) ∧ E u v) := by
  constructor
  · rintro ⟨u, hu, he⟩
    exact ⟨u, ⟨hu, v, he⟩, he⟩
  · rintro ⟨u, ⟨hu, _⟩, he⟩
    exact ⟨u, hu, he⟩

#print axioms externalMax
#print axioms internalMin
#print axioms forget
#print axioms consecutive
#print axioms separatedSources
#print axioms sourceFilter

end PQHeightInterfaces57
