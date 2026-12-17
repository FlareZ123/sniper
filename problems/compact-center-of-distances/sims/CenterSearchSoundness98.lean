import Std

namespace CenterSearchSoundness98

/-- A distance is central for a set when every point has a neighbour
at exactly that distance. -/
def CentralAt (S : Int → Prop) (t : Int) : Prop :=
  ∀ x, S x → (S (x - t) ∨ S (x + t))

/-- If a selected point still lacks both neighbours at a required distance,
any exact extension must add one of those two neighbours. -/
theorem required_neighbour_is_new
    {K T : Int → Prop} {x t : Int}
    (hsub : ∀ y, K y → T y)
    (hx : K x)
    (hmiss : ¬ K (x - t) ∧ ¬ K (x + t))
    (hcentral : CentralAt T t) :
    (T (x - t) ∧ ¬ K (x - t)) ∨ (T (x + t) ∧ ¬ K (x + t)) := by
  have h := hcentral x (hsub x hx)
  rcases h with hm | hp
  · exact Or.inl ⟨hm, hmiss.1⟩
  · exact Or.inr ⟨hp, hmiss.2⟩

/-- If a partial set already makes t central, an exact extension that
excludes t must add a point with neither t-neighbour in the partial set.
This is the soundness fact behind the search's monotone noncentrality branch. -/
theorem new_blocker_required
    {K T : Int → Prop} {t : Int}
    (hsub : ∀ y, K y → T y)
    (hcentralK : CentralAt K t)
    (hnotcentralT : ¬ CentralAt T t) :
    ∃ x, T x ∧ ¬ K x ∧ ¬ K (x - t) ∧ ¬ K (x + t) := by
  apply Classical.byContradiction
  intro h
  have hcover : ∀ x, T x → K x ∨ K (x - t) ∨ K (x + t) := by
    intro x hxT
    by_cases hxK : K x
    · exact Or.inl hxK
    · by_cases hm : K (x - t)
      · exact Or.inr (Or.inl hm)
      · by_cases hp : K (x + t)
        · exact Or.inr (Or.inr hp)
        · exact False.elim (h ⟨x, hxT, hxK, hm, hp⟩)
  apply hnotcentralT
  intro x hxT
  rcases hcover x hxT with hxK | hleft | hright
  · rcases hcentralK x hxK with hleft | hright
    · exact Or.inl (hsub (x - t) hleft)
    · exact Or.inr (hsub (x + t) hright)
  · exact Or.inl (hsub (x - t) hleft)
  · exact Or.inr (hsub (x + t) hright)

/-- An absent fibre/class in a partial set must be supplied by a new point
when the final set is required to meet every class. -/
theorem new_representative_required
    {α β : Type} {K T : α → Prop} {classOf : α → β} {r : β}
    (hT : ∃ x, T x ∧ classOf x = r)
    (hK : ¬ ∃ x, K x ∧ classOf x = r) :
    ∃ x, T x ∧ ¬ K x ∧ classOf x = r := by
  rcases hT with ⟨x, hxT, hxclass⟩
  have hxnotK : ¬ K x := fun hxK => hK ⟨x, hxK, hxclass⟩
  exact ⟨x, hxT, hxnotK, hxclass⟩

end CenterSearchSoundness98

#print axioms CenterSearchSoundness98.required_neighbour_is_new
#print axioms CenterSearchSoundness98.new_blocker_required
#print axioms CenterSearchSoundness98.new_representative_required
