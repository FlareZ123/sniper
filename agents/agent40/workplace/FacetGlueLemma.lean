import Mathlib

/-!
The algebraic core of the facet-gluing indecomposability argument.
If two homotheties agree at two distinct points, their scale and
translation are equal.  The geometric application is recorded in
n20-gluing-route.md: edge-parallel maps on the two indecomposable
4D bases restrict to homotheties, and the common 3-facet supplies
two distinct common vertices.
-/

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

theorem homotheties_agree_of_two_points
    (x y : V) (hxy : x ≠ y)
    (a b : ℝ) (s t : V)
    (h1 : a • x + s = b • x + t)
    (h2 : a • y + s = b • y + t) :
    a = b ∧ s = t := by
  have hmul : a • (x - y) = b • (x - y) := by
    calc
      a • (x - y) = (a • x + s) - (a • y + s) := by simp [smul_sub]
      _ = (b • x + t) - (b • y + t) := by rw [h1, h2]
      _ = b • (x - y) := by simp [smul_sub]
  have hzero : (a - b) • (x - y) = 0 := by
    rw [sub_smul]
    exact sub_eq_zero.mpr hmul
  have hxy' : x - y ≠ 0 := sub_ne_zero.mpr hxy
  have hab : a - b = 0 := by
    rcases smul_eq_zero.mp hzero with h | h
    · exact h
    · exact False.elim (hxy' h)
  constructor
  · exact sub_eq_zero.mp hab
  · subst b
    exact add_left_cancel h1
