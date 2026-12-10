import Lean

/- Discrete multiplicity core of the grouped-CRT primitive-cross theorem.
   Analytic Fourier, modular reduction, product, and grid bridges are in
   the accompanying manuscript, not asserted as formalized here. -/
namespace GroupedModular8

set_option autoImplicit false

theorem rectangular_count {A B C : Type} (F : B → C → Nat)
    (G : A → C → Nat) (H : A → B → Nat) (c : C)
    (hs : ∀ a b, F b c + G a c + H a b = 2)
    (a a' : A) (b b' : B) :
    H a b + H a' b' = H a b' + H a' b := by
  have h1 := hs a b
  have h2 := hs a' b'
  have h3 := hs a b'
  have h4 := hs a' b
  omega

theorem binary_rectangle_one_axis {A B : Type} (H : A → B → Nat)
    (a0 : A) (b0 : B) (hbin : ∀ a b, H a b ≤ 1)
    (hrect : ∀ a b, H a b + H a0 b0 = H a b0 + H a0 b) :
    (∀ a b, H a b = H a b0) ∨ (∀ a b, H a b = H a0 b) := by
  classical
  by_cases h : ∀ a, H a b0 = H a0 b0
  · right
    intro a b
    have hr := hrect a b
    have ha := h a
    omega
  · left
    obtain ⟨a1, ha1⟩ := Classical.not_forall.mp h
    have hc : ∀ b, H a0 b = H a0 b0 := by
      intro b
      have hr := hrect a1 b
      have h1 := hbin a1 b
      have h2 := hbin a1 b0
      have h3 := hbin a0 b
      have h4 := hbin a0 b0
      omega
    intro a b
    have hr := hrect a b
    have hb := hc b
    omega

theorem independent_first_count {A B C : Type} (F : B → C → Nat)
    (G : A → C → Nat) (H : A → Nat) (a : A)
    (hs : ∀ b c, F b c + G a c + H a = 2) (b b' : B) (c : C) :
    F b c = F b' c := by
  have h1 := hs b c
  have h2 := hs b' c
  omega

theorem rectangular_zeros_origin {A B : Type} (F : B → Nat) (G : A → Nat)
    (a0 : A) (b0 : B) (a1 : A) (b1 : B)
    (hf : F b1 = 0) (hg : G a1 = 0)
    (h : ∀ a b, a ≠ a0 ∨ b ≠ b0 → 1 ≤ F b + G a) :
    a1 = a0 ∧ b1 = b0 ∧ (∀ b, F b = 0 → b = b0) ∧
      (∀ a, G a = 0 → a = a0) := by
  classical
  have ha : a1 = a0 := by
    apply Classical.byContradiction
    intro hn
    have hh := h a1 b1 (Or.inl hn)
    omega
  have hb : b1 = b0 := by
    apply Classical.byContradiction
    intro hn
    have hh := h a1 b1 (Or.inr hn)
    omega
  refine ⟨ha,hb,?_,?_⟩
  · intro b hz
    apply Classical.byContradiction
    intro hn
    have hh := h a1 b (Or.inr hn)
    omega
  · intro a hz
    apply Classical.byContradiction
    intro hn
    have hh := h a b1 (Or.inl hn)
    omega

theorem rectangular_two_one_origin {A B : Type} (F : B → Nat) (H : A → Nat)
    (a0 : A) (b0 : B) (a1 : A) (b1 : B)
    (hf : F b1 = 2) (hh : H a1 = 1)
    (h : ∀ a b, a ≠ a0 ∨ b ≠ b0 → F b + H a ≤ 2) :
    a1 = a0 ∧ b1 = b0 ∧ (∀ a, a ≠ a0 → H a = 0 ∨ 2 ≤ H a) := by
  classical
  have ha : a1 = a0 := by
    apply Classical.byContradiction
    intro hn
    have ht := h a1 b1 (Or.inl hn)
    omega
  have hb : b1 = b0 := by
    apply Classical.byContradiction
    intro hn
    have ht := h a1 b1 (Or.inr hn)
    omega
  refine ⟨ha,hb,?_⟩
  intro a hn
  have ht := h a b1 (Or.inl hn)
  omega

theorem binary_nonconstant_zero {A : Type} (F : A → Nat)
    (hb : ∀ a, F a ≤ 1) (hn : ¬ ∀ a, F a = 1) : ∃ a, F a = 0 := by
  classical
  obtain ⟨a, ha⟩ := Classical.not_forall.mp hn
  exact ⟨a, by have h := hb a; omega⟩

theorem multiplicity_bound_from_deficiency (f g h : Nat)
    (hs : f + g + h = 2) (hh : h = 1) : f ≤ 1 := by omega

theorem first_scalar_from_eta_zero (theta eta xi : Nat)
    (hs : theta + eta + xi = 2) (he : eta = 0) (hx : xi = 0) : theta = 2 := by omega

theorem first_deficient_from_eta_zero (theta eta xi : Nat)
    (hs : theta + eta + xi = 2) (he : eta = 0) (hx : xi = 1) : theta = 1 := by omega

#print axioms rectangular_count
#print axioms binary_rectangle_one_axis
#print axioms independent_first_count
#print axioms rectangular_zeros_origin
#print axioms rectangular_two_one_origin
#print axioms binary_nonconstant_zero
#print axioms multiplicity_bound_from_deficiency
#print axioms first_scalar_from_eta_zero
#print axioms first_deficient_from_eta_zero

end GroupedModular8
