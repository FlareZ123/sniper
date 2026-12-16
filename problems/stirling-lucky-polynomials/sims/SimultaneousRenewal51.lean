import Std

namespace SimultaneousRenewal51

/-- Pending cut j is the smallest positive cut; a surviving pure nonbirth
    must have color at least j. Its selected colors are exactly j. -/
theorem selected_is_tracked_color (j k h : Nat) (hj : h+1=j)
    (hnonbirth : h<k) : k≤j ↔ k=j := by omega

theorem marked_start_separated (a b c d : Nat) (_hab : a≤b)
    (hbc : b<c) (_hcd : c≤d) : ∀ x, a≤x ∧ x≤b → ¬(c≤x ∧ x≤d) := by
  intro x hx hy
  omega

/-- A component's pure bad nodes are charged twice to pure nonroots and
    once to crossing nonroots, according to its root type. -/
theorem pure_component_charge (p q : Nat) (rootPure : Bool)
    (hnontrivial : 2≤p+q)
    (hroot : if rootPure then 1≤p else 1≤q) :
    p ≤ 2*(p-(if rootPure then 1 else 0))+(q-(if rootPure then 0 else 1)) := by
  cases rootPure <;> simp at * <;> omega

/-- Relabeling inside a color leaves the full chronological type pattern
    unchanged (type may itself be an ordered pair of endpoint colors). -/
theorem type_comp (color : Nat → Nat × Nat) (f : Nat → Nat)
    (h : ∀ x, color (f x)=color x) : color ∘ f = color := by
  funext x
  exact h x

theorem type_composition (color : Nat → Nat × Nat) (f g : Nat → Nat)
    (hf : ∀ x, color (f x)=color x) (hg : ∀ x, color (g x)=color x) :
    ∀ x, color (f (g x))=color x := by
  intro x
  rw [hf,hg]

/-- Two permutations supported in disjoint invariant label sets commute. -/
theorem disjoint_commute (f g : Nat → Nat) (A B : Nat → Prop)
    (hdisj : ∀ x, A x → ¬ B x)
    (hf : ∀ x, ¬ A x → f x=x) (hg : ∀ x, ¬ B x → g x=x)
    (hfa : ∀ x, A x → A (f x)) (hgb : ∀ x, B x → B (g x)) :
    ∀ x, f (g x)=g (f x) := by
  intro x
  by_cases ha : A x
  · rw [hg x (hdisj x ha), hg (f x) (hdisj (f x) (hfa x ha))]
  · by_cases hb : B x
    · have hga : ¬ A (g x) := fun h => hdisj (g x) h (hgb x hb)
      rw [hf x ha, hf (g x) hga]
    · rw [hf x ha, hg x hb, hf x ha]

/-- The restriction to each disjoint support recovers its own choice. -/
theorem restriction_recovers (f g : Nat → Nat) (A B : Nat → Prop)
    (hdisj : ∀ x, A x → ¬ B x) (hg : ∀ x, ¬ B x → g x=x) :
    ∀ x, A x → f (g x)=f x := by
  intro x hx
  rw [hg x (hdisj x hx)]

-- Endpoint-count bound for a surviving pure return at cut j.
theorem mark_balanced (up down t : Nat) (hreturn : up+1=down)
    (hsteps : up+down=t) : 2*(up+1)=t+1 := by omega

end SimultaneousRenewal51

#print axioms SimultaneousRenewal51.selected_is_tracked_color
#print axioms SimultaneousRenewal51.marked_start_separated
#print axioms SimultaneousRenewal51.pure_component_charge
#print axioms SimultaneousRenewal51.type_comp
#print axioms SimultaneousRenewal51.type_composition
#print axioms SimultaneousRenewal51.disjoint_commute
#print axioms SimultaneousRenewal51.restriction_recovers
#print axioms SimultaneousRenewal51.mark_balanced
