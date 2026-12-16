import Std

namespace SingletonCapacity109

/-- An abstract edge family in which every two edges share an endpoint. -/
def Intersects {V : Type} (P : V → V → Prop) : Prop :=
  ∀ a b c d, P a b → P c d → a = c ∨ a = d ∨ b = c ∨ b = d

/-- The three edges of a triangle exhaust a loopless intersecting edge family. -/
theorem triangle_exhausts {V : Type} (P : V → V → Prop)
    (inter : Intersects P) (a b c x y : V)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (pab : P a b) (pac : P a c) (pbc : P b c) (pxy : P x y) :
    (x = a ∨ x = b ∨ x = c) ∧ (y = a ∨ y = b ∨ y = c) := by
  have h1 := inter a b x y pab pxy
  have h2 := inter a c x y pac pxy
  have h3 := inter b c x y pbc pxy
  grind

/-- Any two nonempty pairwise-intersecting open traces cannot include a
    singleton, provided the singleton label is itself an indexed vertex. -/
theorem no_singleton_trace {V : Type} (E : V → V → Prop)
    (L : V → Prop) (hloop : ∀ v, ¬ E v v)
    (hit : ∀ v w, ∃ z, L z ∧ E v z ∧ E w z)
    (v : V) : ¬ ∃ x, ∀ z, (L z ∧ E v z) ↔ z = x := by
  rintro ⟨x, hx⟩
  obtain ⟨z, hz, hvz, hxz⟩ := hit v x
  have e : z = x := (hx z).mp ⟨hz, hvz⟩
  exact hloop x (e ▸ hxz)

/-- If no pair has unique common neighbor z, then deleting z from an
    open neighborhood retains a common neighbor for every other vertex. -/
theorem low_neighbour_deletion {V : Type} (E : V → V → Prop)
    (v z : V)
    (hnot : ∀ w, w ≠ v → ¬ (∀ t, E v t ∧ E w t → t = z)) :
    ∀ w, w ≠ v → ∃ t, E v t ∧ E w t ∧ t ≠ z := by
  intro w hw
  classical
  by_cases hn : ∃ t, E v t ∧ E w t ∧ t ≠ z
  · exact hn
  · exfalso
    apply hnot w hw
    intro t ht
    by_cases htz : t = z
    · exact htz
    · exact False.elim (hn ⟨t, ht.1, ht.2, htz⟩)

/-- Arithmetic of the triangle and nonadjacent extra-partner capacity. -/
theorem two_exterior_partners (q j a b : Nat)
    (ha : q ≤ a+1) (hb : q ≤ b+1) (hj : a+b+2 ≤ j) : 2*q ≤ j := by omega

theorem special_all_low (q j : Nat) (hq : 3 ≤ q)
    (h : 2*q ≤ j ∨ q+3 ≤ j) : q+3 ≤ j := by omega

theorem adjacent_weak_excluded (d q a : Nat) (h : a=d+q) : d+(q+1)-1=a := by omega

theorem exterior_weak_budget (d q a : Nat) (hd : 1 ≤ d) (h : a=d+q) : d-1+q+1=a := by omega

theorem exterior_strong_budget (d q a : Nat) (hd : 1 ≤ d) (h : a=d+q) : d-1+(q+1)=a := by omega

end SingletonCapacity109
