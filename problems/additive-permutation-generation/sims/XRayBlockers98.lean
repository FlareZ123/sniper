import Std
namespace XRayBlockers98

/-! Rows and columns have injective coordinates; the copy coordinate need not
be injective (in particular the central label may have two copies). Actual
matching choices are functions p,q. An alternative edge at i with a different
column has two distinct blockers, both different from i. -/
theorem twoBlockers {R C D : Type} (x : R → Int) (y : C → Int) (z : D → Int)
    (hx : Function.Injective x) (hy : Function.Injective y)
    (p : R → C) (q : R → D)
    (law : ∀ i, x i + y (p i) + z (q i) = 0)
    (i k l : R) (j : C) (d : D)
    (alt : x i + y j + z d = 0)
    (different : j ≠ p i) (colOwner : p k = j) (copyOwner : q l = d) :
    k ≠ i ∧ l ≠ i ∧ k ≠ l := by
  refine ⟨?_, ?_, ?_⟩
  · intro h
    subst k
    exact different colOwner.symm
  · intro h
    subst l
    have hi := law i
    rw [copyOwner] at hi
    have hcol : y j = y (p i) := by omega
    exact different (hy hcol)
  · intro h
    subst l
    have hk := law k
    rw [colOwner, copyOwner] at hk
    have hrow : x i = x k := by omega
    have hik := hx hrow
    subst k
    exact different colOwner.symm

-- At a fixed row, fixing the actual copy determines the column, even if
-- there are other copies with the same coordinate.
theorem actualCopyForcesColumn {R C D : Type} (x : R → Int) (y : C → Int) (z : D → Int)
    (hy : Function.Injective y) (p : R → C) (q : R → D)
    (law : ∀ i, x i + y (p i) + z (q i) = 0)
    (i : R) (j : C) (d : D) (alt : x i + y j + z d = 0)
    (same : d = q i) : j = p i := by
  rw [same] at alt
  apply hy
  have h := law i
  omega

-- The literal even-order central profile has support n-1 labels, one of
-- them doubled. The antidiagonal sum labels are 0..2*n-2 in zero-based
-- coordinates, with n/2 left and right zeros.
def evenProfile (r s : Nat) : Nat :=
  if r ≤ s ∧ s ≤ 3*r-2 then if s = 2*r-1 then 2 else 1 else 0

theorem centerDouble (r : Nat) (hr : 0 < r) : evenProfile r (2*r-1) = 2 := by
  unfold evenProfile
  split
  · simp
  · rename_i h
    exfalso
    apply h
    omega

theorem outsideZero (r s : Nat) (h : s < r ∨ 3*r-2 < s) : evenProfile r s = 0 := by
  unfold evenProfile
  split
  · rename_i hs
    omega
  · rfl

theorem noncenterOne (r s : Nat) (h : r ≤ s ∧ s ≤ 3*r-2) (hc : s ≠ 2*r-1) : evenProfile r s = 1 := by
  simp [evenProfile,h,hc]

#print axioms twoBlockers
#print axioms actualCopyForcesColumn
#print axioms centerDouble
#print axioms outsideZero
#print axioms noncenterOne
end XRayBlockers98
