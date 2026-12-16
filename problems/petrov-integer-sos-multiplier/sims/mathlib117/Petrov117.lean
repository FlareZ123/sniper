import Mathlib.Algebra.Polynomial.Div
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

noncomputable section

/-!
# Petrov's uniform integer sum-of-squares multiplier: independent obstruction

This file uses the actual types `Polynomial ℤ` and `ℝ`.  The number and degrees
of the hypothetical integer-polynomial summands are unrestricted.  A finite
family indexed by `Fin r` represents an arbitrary finite sum, including repeats.

The proof is independent of the quadratic-quotient obstruction.  For
`f_m = (X^2 - (m^2 - 1))^2 + X + m`, the evaluations at `-m` and `m` are
`1` and `2*m+1`.  If `N*f_m` were an integral SOS and both evaluation budgets
were below `m^2`, every summand would take values in `(-m,m)` at both endpoints.
Those two values are congruent modulo `2*m`, so they are equal.  The two sums
of squares would then be equal, contradicting their evaluated values.

`m=3*N+1` makes the budget inequality hold for every positive integer `N`.
The real positivity proof is an explicit algebraic SOS identity, not an
assumed property.  Degree four and monicity are also proved.

No assertion about the exact least multiplier `4*m-2` is made by this file.
-/

namespace Petrov117

open Polynomial
open scoped BigOperators

/-- The literal integer quartic used by the counterexample. -/
def quartic (m : ℤ) : Polynomial ℤ :=
  (X ^ 2 - C (m ^ 2 - 1)) ^ 2 + X + C m

/-- Evaluation over the genuine real numbers. -/
def evalReal (f : Polynomial ℤ) (x : ℝ) : ℝ :=
  f.eval₂ (Int.castRingHom ℝ) x

theorem quartic_natDegree (m : ℤ) : (quartic m).natDegree = 4 := by
  unfold quartic
  compute_degree!

theorem quartic_monic (m : ℤ) : (quartic m).Monic := by
  unfold quartic
  monicity!

theorem quartic_eval_neg (m : ℤ) : (quartic m).eval (-m) = 1 := by
  simp only [quartic, eval_add, eval_pow, eval_sub, eval_X, eval_C]
  ring

theorem quartic_eval_pos (m : ℤ) : (quartic m).eval m = 2 * m + 1 := by
  simp only [quartic, eval_add, eval_pow, eval_sub, eval_X, eval_C]
  ring

theorem quartic_eval_real (m : ℤ) (x : ℝ) :
    evalReal (quartic m) x =
      (x ^ 2 - ((m : ℝ) ^ 2 - 1)) ^ 2 + x + (m : ℝ) := by
  simp only [evalReal, quartic, eval₂_add, eval₂_pow, eval₂_sub, eval₂_X, eval₂_C]
  simp

/-- A polynomial identity whose first two squares cannot vanish together. -/
theorem real_sos_identity (m x : ℝ) :
    (4 * m - 2) * ((x ^ 2 - (m ^ 2 - 1)) ^ 2 + x + m) =
      (x + m - 1) ^ 2 + (x + m) ^ 2 +
      (x ^ 2 - (m ^ 2 - 1) - 1) ^ 2 +
      (4 * m - 3) * (x ^ 2 - (m ^ 2 - 1)) ^ 2 := by
  ring

theorem real_quartic_positive (m x : ℝ) (hm : 2 ≤ m) :
    0 < (x ^ 2 - (m ^ 2 - 1)) ^ 2 + x + m := by
  have hfirst : 0 < (x + m - 1) ^ 2 + (x + m) ^ 2 := by
    nlinarith [sq_nonneg (x + m - (1 / 2 : ℝ))]
  have hthird := sq_nonneg (x ^ 2 - (m ^ 2 - 1) - 1)
  have hfourth : 0 ≤ (4 * m - 3) * (x ^ 2 - (m ^ 2 - 1)) ^ 2 :=
    mul_nonneg (by linarith) (sq_nonneg _)
  have hscaled :
      0 < (4 * m - 2) * ((x ^ 2 - (m ^ 2 - 1)) ^ 2 + x + m) := by
    rw [real_sos_identity]
    linarith
  have hfactor : 0 ≤ 4 * m - 2 := by linarith
  by_contra h
  have hnonpos : (x ^ 2 - (m ^ 2 - 1)) ^ 2 + x + m ≤ 0 := le_of_not_gt h
  have hproduct := mul_nonpos_of_nonneg_of_nonpos hfactor hnonpos
  linarith

