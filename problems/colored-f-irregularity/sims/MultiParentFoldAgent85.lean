import Std

/-! Core list and functional-neighbor lemmas for multi-parent quotient-seed
    extensions. These do not formalize the whole infinite-family construction. -/
namespace MultiParentFoldAgent85

theorem reverseSubsetOfEqualLength {α : Type} [DecidableEq α]
    {xs ys : List α} (hn : xs.Nodup) (hsub : xs ⊆ ys)
    (hlen : xs.length = ys.length) : ys ⊆ xs := by
  intro a ha
  by_cases hm : a ∈ xs
  · exact hm
  · exfalso
    have hs : xs ⊆ ys.erase a := by
      intro b hb
      have hne : b ≠ a := by
        intro e
        subst b
        exact hm hb
      exact (List.mem_erase_of_ne hne).2 (hsub hb)
    have hl := hn.length_le_of_subset hs
    rw [List.length_erase_of_mem ha] at hl
    have hp : 0 < ys.length := List.length_pos_of_mem ha
    omega

theorem commonPreimageOfEqualPredecessorSets
    {α β : Type} [DecidableEq β] (σ : α → β)
    (hinj : ∀ a b, σ a = σ b → a = b)
    {xs ys : List α} {target : List β} {p : β}
    (hxnd : (xs.map σ).Nodup) (hynd : (ys.map σ).Nodup)
    (hxs : xs.map σ ⊆ target) (hys : ys.map σ ⊆ target)
    (hxl : (xs.map σ).length = target.length)
    (hyl : (ys.map σ).length = target.length)
    (hp : p ∈ target) : ∃ u, u ∈ xs ∧ u ∈ ys ∧ σ u = p := by
  have hpx : p ∈ xs.map σ := reverseSubsetOfEqualLength hxnd hxs hxl hp
  have hpy : p ∈ ys.map σ := reverseSubsetOfEqualLength hynd hys hyl hp
  obtain ⟨u, hu, hue⟩ := List.mem_map.mp hpx
  obtain ⟨v, hv, hve⟩ := List.mem_map.mp hpy
  have huv : u = v := hinj u v (hue.trans hve.symm)
  exact ⟨u, hu, huv.symm ▸ hv, hue⟩

theorem functionalFoldImpossible {V H : Type}
    (embed : V → H) (project : H → V)
    (hinj : ∀ a b, embed a = embed b → a = b)
    (adjF : V → V → Prop) (adjH : H → H → Prop)
    (hpres : ∀ a b, adjF a b → adjH (embed a) (embed b))
    {u x y p v : V} (hne : x ≠ y)
    (hux : adjF u x) (huy : adjF u y)
    (hup : project (embed u) = p)
    (hxv : project (embed x) = v) (hyv : project (embed y) = v)
    (hfun : ∀ a b c, project a = p → project b = v →
      project c = v → adjH a b → adjH a c → b = c) : False := by
  apply hne
  apply hinj
  exact hfun (embed u) (embed x) (embed y) hup hxv hyv (hpres u x hux) (hpres u y huy)

#print axioms reverseSubsetOfEqualLength
#print axioms commonPreimageOfEqualPredecessorSets
#print axioms functionalFoldImpossible
end MultiParentFoldAgent85
