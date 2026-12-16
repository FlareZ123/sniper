import Std

/-! Core algebra and logic of the facet-gluing construction. The geometric
polytope facts (face lattice, edge-parallel criterion and support-vector
parametrization) are supplied in the manuscript. -/
namespace FacetGlue40

-- At a vertex (x,t), a linear relation of the incident supporting rows
-- has intercept sum B = A + T*t.  A is the dot product of the summed
-- horizontal normal with x, and T is the summed vertical normal.
-- Projective flattening replaces the latter by T+c*B.
theorem normalRelation (A T B c t : Rat)
    (hB : B = A + T*t) (hd : 1+c*t ≠ 0) :
    (A = 0 ∧ T = 0) ↔ (A = 0 ∧ T+c*B = 0) := by
  constructor
  · rintro ⟨hA,hT⟩
    grind
  · rintro ⟨hA,hS⟩
    refine ⟨hA, ?_⟩
    have hz : (1+c*t)*T = 0 := by grind
    grind

-- The intersection of the non-seam halfspaces is precisely the union.
theorem unionHalfspaces {X : Type} (P Q L R : X → Prop)
    (neg pos : X → Prop) (cover : ∀ x, neg x ∨ pos x)
    (pdef : ∀ x, P x ↔ L x ∧ neg x)
    (qdef : ∀ x, Q x ↔ R x ∧ pos x)
    (pcross : ∀ x, P x → R x) (qcross : ∀ x, Q x → L x) :
    ∀ x, (L x ∧ R x) ↔ P x ∨ Q x := by
  intro x
  constructor
  · intro h
    rcases cover x with hn | hp
    · exact Or.inl ((pdef x).2 ⟨h.1,hn⟩)
    · exact Or.inr ((qdef x).2 ⟨h.2,hp⟩)
  · intro h
    rcases h with hp | hq
    · exact ⟨((pdef x).1 hp).1,pcross x hp⟩
    · exact ⟨qcross x hq,((qdef x).1 hq).1⟩

-- Product maps separate when the horizontal and vertical projections
-- are independent of the other coordinate (from connected factor graphs).
theorem productSplit {X Y A B : Type} (f : X × Y → A × B) (x₀ : X) (y₀ : Y)
    (hx : ∀ x y y', (f (x,y)).1 = (f (x,y')).1)
    (hy : ∀ x x' y, (f (x,y)).2 = (f (x',y)).2) :
    ∀ x y, f (x,y) = ((f (x,y₀)).1,(f (x₀,y)).2) := by
  intro x y
  exact Prod.ext (hx x y y₀) (hy x x₀ y)

-- The anchored factor may be determined from its values on a nontrivial
-- facet; the entire second factor is visible on the shared product facet.
theorem anchoredProduct {X Y A B : Type} (f : X × Y → A × B)
    (G : X → Prop) (x₀ : X) (y₀ : Y) (hg : G x₀) (a₀ : A) (b₀ : B)
    (hx : ∀ x y y', (f (x,y)).1 = (f (x,y')).1)
    (hy : ∀ x x' y, (f (x,y)).2 = (f (x',y)).2)
    (anchor : (∀ x, G x → (f (x,y₀)).1 = a₀) → ∀ x, (f (x,y₀)).1 = a₀)
    (zero : ∀ x y, G x → f (x,y) = (a₀,b₀)) :
    ∀ x y, f (x,y) = (a₀,b₀) := by
  have ha := anchor (fun x h => congrArg Prod.fst (zero x y₀ h))
  intro x y
  rw [productSplit f x₀ y₀ hx hy x y, ha x]
  have hh : (f (x₀,y)).2 = b₀ := congrArg Prod.snd (zero x₀ y hg)
  rw [hh]

-- Low-dimensional block contributes {2}, {2,3}, or the empty set.
def lowBlock (B : Nat → Prop) (k : Nat) : Prop :=
  (k = 2 ∧ B 2) ∨ (k = 3 ∧ B 3 ∧ B 2)

-- High-dimensional blocks contribute just their own dimensions.
def highBlock (d : Nat) (B : Nat → Prop) (k : Nat) : Prop :=
  4 ≤ k ∧ k < d ∧ B k

theorem exactBadSpectrum (d : Nat) (B : Nat → Prop)
    (h : B 3 → B 2) (k : Nat) (hk : 2 ≤ k ∧ k < d) :
    (lowBlock B k ∨ highBlock d B k) ↔ B k := by
  unfold lowBlock highBlock
  constructor
  · intro hh
    rcases hh with (⟨rfl,hb⟩ | ⟨rfl,hb,_⟩) | ⟨_,_,hb⟩ <;> exact hb
  · intro hb
    by_cases h2 : k = 2
    · exact Or.inl (Or.inl ⟨h2,h2 ▸ hb⟩)
    by_cases h3 : k = 3
    · have hB3 : B 3 := h3 ▸ hb
      exact Or.inl (Or.inr ⟨h3,hB3,h hB3⟩)
    exact Or.inr ⟨by omega,hk.2,hb⟩

-- Even selecting every high block and one low block fits the d ports.
theorem portBudget (d n : Nat) (hd : 4 ≤ d) (hn : n ≤ d-4) : n+1 ≤ d := by omega

#print axioms normalRelation
#print axioms unionHalfspaces
#print axioms productSplit
#print axioms anchoredProduct
#print axioms exactBadSpectrum
#print axioms portBudget
end FacetGlue40