theorem quartic_strictly_positive (m : ℤ) (hm : 2 ≤ m) (x : ℝ) :
    0 < evalReal (quartic m) x := by
  rw [quartic_eval_real]
  apply real_quartic_positive
  exact_mod_cast hm

/-- An elementary integral square bound, stated without a natAbs conversion. -/
theorem between_of_square_lt (a m : ℤ) (hm : 0 < m) (h : a ^ 2 < m ^ 2) :
    -m < a ∧ a < m := by
  constructor
  · by_contra hn
    have ha : a ≤ -m := le_of_not_gt hn
    have hp : 0 ≤ (-a - m) * (m - a) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith
  · by_contra hn
    have ha : m ≤ a := le_of_not_gt hn
    have hp : 0 ≤ (a - m) * (a + m) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith

/-- Two integers in this interval that are congruent modulo `2*m` are equal. -/
theorem equal_of_small_congruent (a b m : ℤ) (hm : 0 < m)
    (ha : -m < a ∧ a < m) (hb : -m < b ∧ b < m)
    (hd : 2 * m ∣ a - b) : a = b := by
  rcases hd with ⟨k, hk⟩
  have hupper : a - b < 2 * m := by linarith [ha.1, ha.2, hb.1, hb.2]
  have hlower : -(2 * m) < a - b := by linarith [ha.1, ha.2, hb.1, hb.2]
  have hk_upper : k < 1 := by
    by_contra hn
    have hk1 : 1 ≤ k := le_of_not_gt hn
    have hmul := mul_le_mul_of_nonneg_left hk1 (show 0 ≤ 2 * m by omega)
    nlinarith [hk]
  have hk_lower : -1 < k := by
    by_contra hn
    have hk1 : k ≤ -1 := le_of_not_gt hn
    have hmul := mul_le_mul_of_nonneg_left hk1 (show 0 ≤ 2 * m by omega)
    nlinarith [hk]
  have hk0 : k = 0 := by omega
  have hz : a - b = 0 := by simpa only [hk0, mul_zero] using hk
  exact sub_eq_zero.mp hz

/-- Exact polynomial evaluation supplies the congruence, for arbitrary degrees. -/
theorem eval_endpoints_equal (p : Polynomial ℤ) (m : ℤ) (hm : 0 < m)
    (hplus : (p.eval m) ^ 2 < m ^ 2)
    (hminus : (p.eval (-m)) ^ 2 < m ^ 2) :
    p.eval m = p.eval (-m) := by
  apply equal_of_small_congruent _ _ m hm
    (between_of_square_lt _ _ hm hplus)
    (between_of_square_lt _ _ hm hminus)
  have hd := Polynomial.sub_dvd_eval_sub m (-m) p
  have hmodulus : m - (-m) = 2 * m := by ring
  rwa [hmodulus] at hd

