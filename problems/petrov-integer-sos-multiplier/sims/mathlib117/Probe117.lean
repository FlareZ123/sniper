import Mathlib.Algebra.Polynomial.Div
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

#check Polynomial.sub_dvd_eval_sub
#check Polynomial.eval_sub
#check Polynomial.eval_add
#check Polynomial.eval_pow
#check Polynomial.eval_mul
#check Polynomial.eval_C
#check Polynomial.eval_X
#check Int.eq_zero_of_abs_lt_dvd
#check Int.eq_of_sub_eq_zero
#check List.sum_nonneg
#check List.single_le_sum
#check Int.natCast_pos
#check Polynomial.natDegree_eq_of_degree_eq_some
#check Polynomial.monic_X_pow_sub_C

example (N : ℤ) (hN : 0 < N) : N * (2 * (3 * N + 1) + 1) < (3 * N + 1)^2 := by
  nlinarith [sq_nonneg N]
