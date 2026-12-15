import Lean

namespace IRDCS.H93

theorem low_second_term_gt_224 (a d : Nat)
    (hd : d ≤ 222)
    (nine_hit_upper : 2000 < a + 9 * d) :
    224 < a + d := by omega

theorem low_second_term_le_444 (a d : Nat)
    (had : a ≤ d)
    (hd : d ≤ 222) :
    a + d ≤ 444 := by omega

theorem low_third_term_gt_446 (a d : Nat)
    (hd : d ≤ 222)
    (nine_hit_upper : 2000 < a + 9 * d) :
    446 < a + 2 * d := by omega

theorem nonlow_second_term_gt_223 (a d : Nat)
    (ha : 1 ≤ a)
    (hd : 223 ≤ d) :
    223 < a + d := by omega

theorem nonlow_third_term_gt_446 (a d : Nat)
    (ha : 1 ≤ a)
    (hd : 223 ≤ d) :
    446 < a + 2 * d := by omega

theorem all_h93_third_terms_gt_446 (a d : Nat)
    (ha : 1 ≤ a)
    (hdlo : 201 ≤ d)
    (hdhi : d ≤ 629)
    (low_nine_hit : d ≤ 222 → 2000 < a + 9 * d) :
    446 < a + 2 * d := by
  by_cases h : d ≤ 222
  · exact low_third_term_gt_446 a d h (low_nine_hit h)
  · have hd : 223 ≤ d := by omega
    exact nonlow_third_term_gt_446 a d ha hd

theorem all_h93_starts_le_500 (a d : Nat)
    (ha : 1 ≤ a)
    (had : a ≤ d)
    (hdlo : 201 ≤ d)
    (hdhi : d ≤ 629)
    (high_four_hit : 501 ≤ d → a + 3 * d ≤ 2000) :
    a ≤ 500 := by
  by_cases h : d ≤ 500
  · omega
  · have hh : 501 ≤ d := by omega
    have hh4 := high_four_hit hh
    omega

theorem second_term_count_bounds (t sMid sHigh : Nat)
    (hBand : t + sMid = 223)
    (hExtra : sMid + sHigh = 152)
    (hHigh : sHigh ≤ 54) :
    71 ≤ t ∧ t ≤ 125 := by omega

theorem middle_second_term_count_bounds (t m : Nat)
    (hSplit : t = 4 + m)
    (htLo : 71 ≤ t)
    (htHi : t ≤ 125) :
    67 ≤ m ∧ m ≤ 121 := by omega

end IRDCS.H93
