import Std.Tactic

namespace AnchorSectorRigidity

/-- If every choice of directions has some forcing incidence, one anchor
    has incidences in both directions. -/
theorem commonAnchor {ι : Type} (below above : ι → Prop)
    (covers : ∀ s : ι → Bool,
      ∃ i, (s i = true ∧ below i) ∨ (s i = false ∧ above i)) :
    ∃ i, below i ∧ above i := by
  classical
  apply Classical.byContradiction
  intro h
  let s : ι → Bool := fun i => if below i then false else true
  obtain ⟨i, hi⟩ := covers s
  rcases hi with ⟨ht, hb⟩ | ⟨hf, ha⟩
  · simp [s, hb] at ht
  · by_cases hb : below i
    · exact h ⟨i, hb, ha⟩
    · simp [s, hb] at hf

/-- A common anchor plus absence of cross-direction incidences implies
    that no other anchor is incident in either direction. -/
theorem uniqueAnchor {ι : Type} (below above : ι → Prop) (i : ι)
    (hbi : below i) (hai : above i)
    (noCross : ∀ x y, below x → above y → x = y) :
    ∀ j, (below j ∨ above j) → j = i := by
  intro j hj
  rcases hj with hb | ha
  · exact noCross j i hb hai
  · exact (noCross i j hbi ha).symm

/-- A chain of length two touching only its two distinct assigned anchors
    must have an attached endpoint if some anchor sees both directions. -/
theorem twoPointCommonAnchor {ι : Type} (bp ap bq aq : ι → Prop)
    (i j : ι) (hne : i ≠ j)
    (hp : ∀ h, (bp h ∨ ap h) → h = i)
    (hq : ∀ h, (bq h ∨ aq h) → h = j)
    (hcommon : ∃ h, (bp h ∨ bq h) ∧ (ap h ∨ aq h)) :
    (bp i ∧ ap i) ∨ (bq j ∧ aq j) := by
  obtain ⟨h, hb, ha⟩ := hcommon
  rcases hb with hb | hb <;> rcases ha with ha | ha
  · have hh := hp h (Or.inl hb)
    subst h
    exact Or.inl ⟨hb, ha⟩
  · exact False.elim (hne ((hp h (Or.inl hb)).symm.trans (hq h (Or.inr ha))))
  · exact False.elim (hne ((hp h (Or.inr ha)).symm.trans (hq h (Or.inl hb))))
  · have hh := hq h (Or.inl hb)
    subst h
    exact Or.inr ⟨hb, ha⟩

/-- On a label of length N-1 every residue is represented by a single cut. -/
theorem uniqueShortCut (N a b : Nat) (ha : a < N) (hb : b < N)
    (h : a % N = b % N) : a = b := by
  simpa [Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] using h

#print axioms commonAnchor
#print axioms uniqueAnchor
#print axioms twoPointCommonAnchor
#print axioms uniqueShortCut
end AnchorSectorRigidity
