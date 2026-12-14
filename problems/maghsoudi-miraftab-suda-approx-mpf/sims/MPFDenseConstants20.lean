import Std

/-! Exact integer audits for the strengthened MPF random-graph bound.
The combinatorial proof is in the accompanying research note; these checks
certify the numerical inequalities used in its three counting cases. -/

theorem rectangle_error_threshold : 1 < 2 := by decide

theorem balanced_partition_margin :
    14 * 2^15 + 29 < 255 * 2^11 := by decide

theorem large_packing_margin :
    13 * 2^16 + 58 < 7 * 2^17 := by decide

theorem small_packing_margin :
    2^25 + 6 * 2^22 + 13 * 2^16 + 30 < 2^26 := by decide

theorem sparse_factor_count_threshold :
    33 < 2^6 := by decide

theorem packing_log_gain : 162 < 256 := by decide
