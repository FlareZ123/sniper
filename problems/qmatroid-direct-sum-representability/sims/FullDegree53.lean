import Std

/-! Scoped algebraic core of the full-degree ternary mixed endpoint census.
No external oracle. The geometric progression normal form, rank-nullity,
finite-field orbit coverage, and the large C++ enumeration remain separate
mathematical and reproducibility obligations. -/
namespace FullDegree53
open Lean.Grind

theorem slope_det {K : Type} [Field K] (x y z w : K) (hx : x ≠ 0) :
    x*w-y*z = x*(w-(y/x)*z) := by grind

-- A nonzero scalar maps the translated forbidden set bijectively.
theorem affine_forbidden {K : Type} [Field K] (W : K → Prop)
    (l s y : K) (hl : l ≠ 0) :
    W (l*(y-s)) ↔ ∃ w, W w ∧ y=s+l⁻¹*w := by
  constructor
  · intro h
    refine ⟨l*(y-s), h, ?_⟩
    grind
  · rintro ⟨w, hw, hy⟩
    have he : l*(y-s)=w := by grind
    rw [he]
    exact hw

-- The nonzero projective combinations of two ternary coordinates are
-- represented by (1,0), (0,1), (1,1), (1,-1).
theorem four_ternary_forms {K : Type} [Field K] (W : K → Prop)
    (hneg : ∀ a, W a ↔ W (-a)) (h10 : (1:K) ≠ 0) (r h : K) :
    (∃ a b : K, (a=0 ∨ a=1 ∨ a= -1) ∧ (b=0 ∨ b=1 ∨ b= -1) ∧
      (a ≠ 0 ∨ b ≠ 0) ∧ W (a*h+b*(r*h))) ↔
    (W h ∨ W (r*h) ∨ W ((1+r)*h) ∨ W ((1-r)*h)) := by
  constructor
  · rintro ⟨a,b,ha,hb,hn,hw⟩
    rcases ha with ha|ha|ha <;> rcases hb with hb|hb|hb <;> subst a <;> subst b <;>
      have hh := (hneg _).mp hw <;> grind
  · intro hgood
    rcases hgood with h0|h1|h2|h3
    · refine ⟨1,0,Or.inr (Or.inl rfl),Or.inl rfl,Or.inl h10,?_⟩
      have he : (1:K)*h+0*(r*h)=h := by grind
      rw [he]; exact h0
    · refine ⟨0,1,Or.inl rfl,Or.inr (Or.inl rfl),Or.inr h10,?_⟩
      have he : (0:K)*h+1*(r*h)=r*h := by grind
      rw [he]; exact h1
    · refine ⟨1,1,Or.inr (Or.inl rfl),Or.inr (Or.inl rfl),Or.inl h10,?_⟩
      have he : (1:K)*h+1*(r*h)=(1+r)*h := by grind
      rw [he]; exact h2
    · refine ⟨1,-1,Or.inr (Or.inl rfl),Or.inr (Or.inr rfl),Or.inl h10,?_⟩
      have he : (1:K)*h+(-1)*(r*h)=(1-r)*h := by grind
      rw [he]; exact h3

-- At one candidate bit, the optimized deletion is exactly the
-- complement of the union of the four pairs of annihilator tests.
theorem mask_union (b a0 d0 a1 d1 a2 d2 a3 d3 : Bool) :
    (b && !((a0 && d0) || (a1 && d1) || (a2 && d2) || (a3 && d3))) = true ↔
    b = true ∧ (a0 = false ∨ d0 = false) ∧ (a1 = false ∨ d1 = false) ∧
      (a2 = false ∨ d2 = false) ∧ (a3 = false ∨ d3 = false) := by
  decide +revert

-- Two independent new columns increase the old rank by two.
-- The linear-algebra proof supplies rank≤old+2 and rank≥old+2.
theorem extension_rank {old new : Nat} (h1 : old+2 ≤ new) (h2 : new ≤ old+2) :
    new=old+2 := by omega

theorem ternary_counts :
    (3^8 : Nat) = 6561 ∧ 3^8-3^4 = 6480 ∧
    (3^3-1)/2=13 ∧ (3^4-1)/2=40 ∧ (3^5-1)/2=121 ∧
    38*6561^3=10732322386278 := by decide

#print axioms slope_det
#print axioms affine_forbidden
#print axioms four_ternary_forms
#print axioms mask_union
#print axioms extension_rank
#print axioms ternary_counts
end FullDegree53
