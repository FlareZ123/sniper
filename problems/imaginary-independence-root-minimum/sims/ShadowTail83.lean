import Lean

theorem high_count_le_div {q h U : Nat} (hq : 0 < q) (hh : q * h <= U) : h <= U / q := by
  exact (Nat.le_div_iff_mul_le hq).2 (by simpa [Nat.mul_comm] using hh)

theorem low_count_ge_tail {N q h U : Nat} (hq : 0 < q) (hh : q * h <= U) : N - h >= N - U / q := by
  have hdiv : h <= U / q := high_count_le_div hq hh
  omega

theorem order25_first_moment_q4 : 21 - 72 / 4 = 3 := by decide
theorem order25_second_moment_q4 : 21 - 396 / 6 = 0 := by decide

theorem order24_r14_first : 7 - 32 / 8 = 3 := by decide
theorem order24_r14_second : 7 - 109 / 28 = 4 := by decide
theorem order24_r16_first : 8 - 37 / 9 = 4 := by decide
theorem order24_r16_second : 8 - 141 / 36 = 5 := by decide
theorem order24_r17_first : 7 - 35 / 11 = 4 := by decide
theorem order24_r17_second : 7 - 154 / 55 = 5 := by decide

theorem order24_zykov_count : 4 * 2^3 + 5 * 2^4 = 112 := by decide
theorem order24_zykov_factor : 1287 - 112 = 1175 := by decide
theorem order25_combined_cut_separation : 3 * 1624 > 27 * 29 := by decide
theorem order25_old_cut_separation : 1624 > 28 * 29 := by decide

#print axioms high_count_le_div
#print axioms low_count_ge_tail
