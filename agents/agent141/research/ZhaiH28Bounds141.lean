import Lean

theorem delta_lt_eighth : 1 * 8 < 20 := by omega
theorem weighted_prefix_lt_three_halves : 203 * 2 < 3 * 140 := by omega
theorem noninteger_n28_endpoint_eq_three_halves : 210 * 2 = 3 * 140 := by omega
theorem noninteger_n_ge29_endpoint_lt : 217 * 2 < 3 * 145 := by omega
theorem E_lower_gt_quarter : 39 * 4 > 140 := by omega
theorem E_upper_lt_three_quarters : 203 * 4 < 3 * 280 := by omega
theorem odd_start_complement_gt_quarter : 19 * 4 > 40 := by omega
theorem one_minus_E_gt_quarter : 77 * 4 > 280 := by omega

theorem integer_prefix_monotone (n : Nat) (hn : 28 <= n) :
    7 * (n + 1) * 140 <= 203 * 5 * n := by omega

theorem noninteger_prefix_monotone (n : Nat) (hn : 29 <= n) :
    7 * (n + 2) * 145 <= 217 * 5 * n := by omega
