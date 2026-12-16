import Init

set_option autoImplicit false
set_option warningAsError true

namespace ChainFiniteness91

def FiniteBelow {A : Type} (le : A → A → Prop) (x : A) : Prop :=
  ∃ xs : List A, ∀ y, le y x ↔ y ∈ xs

/-- A nonempty total order in which every nonempty subset has a first and
    last element is finite. No infinite recursion is needed: take the last
    point whose initial segment is finite, then use its successor. The
    excluded-middle instance for order is explicit, not Classical.choice. -/
theorem finiteChain {A : Type} (le : A → A → Prop)
    (refl : ∀ a, le a a)
    (antisymm : ∀ a b, le a b → le b a → a = b)
    (trans : ∀ a b c, le a b → le b c → le a c)
    (total : ∀ a b, le a b ∨ le b a)
    (emOrder : ∀ a b, le a b ∨ ¬ le a b)
    (nonempty : ∃ _x : A, True)
    (extrema : ∀ S : A → Prop, (∃ x, S x) →
      (∃ m, S m ∧ ∀ x, S x → le m x) ∧
      (∃ M, S M ∧ ∀ x, S x → le x M)) :
    ∃ xs : List A, ∀ x : A, x ∈ xs := by
  obtain ⟨m, _, hmin⟩ := (extrema (fun _ => True) nonempty).1
  have hm : FiniteBelow le m := by
    refine ⟨[m], ?_⟩
    intro y
    constructor
    · intro hy
      have hyEq : y = m := antisymm y m hy (hmin y trivial)
      simp [hyEq]
    · intro hy
      have hyEq : y = m := List.mem_singleton.mp hy
      rw [hyEq]
      exact refl m
  obtain ⟨c, hc, hmax⟩ := (extrema (FiniteBelow le) ⟨m, hm⟩).2
  obtain ⟨xs, hxs⟩ := hc
  refine ⟨xs, ?_⟩
  intro x
  apply (hxs x).1
  rcases emOrder x c with hxc | hxc
  · exact hxc
  · obtain ⟨d, hd, hdmin⟩ := (extrema (fun y => ¬ le y c) ⟨x, hxc⟩).1
    have hcd : le c d := by
      rcases total c d with h | h
      · exact h
      · exact False.elim (hd h)
    have hdfin : FiniteBelow le d := by
      refine ⟨d :: xs, ?_⟩
      intro y
      simp only [List.mem_cons]
      constructor
      · intro hyd
        rcases emOrder y c with hyc | hyc
        · exact Or.inr ((hxs y).1 hyc)
        · exact Or.inl (antisymm y d hyd (hdmin y hyc))
      · intro hy
        rcases hy with hyd | hy
        · rw [hyd]
          exact refl d
        · exact trans y c d ((hxs y).2 hy) hcd
    exact False.elim (hd (hmax d hdfin))

#print axioms finiteChain

end ChainFiniteness91
