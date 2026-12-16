import Std

/-!
Abstract supporting lemmas for the clique-fiber step in
two-edge-orbit-connectivity. These do not assert the graph theorem.

`actV` and `actW` may be genuine group actions, but the result needs only
the displayed equivariance and transitivity on unordered distinct pairs.
In particular, equivariance may permute fibers; it does not fix their labels.
-/

namespace CliqueFiberRigidity19

universe u v w

def EdgeTransitive {V : Type u} {G : Type w} (actV : G → V → V) : Prop :=
  ∀ x y a b, x ≠ y → a ≠ b →
    ∃ g, (actV g x = a ∧ actV g y = b) ∨ (actV g x = b ∧ actV g y = a)

def Equivariant {V : Type u} {W : Type v} {G : Type w}
    (f : V → W) (actV : G → V → V) (actW : G → W → W) : Prop :=
  ∀ g x, f (actV g x) = actW g (f x)

theorem equivariant_preserves_fibers {V : Type u} {W : Type v} {G : Type w}
    (f : V → W) (actV : G → V → V) (actW : G → W → W)
    (he : Equivariant f actV actW) (g : G) (x y : V) (hxy : f x = f y) :
    f (actV g x) = f (actV g y) := by
  rw [he g x, he g y, hxy]

theorem one_nontrivial_fiber_forces_constant {V : Type u} {W : Type v} {G : Type w}
    (f : V → W) (actV : G → V → V) (actW : G → W → W)
    (ht : EdgeTransitive actV) (he : Equivariant f actV actW)
    (x y : V) (hxy : x ≠ y) (hf : f x = f y) : ∀ a b, f a = f b := by
  classical
  intro a b
  by_cases hab : a = b
  · subst b; rfl
  · obtain ⟨g, hg⟩ := ht x y a b hxy hab
    have hgf := equivariant_preserves_fibers f actV actW he g x y hf
    rcases hg with ⟨hx, hy⟩ | ⟨hx, hy⟩
    · simpa only [hx, hy] using hgf
    · simpa only [hx, hy] using hgf.symm

theorem equivariant_edgeTransitive_rigidity {V : Type u} {W : Type v} {G : Type w}
    (f : V → W) (actV : G → V → V) (actW : G → W → W)
    (ht : EdgeTransitive actV) (he : Equivariant f actV actW) :
    (∀ x y, f x = f y) ∨ (∀ x y, f x = f y → x = y) := by
  classical
  by_cases h : ∃ x y, x ≠ y ∧ f x = f y
  · obtain ⟨x, y, hxy, hf⟩ := h
    exact Or.inl (one_nontrivial_fiber_forces_constant f actV actW ht he x y hxy hf)
  · right
    intro x y hf
    by_cases hxy : x = y
    · exact hxy
    · exact False.elim (h ⟨x, y, hxy, hf⟩)

theorem no_two_fat_fibers {V : Type u} {W : Type v} {G : Type w}
    (f : V → W) (actV : G → V → V) (actW : G → W → W)
    (ht : EdgeTransitive actV) (he : Equivariant f actV actW) :
    ¬ ∃ x₁ x₂ y₁ y₂, x₁ ≠ x₂ ∧ y₁ ≠ y₂ ∧
      f x₁ = f x₂ ∧ f y₁ = f y₂ ∧ f x₁ ≠ f y₁ := by
  rintro ⟨x₁, x₂, y₁, y₂, hx, _, hfx, _, hne⟩
  exact hne (one_nontrivial_fiber_forces_constant f actV actW ht he x₁ x₂ hx hfx x₁ y₁)

/- The counting equations alone imply b ≤ 1.  Positivity of b or d is
essential to conclude b = 1: a=2,b=r=d=0 is otherwise a counterexample. -/
theorem counting_bound (a b r d : Nat) (ha : 2 ≤ a)
    (hab : a*b = d) (hd : d = r+b) (hr : r ≤ a-1) : b ≤ 1 := by
  have hs : a-1+1 = a := by omega
  have hm : (a-1)*b+b = a*b := by
    calc
      _ = (a-1+1)*b := by simp [Nat.add_mul]
      _ = a*b := by rw [hs]
  have hbase : (a-1)*b ≤ a-1 := by omega
  by_cases hb : b ≤ 1
  · exact hb
  · have hh : 2 ≤ b := by omega
    have hp := Nat.mul_le_mul_left (a-1) hh
    omega

theorem counting_equality (a b r d : Nat) (ha : 2 ≤ a) (hb : 0 < b)
    (hab : a*b = d) (hd : d = r+b) (hr : r ≤ a-1) : b = 1 ∧ a = d := by
  have hbound := counting_bound a b r d ha hab hd hr
  have heq : b = 1 := by omega
  constructor
  · exact heq
  · simpa only [heq, Nat.mul_one] using hab

theorem counting_equality_positive_degree (a b r d : Nat)
    (ha : 2 ≤ a) (hpos : 0 < d)
    (hab : a*b = d) (hd : d = r+b) (hr : r ≤ a-1) : b = 1 ∧ a = d := by
  have hb : 0 < b := by
    by_cases hz : b = 0
    · simp [hz] at hab
      omega
    · omega
  exact counting_equality a b r d ha hb hab hd hr

#print axioms equivariant_edgeTransitive_rigidity
#print axioms no_two_fat_fibers
#print axioms counting_bound
#print axioms counting_equality
#print axioms counting_equality_positive_degree

end CliqueFiberRigidity19