/-- Complete obstruction for any positive multiplier with the endpoint budget. -/
theorem no_sos_of_budget (N m : ℤ) (hN : 0 < N) (hm : 0 < m)
    (hbudget : N * (2 * m + 1) < m ^ 2)
    (r : ℕ) (g : Fin r → Polynomial ℤ) :
    C N * quartic m ≠ ∑ i : Fin r, (g i) ^ 2 := by
  intro hSOS
  have hplus : (∑ i : Fin r, ((g i).eval m) ^ 2) = N * (2 * m + 1) := by
    have he := congrArg (Polynomial.eval m) hSOS
    simpa only [eval_mul, eval_C, eval_finset_sum, eval_pow, quartic_eval_pos]
      using he.symm
  have hminus : (∑ i : Fin r, ((g i).eval (-m)) ^ 2) = N := by
    have he := congrArg (Polynomial.eval (-m)) hSOS
    simpa only [eval_mul, eval_C, eval_finset_sum, eval_pow, quartic_eval_neg, mul_one]
      using he.symm
  have hsmall : N < m ^ 2 := by
    nlinarith [mul_pos hN hm]
  have hequal : ∀ i : Fin r, (g i).eval m = (g i).eval (-m) := by
    intro i
    have hp_le : ((g i).eval m) ^ 2 ≤ ∑ j : Fin r, ((g j).eval m) ^ 2 :=
      Finset.single_le_sum (fun j _ => sq_nonneg ((g j).eval m)) (Finset.mem_univ i)
    have hm_le : ((g i).eval (-m)) ^ 2 ≤ ∑ j : Fin r, ((g j).eval (-m)) ^ 2 :=
      Finset.single_le_sum (fun j _ => sq_nonneg ((g j).eval (-m))) (Finset.mem_univ i)
    apply eval_endpoints_equal (g i) m hm
    · rw [hplus] at hp_le
      exact lt_of_le_of_lt hp_le hbudget
    · rw [hminus] at hm_le
      exact lt_of_le_of_lt hm_le hsmall
  have hsums :
      (∑ i : Fin r, ((g i).eval m) ^ 2) =
      ∑ i : Fin r, ((g i).eval (-m)) ^ 2 := by
    apply Finset.sum_congr rfl
    intro i _
    rw [hequal i]
  rw [hplus, hminus] at hsums
  nlinarith [mul_pos hN hm]

theorem universal_budget (N : ℤ) (hN : 0 < N) :
    N * (2 * (3 * N + 1) + 1) < (3 * N + 1) ^ 2 := by
  nlinarith [sq_nonneg N]

/-- Every fixed positive multiplier fails on an explicit integer quartic. -/
theorem no_sos_explicit (N : ℤ) (hN : 0 < N)
    (r : ℕ) (g : Fin r → Polynomial ℤ) :
    C N * quartic (3 * N + 1) ≠ ∑ i : Fin r, (g i) ^ 2 := by
  apply no_sos_of_budget N (3 * N + 1) hN (by omega)
    (universal_budget N hN) r g

/-- The complete original negative answer, with stronger monic/positive witnesses. -/
theorem every_multiplier_fails (N : ℤ) (hN : 0 < N) :
    ∃ f : Polynomial ℤ,
      f.natDegree = 4 ∧ f.Monic ∧
      (∀ x : ℝ, 0 < f.eval₂ (Int.castRingHom ℝ) x) ∧
      (∀ (r : ℕ) (g : Fin r → Polynomial ℤ),
        C N * f ≠ ∑ i : Fin r, (g i) ^ 2) := by
  refine ⟨quartic (3 * N + 1), quartic_natDegree _, quartic_monic _, ?_, ?_⟩
  · intro x
    exact quartic_strictly_positive _ (by omega) x
  · exact no_sos_explicit N hN

/-- Literal fixed-degree uniform-multiplier formulation over `ℤ[X]` and `ℝ`. -/
theorem no_uniform_degree_four_multiplier :
    ¬ ∃ N : ℤ, 0 < N ∧
      ∀ f : Polynomial ℤ, f.natDegree = 4 →
        (∀ x : ℝ, 0 ≤ f.eval₂ (Int.castRingHom ℝ) x) →
        ∃ (r : ℕ) (g : Fin r → Polynomial ℤ),
          C N * f = ∑ i : Fin r, (g i) ^ 2 := by
  rintro ⟨N, hN, hall⟩
  obtain ⟨f, hdegree, _, hpositive, hnot⟩ := every_multiplier_fails N hN
  obtain ⟨r, g, hSOS⟩ := hall f hdegree (fun x => le_of_lt (hpositive x))
  exact hnot r g hSOS

end Petrov117

#print axioms Petrov117.quartic_natDegree
#print axioms Petrov117.quartic_monic
#print axioms Petrov117.quartic_strictly_positive
#print axioms Petrov117.eval_endpoints_equal
#print axioms Petrov117.no_sos_explicit
#print axioms Petrov117.every_multiplier_fails
#print axioms Petrov117.no_uniform_degree_four_multiplier
