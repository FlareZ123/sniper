import Lean

/-- If every high object contributes at least q units to a sum bounded by U,
then the number of high objects is at most floor(U/q). -/
theorem high_count_le_div {q h U : Nat} (hq : 0 < q) (hh : q * h <= U) : h <= U / q := by
  exact (Nat.le_div_iff_mul_le hq).2 (by simpa [Nat.mul_comm] using hh)

/-- Consequently at least N-floor(U/q) objects lie below threshold q. -/
theorem low_count_ge_tail {N q h U : Nat} (hq : 0 < q) (hh : q * h <= U) : N - h >= N - U / q := by
  have hdiv : h <= U / q := high_count_le_div hq hh
  omega

theorem order25_tail_q4 : 21 - 72 / 4 = 3 := by decide
theorem order25_tail_q5 : 21 - 72 / 5 = 7 := by decide
theorem order25_tail_q6 : 21 - 72 / 6 = 9 := by decide

theorem order25_second_moment_q11 : 21 - 936 / 55 = 4 := by decide
theorem order25_first_moment_q11 : 21 - 207 / 11 = 3 := by decide
theorem order25_fourth_moment_q11 : 21 - 4860 / 330 = 7 := by decide
theorem order25_fifth_moment_q11 : 21 - 6642 / 462 = 7 := by decide
theorem order25_sixth_moment_q11 : 21 - 6804 / 462 = 7 := by decide

#print axioms high_count_le_div
#print axioms low_count_ge_tail
