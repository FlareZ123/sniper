import Std
import Init.Grind.Ordered.Field

/-!
Exact, all-index algebra behind the residual evaluator.

The recursive folds below retain the source cell expression, its discrete
summation-by-parts expression, and the evaluator's count/index/previous-weight
loop separately.  In an arbitrary field, the three expressions are proved
equal.  No numerical residual, interval bound, integral identity, or analytic
enclosure theorem is assumed or checked by this file.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SummationByParts61

open Lean.Grind

universe u

variable {A : Type u} [Field A]

/-- `cells w F k` is the sum over `m = 1, ..., k` of
    `w m * (F (m + 1) - F m)`. -/
def cells (w F : Nat → A) : Nat → A
  | 0 => 0
  | k + 1 => cells w F k + w (k + 1) * (F (k + 2) - F (k + 1))

/-- `correction w F k` is the sum over `m = 2, ..., k + 1` of
    `(w (m - 1) - w m) * F m`. -/
def correction (w F : Nat → A) : Nat → A
  | 0 => 0
  | k + 1 => correction w F k + (w (k + 1) - w (k + 2)) * F (k + 2)

/-- The exact-field version of the residual evaluator's `differenceLoop`.
    The state variables and update order agree with that evaluator. -/
def correctionLoop (w F : Nat → A) : Nat → Nat → A → A → A
  | 0, _, _, result => result
  | count + 1, m, previousWeight, result =>
      let weight := w m
      let result' := result + (previousWeight - weight) * F m
      correctionLoop w F count (m + 1) weight result'

theorem summation_by_parts (w F : Nat → A) (k : Nat) :
    cells w F (k + 1) - F 1 =
      w (k + 1) * F (k + 2) - (1 + w 1) * F 1 + correction w F k := by
  induction k with
  | zero =>
      simp only [cells, correction]
      grind
  | succ k ih =>
      simp only [cells, correction] at ih ⊢
      grind

theorem summation_by_parts_at_index (w F : Nat → A) (n : Nat)
    (hn : 2 ≤ n) :
    cells w F (n - 1) - F 1 =
      w (n - 1) * F n - (1 + w 1) * F 1 + correction w F (n - 2) := by
  have h1 : n - 2 + 1 = n - 1 := by omega
  have h2 : n - 2 + 2 = n := by omega
  simpa only [h1, h2] using summation_by_parts w F (n - 2)

theorem summation_by_parts_endpoint (w F : Nat → A) (n : Nat) (B : A)
    (hn : 2 ≤ n) (hB : B = F n) :
    cells w F (n - 1) - F 1 =
      w (n - 1) * B - (1 + w 1) * F 1 + correction w F (n - 2) := by
  rw [hB]
  exact summation_by_parts_at_index w F n hn

/-- After the first `k` correction terms have been added, consuming `count`
    more terms gives exactly the correction fold at `k + count`. -/
theorem correction_loop_prefix (w F : Nat → A) (initial : A)
    (count k : Nat) :
    correctionLoop w F count (k + 2) (w (k + 1))
      (initial + correction w F k) = initial + correction w F (k + count) := by
  induction count generalizing k with
  | zero =>
      rfl
  | succ count ih =>
      rw [correctionLoop]
      have hacc : initial + correction w F k +
          (w (k + 1) - w (k + 2)) * F (k + 2) =
          initial + correction w F (k + 1) := by
        rw [correction]
        grind
      rw [hacc]
      have hindex : (k + 1) + count = k + (count + 1) := by omega
      simpa only [hindex] using ih (k + 1)

theorem correction_loop_eq (w F : Nat → A) (count : Nat) (initial : A) :
    correctionLoop w F count 2 (w 1) initial =
      initial + correction w F count := by
  have hzero : initial + correction w F 0 = initial := by
    simp only [correction]
    grind
  simpa only [hzero, Nat.zero_add] using
    correction_loop_prefix w F initial count 0

/-- This is the exact scalar expression evaluated by `difference`:
    its endpoint seed, `n - 2` correction steps, initial index `2`, and
    initial previous weight `w 1` reproduce the original `n - 1` cells. -/
theorem evaluator_matches_cells (w F : Nat → A) (n : Nat) (B : A)
    (hn : 2 ≤ n) (hB : B = F n) :
    correctionLoop w F (n - 2) 2 (w 1)
      (w (n - 1) * B - (1 + w 1) * F 1) = cells w F (n - 1) - F 1 := by
  rw [correction_loop_eq]
  exact (summation_by_parts_endpoint w F n B hn hB).symm

end SummationByParts61
