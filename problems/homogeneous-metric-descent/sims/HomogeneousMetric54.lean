universe u

/--
If τ is an involution and φ moves at least one point, while φ fixes
the τ-translate of every point it moves, then φ cannot commute with τ.
This is the support-separation obstruction used in the SU(2) example.
-/
theorem no_commute_of_support_separation
    {α : Type u} (τ φ : α → α)
    (hτ : ∀ x, τ (τ x) = x)
    (hsep : ∀ x, φ x ≠ x → φ (τ x) = τ x)
    (hnontrivial : ∃ x, φ x ≠ x) :
    ¬ (∀ x, φ (τ x) = τ (φ x)) := by
  intro hcomm
  obtain ⟨x, hx⟩ := hnontrivial
  have hinj : Function.Injective τ := by
    intro a b hab
    have hh := congrArg τ hab
    rw [hτ a, hτ b] at hh
    exact hh
  have hEq : τ (φ x) = τ x := by
    calc
      τ (φ x) = φ (τ x) := (hcomm x).symm
      _ = τ x := hsep x hx
  have hfix : φ x = x := hinj hEq
  exact hx hfix

/--
The conjugate φ ∘ τ ∘ φ⁻¹ cannot equal τ under the same support
separation hypothesis. hleftInv is the inverse law needed here.
-/
theorem conjugate_not_equal_of_support_separation
    {α : Type u} (τ φ ψ : α → α)
    (hτ : ∀ x, τ (τ x) = x)
    (hsep : ∀ x, φ x ≠ x → φ (τ x) = τ x)
    (hnontrivial : ∃ x, φ x ≠ x)
    (hleftInv : ∀ x, ψ (φ x) = x) :
    ¬ (∀ x, φ (τ (ψ x)) = τ x) := by
  intro hconj
  apply no_commute_of_support_separation τ φ hτ hsep hnontrivial
  intro x
  have hx := hconj (φ x)
  rw [hleftInv x] at hx
  exact hx

#print axioms no_commute_of_support_separation
#print axioms conjugate_not_equal_of_support_separation
