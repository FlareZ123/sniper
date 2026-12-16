import Std

namespace CenteredProjectionPacking

variable {Word I A : Type} [DecidableEq I]

/-- The selected cylinder direction is the center, if present, or a common tag axis. -/
def axis (center : Word → Option I) (tag : I) (x : Word) : I :=
  (center x).getD tag

/-- Replace only the selected free coordinate by an arbitrary alphabet tag. -/
def liftWord (u : Word → I → A) (dir : Word → I) (p : Word × A) (j : I) : A :=
  if j = dir p.1 then p.2 else u p.1 j

/-- Abstract centered separation on the r+2-coordinate projection.
    `external` is (r+1)-projection injectivity for two noncentered words.
    `cross` is the r-match implication for a high center in the projection.
    `distinct` follows from the maximum r+1 pair agreement. -/
theorem centered_separation
    (u : Word → I → A) (center : Word → Option I) (tag : I)
    (external : ∀ x y, x ≠ y → center x = none → center y = none →
      ∃ j, j ≠ tag ∧ u x j ≠ u y j)
    (cross : ∀ x y i j, x ≠ y → center x = some i →
      (∀ k, k ≠ i → k ≠ j → u x k = u y k) →
      center y = some i ∧ u x i = u y i)
    (distinct : ∀ x y, x ≠ y → ∃ j, u x j ≠ u y j) :
    ∀ x y, x ≠ y → ∃ j, j ≠ axis center tag x ∧ j ≠ axis center tag y ∧ u x j ≠ u y j := by
  intro x y hxy
  classical
  apply Classical.byContradiction
  intro hn
  have h : ∀ j, j ≠ axis center tag x → j ≠ axis center tag y → u x j = u y j := by
    intro j hx hy
    apply Classical.byContradiction
    intro hnxy
    exact hn ⟨j,hx,hy,hnxy⟩
  cases hx : center x with
  | none =>
    cases hy : center y with
    | none =>
      obtain ⟨j,hj,hneq⟩ := external x y hxy hx hy
      exact hneq (h j (by simpa [axis,hx] using hj) (by simpa [axis,hy] using hj))
    | some i =>
      have hc := cross y x i tag (Ne.symm hxy) hy (by
        intro j hji hjt
        symm
        exact h j (by simpa [axis,hx] using hjt) (by simpa [axis,hy] using hji))
      simp [hx] at hc
  | some i =>
    have hc := cross x y i (axis center tag y) hxy hx (by
      intro j hji hjy
      exact h j (by simpa [axis,hx] using hji) hjy)
    obtain ⟨hy,hi⟩ := hc
    obtain ⟨j,hneq⟩ := distinct x y hxy
    by_cases hji : j = i
    · subst j; exact hneq hi
    · exact hneq (h j (by simpa [axis,hx] using hji) (by simpa [axis,hy] using hji))

/-- Disjoint cylinders, as an actual injection Word × Alphabet → projected words. -/
theorem cylinder_injective (u : Word → I → A) (dir : Word → I)
    (sep : ∀ x y, x ≠ y → ∃ j, j ≠ dir x ∧ j ≠ dir y ∧ u x j ≠ u y j) :
    Function.Injective (liftWord u dir) := by
  intro a b hab
  rcases a with ⟨x,p⟩
  rcases b with ⟨y,q⟩
  have hxy : x = y := by
    apply Classical.byContradiction
    intro hne
    obtain ⟨j,hjx,hjy,hneq⟩ := sep x y hne
    have hj := congrFun hab j
    exact hneq (by simpa [liftWord,hjx,hjy] using hj)
  subst y
  have hpq := congrFun hab (dir x)
  have hpq' : p = q := by simpa [liftWord] using hpq
  subst q
  rfl

/-- The centered conditions imply disjoint cylinder packing. -/
theorem centered_cylinder_injective
    (u : Word → I → A) (center : Word → Option I) (tag : I)
    (external : ∀ x y, x ≠ y → center x = none → center y = none →
      ∃ j, j ≠ tag ∧ u x j ≠ u y j)
    (cross : ∀ x y i j, x ≠ y → center x = some i →
      (∀ k, k ≠ i → k ≠ j → u x k = u y k) →
      center y = some i ∧ u x i = u y i)
    (distinct : ∀ x y, x ≠ y → ∃ j, u x j ≠ u y j) :
    Function.Injective (liftWord u (axis center tag)) :=
  cylinder_injective u (axis center tag) (centered_separation u center tag external cross distinct)

#print axioms centered_separation
#print axioms cylinder_injective
#print axioms centered_cylinder_injective

end CenteredProjectionPacking
