import Std

set_option warningAsError true

namespace CliqueCoreRigidity128

/-- A symmetric zero-diagonal matrix cannot have every column in the
one-dimensional space spanned by the difference of two coordinate vectors.
The kernel-support premises are supplied by the analytic all-q cross-matrix
calculation; this theorem does not assume that the matrix itself vanishes. -/
theorem twoPointKernelRigidity {α : Type} (a b : α)
    (X : α → α → Int)
    (hsymm : ∀ i j, X i j = X j i)
    (hdiag : ∀ i, X i i = 0)
    (houtside : ∀ i j, i ≠ a → i ≠ b → X i j = 0)
    (hsum : ∀ j, X a j + X b j = 0) :
    ∀ i j, X i j = 0 := by
  intro i j
  by_cases hia : i = a
  · subst i
    by_cases hja : j = a
    · subst j
      exact hdiag a
    · by_cases hjb : j = b
      · subst j
        have hba : X b a = 0 := by
          have h := hsum a
          have hd := hdiag a
          omega
        exact (hsymm a b).trans hba
      · exact (hsymm a j).trans (houtside j a hja hjb)
  · by_cases hib : i = b
    · subst i
      have haj : X a j = 0 := by
        by_cases hja : j = a
        · subst j
          exact hdiag a
        · by_cases hjb : j = b
          · subst j
            have hba : X b a = 0 := by
              have h := hsum a
              have hd := hdiag a
              omega
            exact (hsymm a b).trans hba
          · exact (hsymm a j).trans (houtside j a hja hjb)
      have h := hsum j
      omega
    · exact houtside i j hia hib

/-- Exact uniqueness version for two proposed symmetric zero-diagonal core
blocks. The two-point kernel conditions apply to their literal difference. -/
theorem twoPointCoreUniqueness {α : Type} (a b : α)
    (X Y : α → α → Int)
    (hsymmX : ∀ i j, X i j = X j i)
    (hsymmY : ∀ i j, Y i j = Y j i)
    (hdiagX : ∀ i, X i i = 0)
    (hdiagY : ∀ i, Y i i = 0)
    (houtside : ∀ i j, i ≠ a → i ≠ b → X i j - Y i j = 0)
    (hsum : ∀ j, (X a j - Y a j) + (X b j - Y b j) = 0) :
    ∀ i j, X i j = Y i j := by
  have hzero := twoPointKernelRigidity a b (fun i j => X i j - Y i j)
    (by intro i j; rw [hsymmX i j, hsymmY i j])
    (by intro i; rw [hdiagX i, hdiagY i]; decide)
    houtside hsum
  intro i j
  have h := hzero i j
  omega

end CliqueCoreRigidity128

#print axioms CliqueCoreRigidity128.twoPointKernelRigidity
#print axioms CliqueCoreRigidity128.twoPointCoreUniqueness
