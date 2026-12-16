import Std

namespace ReductionFailure105

/-- A controlled vertical prefix path has small displacement on every block. -/
theorem block_excursion (s t e : Rat) (hs : -e <= s ∧ s <= e)
    (ht : -e <= t ∧ t <= e) : -2*e <= t-s ∧ t-s <= 2*e := by
  constructor <;> grind

/-- Horizontal displacement of a parallel block is the slope times the
    vertical displacement, irrespective of how many terms are selected. -/
theorem slope_bound (r v e : Rat) (hr : 0 <= r)
    (hv : -2*e <= v ∧ v <= 2*e) : -(2*e*r) <= r*v ∧ r*v <= 2*e*r := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hv.1 hr
  have h2 := Rat.mul_le_mul_of_nonneg_left hv.2 hr
  constructor <;> grind

/-- Finite accumulation of signed displacements obeys summed absolute budgets. -/
theorem sum_budget (xs bs : List Rat) (hl : xs.length=bs.length)
    (h : ∀ i (hi : i < xs.length) (hj : i < bs.length),
      -bs[i] <= xs[i] ∧ xs[i] <= bs[i]) :
      -bs.sum <= xs.sum ∧ xs.sum <= bs.sum := by
  induction xs generalizing bs with
  | nil =>
    have hb : bs = [] := List.eq_nil_of_length_eq_zero (by simpa using hl.symm)
    subst bs
    simp
  | cons x xs ih =>
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      have h0 := h 0 (by simp) (by simp)
      simp at h0
      have ht := ih bs (by simpa using hl) (by
        intro i hi hj
        have hh := h (Nat.succ i) (by simp; omega) (by simp; omega)
        rw [List.getElem_cons_succ, List.getElem_cons_succ] at hh
        exact hh)
      simp only [List.sum_cons]
      constructor <;> grind

/-- Finite shifts by full levels and bounded auxiliary horizontal corrections
    leave the target inside the fixed packet-achievable interval. -/
theorem packet_residual (x d h : Rat) (hd : 1 <= x-d ∧ x-d < 2)
    (hh : -(1/16) <= h ∧ h <= 1/16) :
      0 <= x-d-h ∧ x-d-h <= 4 := by
  constructor <;> grind

/-- At the chosen tail, target 3/4 cannot be approximated to error <1/2. -/
theorem target_failure (x : Rat) (hx : -(1/4) <= x ∧ x <= 1/4) :
    ¬ ((-(1/2) < x-3/4) ∧ (x-3/4 < 1/2)) := by
  grind

#print axioms block_excursion
#print axioms slope_bound
#print axioms sum_budget
#print axioms packet_residual
#print axioms target_failure

end ReductionFailure105
