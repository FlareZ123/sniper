universe u

/--
If γ is injective and φ moves at least one point, while φ fixes
the γ-translate of every point it moves, then φ cannot commute with γ.
This is the support-separation obstruction used for finite deck actions.
-/
theorem no_commute_of_support_separation
    {α : Type u} (γ φ : α → α)
    (hinj : Function.Injective γ)
    (hsep : ∀ x, φ x ≠ x → φ (γ x) = γ x)
    (hnontrivial : ∃ x, φ x ≠ x) :
    ¬ (∀ x, φ (γ x) = γ (φ x)) := by
  intro hcomm
  obtain ⟨x, hx⟩ := hnontrivial
  have hEq : γ (φ x) = γ x := by
    calc
      γ (φ x) = φ (γ x) := (hcomm x).symm
      _ = γ x := hsep x hx
  have hfix : φ x = x := hinj hEq
  exact hx hfix

/--
The conjugate φ ∘ γ ∘ φ⁻¹ cannot equal γ under the same support
separation hypothesis. hleftInv is the inverse law needed here.
-/
theorem conjugate_not_equal_of_support_separation
    {α : Type u} (γ φ ψ : α → α)
    (hinj : Function.Injective γ)
    (hsep : ∀ x, φ x ≠ x → φ (γ x) = γ x)
    (hnontrivial : ∃ x, φ x ≠ x)
    (hleftInv : ∀ x, ψ (φ x) = x) :
    ¬ (∀ x, φ (γ (ψ x)) = γ x) := by
  intro hconj
  apply no_commute_of_support_separation γ φ hinj hsep hnontrivial
  intro x
  have hx := hconj (φ x)
  rw [hleftInv x] at hx
  exact hx

#print axioms no_commute_of_support_separation
#print axioms conjugate_not_equal_of_support_separation
