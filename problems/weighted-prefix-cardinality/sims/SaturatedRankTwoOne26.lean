import Mathlib

namespace SaturatedRankTwoOne

theorem sum_range_id_twice (t : Nat) :
    2 * (∑ s ∈ Finset.range t, s) = t * (t - 1) := by
  induction t with
  | zero => simp
  | succ t ih =>
      rw [Finset.sum_range_succ]
      rw [ih]
      simp
      ring

theorem total_rank_two_b (t : Nat) (left right : Nat → Nat) :
    2 * (∑ s ∈ Finset.range t, (s + left s + right s)) =
      t * (t - 1) + 2 * (∑ s ∈ Finset.range t, (left s + right s)) := by
  simp only [Finset.sum_add_distrib]
  nlinarith [sum_range_id_twice t]

/-- If q3=0 and the saturated rank-two gaps are exactly 0,...,t-1,
    then the rank-three count equals total exterior b-padding. -/
theorem exterior_budget (t n3 : Nat) (left right : Nat → Nat)
    (h :
      2 * n3 + t * (t - 1) =
        2 * (∑ s ∈ Finset.range t, (s + left s + right s))) :
    n3 = ∑ s ∈ Finset.range t, (left s + right s) := by
  rw [total_rank_two_b] at h
  omega

end SaturatedRankTwoOne
