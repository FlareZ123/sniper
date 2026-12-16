import Std

namespace ShadowMaximal120

/-- The list is in reverse chronological order. A bad endpoint has a
    nonempty backward interval with charge strictly exceeding H per entry. -/
def isBad (H : Nat) (xs : List Nat) : Bool :=
  (List.range xs.length).any (fun k => H * (k + 1) < (xs.take (k + 1)).sum)

def countBad (H : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if isBad H (x :: xs) then 1 else 0) + countBad H xs

theorem count_append_le (H : Nat) (a b : List Nat) :
    countBad H (a ++ b) ≤ a.length + countBad H b := by
  induction a with
  | nil => simp
  | cons x a ih =>
    simp only [List.cons_append, countBad, List.length_cons]
    split <;> omega

theorem bad_witness (H : Nat) (xs : List Nat) (h : isBad H xs = true) :
    ∃ j, 0 < j ∧ j ≤ xs.length ∧ H*j < (xs.take j).sum := by
  unfold isBad at h
  rw [List.any_eq_true] at h
  obtain ⟨k, hk, hineq⟩ := h
  exact ⟨k+1, by omega, by have := List.mem_range.mp hk; omega, by simpa using hineq⟩

theorem maximal_bound (H : Nat) (xs : List Nat) : H * countBad H xs ≤ xs.sum := by
  cases xs with
  | nil => simp [countBad]
  | cons x xs =>
      by_cases h : isBad H (x :: xs) = true
      · obtain ⟨j, hj, hjlen, hjcharge⟩ := bad_witness H (x :: xs) h
        let a := (x :: xs).take j
        let b := (x :: xs).drop j
        have hab : a ++ b = x :: xs := List.take_append_drop j (x :: xs)
        have hal : a.length = j := by simpa only [a, List.length_take] using Nat.min_eq_left hjlen
        have hbl : b.length < (x :: xs).length := by simp [b]; omega
        have hb := maximal_bound H b
        have hc := count_append_le H a b
        rw [hab, hal] at hc
        have hm := Nat.mul_le_mul_left H hc
        rw [Nat.mul_add] at hm
        have hs : (x :: xs).sum = a.sum + b.sum := by rw [← hab, List.sum_append]
        change H*j < a.sum at hjcharge
        omega
      · have hb := maximal_bound H xs
        simp [countBad, h, List.sum_cons]
        omega

termination_by xs.length
decreasing_by
  all_goals first | exact hbl | simp

/-- Conversely, each excessive backward interval is detected. -/
theorem witness_bad (H : Nat) (xs : List Nat) (j : Nat)
    (hj : 0 < j) (hlen : j ≤ xs.length)
    (hc : H*j < (xs.take j).sum) : isBad H xs = true := by
  unfold isBad
  rw [List.any_eq_true]
  refine ⟨j-1, List.mem_range.mpr (by omega), ?_⟩
  have he : j-1+1 = j := by omega
  simpa only [he, decide_eq_true_eq] using hc

/-- Integer rounding of normalized real charges permits total charge 2L.
    Threshold 16 then bounds the fraction of bad endpoints by one eighth. -/
theorem one_eighth (xs : List Nat) (h : xs.sum ≤ 2*xs.length) :
    8 * countBad 16 xs ≤ xs.length := by
  have hmax := maximal_bound 16 xs
  omega

#print axioms maximal_bound
#print axioms witness_bad
#print axioms one_eighth
end ShadowMaximal120
