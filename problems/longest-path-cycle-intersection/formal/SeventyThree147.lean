import Std

/-!
# Agent147: the scalar 73-factor combination

This file proves an arithmetic implication over the integers.  It does not
formalize graphs, and it does not assert or axiomatize a graph-theoretic input.

For the mixed longest-path/longest-cycle application, k and t are natural
numbers embedded in Int.  The external two-thirds inequality supplies
`twoThirds` when t < k (so all natural subtractions are exact).  Three external
fixed-path lemmas supply `largeInput` at its explicitly stated thresholds.
Those graph dependencies and their immutable source are recorded separately
in seventy_three_draft.md.  No first-publication claim is made here.

The proof uses ring normalization only for displayed polynomial identities.
All sign arguments are explicit products of nonnegative integers; omega then
checks linear combinations of those identities and inequalities.
-/

namespace SeventyThree147

/-- The small-t branch, including every integer t from 1 through 356. -/
theorem small_case
    (t r : Int)
    (ht : 1 ≤ t)
    (htop : t ≤ 356)
    (hr : 72 * t + 1 ≤ r)
    (hTwo : r * r ≤ (t + 1) * (5 * r + 4 * t * (t - 1))) : False := by
  have ht0 : 0 ≤ t := by omega
  have htm1 : 0 ≤ t - 1 := by omega
  have hgap : 0 ≤ 356 - t := by omega
  have hr0 : 0 ≤ r - (72 * t + 1) := by omega
  have hr1 : 0 ≤ r + (72 * t + 1) - 5 * (t + 1) := by omega
  have hq : 0 ≤ t * t := Int.mul_nonneg ht0 ht0
  have hfirst : 0 ≤ t * (t - 1) := Int.mul_nonneg ht0 htm1
  have hsecond : 0 ≤ (356 - t) * (t * t) := Int.mul_nonneg hgap hq
  have hthird :
      0 ≤ (r - (72 * t + 1)) * (r + (72 * t + 1) - 5 * (t + 1)) :=
    Int.mul_nonneg hr0 hr1
  have hid :
      r * r - (t + 1) * (5 * r + 4 * t * (t - 1)) =
        3179 * t + 3400 * (t * (t - 1)) +
          4 * ((356 - t) * (t * t)) + 4 * (t - 1) +
          (r - (72 * t + 1)) * (r + (72 * t + 1) - 5 * (t + 1)) := by
    grind
  omega

/-- The polynomial defect forced nonpositive by the structural inequalities. -/
def largeDefect (t k : Int) : Int :=
  k * k - (72 * t + 57) * k - 60 * t * t - 552 * t - 502

/-- The large-t branch preserves both the circuit +4 and the path-order +1. -/
theorem large_case
    (t k d p : Int)
    (ht : 357 ≤ t)
    (hk : 73 * t + 1 ≤ k)
    (hd : k + 4 ≤ 3 * d)
    (hc : (d + 4) * (k - 1) ≤ 2 * p)
    (hp : p + 1 ≤ (t + 1) * (36 * d + 10 * t + 34)) : False := by
  have ha : 0 ≤ k - 72 * t - 73 := by omega
  have hd0 : 0 ≤ 3 * d - (k + 4) := by omega
  have hmul :
      0 ≤ (k - 72 * t - 73) * (3 * d - (k + 4)) :=
    Int.mul_nonneg ha hd0
  have hbudgetId :
      (d + 4) * (k - 1) - 2 * ((t + 1) * (36 * d + 10 * t + 34)) + 2 =
        (k - 72 * t - 73) * d - (20 * t * t + 88 * t + 70 - 4 * k) := by
    grind
  have hbudget :
      (k - 72 * t - 73) * d ≤ 20 * t * t + 88 * t + 70 - 4 * k := by
    omega
  have hdefectId :
      largeDefect t k =
        3 * ((k - 72 * t - 73) * d - (20 * t * t + 88 * t + 70 - 4 * k)) -
          (k - 72 * t - 73) * (3 * d - (k + 4)) := by
    unfold largeDefect
    grind
  have hnonpos : largeDefect t k ≤ 0 := by omega
  have hu : 0 ≤ t - 357 := by omega
  have hh : 0 ≤ k - (73 * t + 1) := by omega
  have hhfactor : 0 ≤ 74 * t - 55 + (k - (73 * t + 1)) := by omega
  have husq : 0 ≤ (t - 357) * (t - 357) := Int.mul_nonneg hu hu
  have hhprod :
      0 ≤ (k - (73 * t + 1)) * (74 * t - 55 + (k - (73 * t + 1))) :=
    Int.mul_nonneg hh hhfactor
  have hpositiveId :
      largeDefect t k =
        13 * ((t - 357) * (t - 357)) + 4643 * (t - 357) + 156 +
          (k - (73 * t + 1)) * (74 * t - 55 + (k - (73 * t + 1))) := by
    unfold largeDefect
    grind
  omega

/--
Exact scalar composition theorem.  Its hypotheses are numerical implications,
not an unproved assertion about graphs.  The guard t < k in `twoThirds` is
intentional: it is the range where the external natural subtraction k-t agrees
with the integer subtraction used here.  The hypothesis 1 <= t similarly makes
the external subtraction t-1 exact.
-/
theorem seventyThree_from_numerical_inputs
    (k t : Int)
    (ht : 1 ≤ t)
    (twoThirds : t < k →
      (k - t) * (k - t) ≤ (t + 1) * (5 * (k - t) + 4 * t * (t - 1)))
    (largeInput :
      64 * (t + 1) ≤ k → 2 * t + 5 < k →
      ∃ d p : Int,
        k + 4 ≤ 3 * d ∧
        (d + 4) * (k - 1) ≤ 2 * p ∧
        p + 1 ≤ (t + 1) * (36 * d + 10 * t + 34)) :
    k ≤ 73 * t := by
  by_cases hbound : k ≤ 73 * t
  · exact hbound
  · have hk : 73 * t + 1 ≤ k := by omega
    have htk : t < k := by omega
    by_cases hsmall : t ≤ 356
    · have hr : 72 * t + 1 ≤ k - t := by omega
      exact False.elim (small_case t (k - t) ht hsmall hr (twoThirds htk))
    · have htlarge : 357 ≤ t := by omega
      have h64 : 64 * (t + 1) ≤ k := by omega
      have h2 : 2 * t + 5 < k := by omega
      obtain ⟨d, p, hd, hc, hp⟩ := largeInput h64 h2
      exact False.elim (large_case t k d p htlarge hk hd hc hp)

end SeventyThree147

#check SeventyThree147.small_case
#check SeventyThree147.large_case
#check SeventyThree147.seventyThree_from_numerical_inputs
#print axioms SeventyThree147.small_case
#print axioms SeventyThree147.large_case
#print axioms SeventyThree147.seventyThree_from_numerical_inputs
