import Std

namespace DirectorPrefixQuotient

structure Site where
  a : Nat
  r : Nat
  h : Int

def Edge (u v : Site) : Prop := u.a < v.a ∧ v.a ≤ u.r ∧ u.h < v.h

/-- The order on any represented grounded-L graph excludes alternating induced matching edges. -/
theorem crossing_forces_cross_edge (a b c d : Site)
    (hab : a.a < b.a) (hbc : b.a < c.a) (hcd : c.a < d.a)
    (hac : Edge a c) (hbd : Edge b d) : Edge a b ∨ Edge b c := by
  rcases hac with ⟨_, hrac, hhac⟩
  rcases hbd with ⟨_, hrbd, hhbd⟩
  by_cases h : a.h < b.h
  · exact Or.inl ⟨hab, by omega, h⟩
  · exact Or.inr ⟨hbc, by omega, by omega⟩

def left (m i : Nat) : Site := ⟨i, 2*m-1-i, -2*(i:Int)⟩
def right (m i : Nat) : Site := ⟨2*m-1-i, 2*m-1-i, -2*(i:Int)+1⟩

theorem left_before_right (m i j : Nat) (hi : i < m) (hj : j < m) :
    (left m i).a < (right m j).a := by
  simp [left, right]
  omega

theorem no_left_left (m i j : Nat) : ¬ Edge (left m i) (left m j) := by
  simp [Edge, left]
  omega

theorem no_right_outgoing (m i : Nat) (s : Site) : ¬ Edge (right m i) s := by
  simp [Edge, right]
  omega

theorem nested_matching_exact (m i j : Nat) (_hi : i < m) (hj : j < m) :
    Edge (left m i) (right m j) ↔ i = j := by
  simp [Edge, left, right]
  omega

/-- Fooling set at a word cut: any two-sided factorization of equality
    must assign distinct witness states to distinct words. -/
theorem equality_cut_injective {W S : Type} (p : W → S → Prop) (q : S → W → Prop)
    (state : W → S) (hp : ∀ w, p w (state w)) (hq : ∀ w, q (state w) w)
    (sound : ∀ w v s, p w s → q s v → w = v) : Function.Injective state := by
  intro w v eq
  apply sound w v (state w) (hp w)
  rw [eq]
  exact hq v

/-- A common-list hub below every suffix site is adjacent to every suffix site. -/
theorem hub_adjacent (hub s : Site) (ha : hub.a < s.a) (hr : s.a ≤ hub.r)
    (hh : hub.h < s.h) : Edge hub s := ⟨ha, hr, hh⟩

/-- Binary prefix/suffix compatibility at a nested matching cut. -/
theorem binary_complement_exact {I : Type} (x y : I → Bool) :
    (∀ i, x i ≠ ! y i) ↔ x = y := by
  constructor
  · intro h
    funext i
    specialize h i
    cases hx : x i <;> cases hy : y i <;> simp_all
  · intro h i
    rw [h]
    cases y i <;> decide

/-- The nonempty complete bipartite Boolean-list graph has exactly the two
    side-constant opposite orientations. -/
theorem bipartite_two_orientations {L R : Type} (l0 : L) (r0 : R)
    (f : L → Bool) (g : R → Bool) (h : ∀ l r, f l ≠ g r) :
    (∀ l, f l = f l0) ∧ (∀ r, g r = ! f l0) := by
  have hr : ∀ r, g r = ! f l0 := by
    intro r
    have hh := h l0 r
    cases hf : f l0 <;> cases hg : g r <;> simp_all
  refine ⟨?_, hr⟩
  intro l
  have hh := h l r0
  rw [hr r0] at hh
  cases hf : f l0 <;> cases hl : f l <;> simp_all

#print axioms crossing_forces_cross_edge
#print axioms left_before_right
#print axioms no_left_left
#print axioms no_right_outgoing
#print axioms nested_matching_exact
#print axioms equality_cut_injective
#print axioms hub_adjacent
#print axioms binary_complement_exact
#print axioms bipartite_two_orientations
end DirectorPrefixQuotient
