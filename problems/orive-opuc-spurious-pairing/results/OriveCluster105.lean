import Std

/-! Supporting exact rational algebra for the cluster criterion.
No claim to formalize real/complex analysis or OPUC in this file. -/
namespace OriveCluster105

-- The real part of 1/(u+iv) for rational u,v.
def realReciprocal (uv : Rat × Rat) : Rat :=
  uv.1 / (uv.1 * uv.1 + uv.2 * uv.2)

theorem realReciprocal_pos (u v : Rat) (hu : 1 ≤ u) :
    0 < realReciprocal (u,v) := by
  have hu0 : 0 < u := by grind
  have hsq : 0 < u*u := Rat.mul_pos hu0 hu0
  have hv : 0 ≤ v*v := by
    by_cases h : 0 ≤ v
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -v := by grind
      have hh := Rat.mul_nonneg h' h'
      have eq : (-v)*(-v) = v*v := by grind
      rw [eq] at hh
      exact hh
  have hd : 0 < u*u+v*v := by grind
  rw [realReciprocal, Rat.div_def]
  exact Rat.mul_pos hu0 (Rat.inv_pos.mpr hd)

theorem realReciprocal_self : realReciprocal (1,0) = 1 := by
  simp [realReciprocal, Rat.div_def]
  rw [Rat.add_zero]
  apply Rat.inv_eq_of_mul_eq_one
  exact Rat.mul_one 1

-- Finite sum positivity, proved for every list, not a bounded check.
theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have hs := ih ht
    rw [List.sum_cons]
    grind

theorem sum_pos (xs : List Rat) (hne : xs ≠ [])
    (h : ∀ x ∈ xs, 0 < x) : 0 < xs.sum := by
  cases xs with
  | nil => exact False.elim (hne rfl)
  | cons x xs =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := by
      intro y hy
      have hy' := h y (by simp [hy])
      grind
    have hs := sum_nonneg xs ht
    rw [List.sum_cons]
    grind

-- Extremal cluster root alpha: normalize by a nonzero complex displacement r.
-- The self-root contributes (u,v)=(1,0); all other roots, counted with
-- multiplicity, have u>=1 by maximality of Re(alpha/r). The real part of
-- the logarithmic derivative is strictly >1, excluding the prescribed shift.
theorem extremal_cluster_obstruction (others : List (Rat × Rat))
    (hne : others ≠ []) (h : ∀ uv ∈ others, 1 ≤ uv.1) :
    1 < (((1,0) :: others).map realReciprocal).sum := by
  have hn : others.map realReciprocal ≠ [] := by
    cases others with
    | nil => exact False.elim (hne rfl)
    | cons a xs => simp
  have hp : ∀ x ∈ others.map realReciprocal, 0 < x := by
    intro x hx
    obtain ⟨uv, huv, rfl⟩ := List.mem_map.mp hx
    exact realReciprocal_pos uv.1 uv.2 (h uv huv)
  have hs := sum_pos (others.map realReciprocal) hn hp
  rw [List.map_cons, List.sum_cons, realReciprocal_self]
  grind

-- Factored partner equation at a simple low-block root lambda.
theorem separatedRootEquation (M z lambda K : Rat) :
    (M-1+K)*(z-lambda)-z = (M-2+K)*(z-lambda)-lambda := by
  grind

-- The derivative perturbation at the prescribed shift is nonzero if
-- its normalized logarithmic derivative has real part >1.
theorem obstructionFromRealPart (u : Rat) (h : 1 < u) : 1-u ≠ 0 := by
  grind

#print axioms realReciprocal_pos
#print axioms realReciprocal_self
#print axioms sum_nonneg
#print axioms sum_pos
#print axioms extremal_cluster_obstruction
#print axioms separatedRootEquation
#print axioms obstructionFromRealPart
end OriveCluster105
