import Std

namespace FullShell102

/-- The SMT comparison may test counts only at values in the first row,
provided that the two row lengths agree. -/
theorem row_perm_of_counts (xs ys : List Int) (hlen : xs.length = ys.length)
    (hc : forall a : Int, a ∈ xs → xs.count a = ys.count a) : xs.Perm ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => exact List.Perm.nil
    | cons b ys => simp at hlen
  | cons a xs ih =>
    have ha : a ∈ ys := List.count_pos_iff.mp (by
      rw [← hc a (by simp)]
      simp)
    have hp := List.perm_cons_erase ha
    have hl := hp.length_eq
    simp only [List.length_cons] at hl hlen
    have hlen' : xs.length = (ys.erase a).length := by omega
    have hr : forall b : Int, b ∈ xs → xs.count b = (ys.erase a).count b := by
      intro b hb
      have H := hc b (by simp [hb])
      rw [hp.count_eq b] at H
      by_cases h : b = a
      · subst b
        simpa [List.count_cons] using H
      · simpa [List.count_cons, h, Ne.symm h] using H
    exact ((ih (ys.erase a) hlen' hr).cons a).trans hp.symm

/-- The nonzero row-sum slope selects exactly the possible integral index;
clearing denominators is sound for every positive slope. -/
theorem scaled_index (s L V : Int) (hs : 0 < s) :
    (∃ z : Int, 0 ≤ z ∧ z < L ∧ s * z = V) ↔
    (0 ≤ V ∧ V < s * L ∧ V % s = 0) := by
  constructor
  · rintro ⟨z, hz, hl, rfl⟩
    exact ⟨Int.mul_nonneg (Int.le_of_lt hs) hz,
      Int.mul_lt_mul_of_pos_left hl hs, Int.mul_emod_right s z⟩
  · rintro ⟨hv, hl, hm⟩
    refine ⟨V / s, Int.ediv_nonneg hv (Int.le_of_lt hs), ?_, ?_⟩
    · apply (Int.ediv_lt_iff_lt_mul hs).2
      simpa [Int.mul_comm] using hl
    · have h := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hm)
      simpa [Int.mul_comm] using h

/-- Any matching entry with slope +1 or -1 gives its unique candidate index. -/
theorem unit_index (b q z : Int) :
    (b + z = q ↔ z = q - b) ∧ (b - z = q ↔ z = b - q) := by omega

/-- For an odd cycle, the two antipodal endpoints are consecutive, so the
open interval between them has no integer root. -/
theorem empty_antipodal_interval (x h : Int) : ¬ (h < x ∧ x < h + 1) := by omega

/-- The complete root-run count follows the degree equation in rank two. -/
theorem degree_two_count (n1 n2 n3 n e : Int)
    (hn : n = n1+n2+n3) (he : e = n+1)
    (hs : n1+2*n2+3*n3=2*e) (hl : n1=2) : n3=4 ∧ n2=n-6 := by omega

#print axioms row_perm_of_counts
#print axioms scaled_index
#print axioms unit_index
#print axioms empty_antipodal_interval
#print axioms degree_two_count
end FullShell102
