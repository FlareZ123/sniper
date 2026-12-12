import Std

/-- Pigeonhole step for a polynomial scale gap. Assign each of the
    nonmaximal types to its occupied scale interval (or ignore it). -/
theorem missing_scale_bucket (d : Nat) (occupied : List Nat)
    (h : occupied.length < d) : ∃ i, i < d ∧ i ∉ occupied := by
  classical
  apply Classical.byContradiction
  intro hnone
  have sub : List.range d ⊆ occupied := by
    intro i hi
    have hi' : i < d := List.mem_range.mp hi
    apply Classical.byContradiction
    intro hnot
    exact hnone ⟨i, hi', hnot⟩
  have le := List.Nodup.length_le_of_subset List.nodup_range sub
  simp at le
  omega

/-- In eighths of the high-rate exponent beta, the low cutoff costs one
    unit per derivative, whereas a single normalized shift gains three. -/
theorem scaled_derivative_exponent (order deriv : Nat)
    (ho : 1 ≤ order) (hd : deriv ≤ 2) : deriv < 3 * order := by
  omega

/-- Entropy-value error t^-12 after a difference of step p*t^-4. -/
theorem finite_difference_remainder_exponent : 8 < 12 := by decide
/-- Fourth derivative bound t^6 times squared step factor t^-8. -/
theorem finite_difference_derivative_exponent : 6 < 8 := by decide

#print axioms missing_scale_bucket
#print axioms scaled_derivative_exponent
#print axioms finite_difference_remainder_exponent
#print axioms finite_difference_derivative_exponent
