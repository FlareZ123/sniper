import Mathlib
open scoped BigOperators

/-- Shared mass allocation: the rare-face quadratic costs dominate the
    squared weighted L1 flux divided by the total available mass. -/
theorem sharedRareMassAllocation
    {ι : Type*} [Fintype ι]
    (b c r : ι → ℝ)
    (hr : ∀ i, 0 < r i)
    (hc : ∀ i, 0 ≤ c i) :
    (∑ i, Real.sqrt (c i) * |b i|) ^ 2 ≤
      (∑ i, r i) * ∑ i, (c i * b i ^ 2 / r i) := by
  classical
  have hsqrtR (i : ι) : Real.sqrt (r i) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.2 (hr i))
  have hcs :=
    Finset.sum_mul_sq_le_sq_mul_sq
      (s := Finset.univ)
      (f := fun i => Real.sqrt (r i))
      (g := fun i => Real.sqrt (c i) * |b i| / Real.sqrt (r i))
  have hleft :
      (∑ i, Real.sqrt (r i) *
        (Real.sqrt (c i) * |b i| / Real.sqrt (r i))) =
      ∑ i, Real.sqrt (c i) * |b i| := by
    apply Finset.sum_congr rfl
    intro i hi
    field_simp [hsqrtR i]
  have hfirst :
      (∑ i, Real.sqrt (r i) ^ 2) = ∑ i, r i := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [Real.sq_sqrt (le_of_lt (hr i))]
  have hsecond :
      (∑ i,
        (Real.sqrt (c i) * |b i| / Real.sqrt (r i)) ^ 2) =
      ∑ i, c i * b i ^ 2 / r i := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [div_pow, mul_pow, sq_abs,
      Real.sq_sqrt (hc i), Real.sq_sqrt (le_of_lt (hr i))]
  simpa [hleft, hfirst, hsecond] using hcs
