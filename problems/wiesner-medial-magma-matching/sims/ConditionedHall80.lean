import Std

namespace ConditionedHall80

-- A selected subset of a row has at most its number of available cells
-- and at most the number of occurrences of labels in the full row.
theorem row_capacity (selected full avail : Nat)
    (hfull : selected ≤ full) (havail : selected ≤ avail) :
    selected ≤ min full avail := Nat.le_min.mpr ⟨hfull, havail⟩

-- Summing the rowwise bound, with no realizability assumption on histograms.
theorem sum_capacity (rows : List (Nat × Nat × Nat))
    (h : ∀ r ∈ rows, r.1 ≤ r.2.1 ∧ r.1 ≤ r.2.2) :
    (rows.map (fun r => r.1)).sum ≤
      (rows.map (fun r => min r.2.1 r.2.2)).sum := by
  induction rows with
  | nil => simp
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht : ∀ s ∈ rs, s.1 ≤ s.2.1 ∧ s.1 ≤ s.2.2 := by
      intro s hs
      exact h s (by simp [hs])
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (row_capacity _ _ _ hr.1 hr.2) (ih ht)

-- If selected B0 columns are U and the marked B1 is added only in
-- cohort A0, subtracting its fixed label incidence is legitimate.
theorem cohort_hall (mixed b1 cap0 cap1 : Nat)
    (h : mixed + b1 ≤ cap0 + cap1) :
    (mixed : Int) - (cap0 : Int) - (cap1 : Int) ≤ -(b1 : Int) := by
  omega

-- If the layer budget is at most 30 and the twelve bins satisfy
-- cost >= 2N-1, summation forces E <= 21.
theorem offowner_bound (E C : Nat) (h : 2*E ≤ C+12) (hc : C ≤ 30) : E ≤ 21 := by omega

-- The weighted row minima imply strict infeasibility.
theorem certificate_contradiction (score rowLower cap : Int)
    (hl : rowLower ≤ score) (hu : score ≤ cap) (hg : cap < rowLower) : False := by omega

#print axioms row_capacity
#print axioms sum_capacity
#print axioms cohort_hall
#print axioms offowner_bound
#print axioms certificate_contradiction

end ConditionedHall80
