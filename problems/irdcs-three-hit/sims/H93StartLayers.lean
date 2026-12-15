import Lean

namespace IRDCS.H93

/-- A nine-hit low-band row has its second term at least 225. -/
theorem low_second_term_gt_224 (a d : Nat)
    (hd : d ≤ 222)
    (nine_hit_upper : 2000 < a + 9 * d) :
    224 < a + d := by
  omega

/-- A nine-hit low-band row has its second term at most 444. -/
theorem low_second_term_le_444 (a d : Nat)
    (had : a ≤ d)
    (hd : d ≤ 222) :
    a + d ≤ 444 := by
  omega

/-- A low-band row's third term is at least 447. -/
theorem low_third_term_gt_446 (a d : Nat)
    (hd : d ≤ 222)
    (nine_hit_upper : 2000 < a + 9 * d) :
    446 < a + 2 * d := by
  omega

/-- Middle- and high-band rows have their second term above 223. -/
theorem nonlow_second_term_gt_223 (a d : Nat)
    (ha : 1 ≤ a)
    (hd : 223 ≤ d) :
    223 < a + d := by
  omega

/-- Middle- and high-band rows have their third term at least 447. -/
theorem nonlow_third_term_gt_446 (a d : Nat)
    (ha : 1 ≤ a)
    (hd : 223 ≤ d) :
    446 < a + 2 * d := by
  omega

/-- Every third term in the H93/H94 bands is at least 447. -/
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

/-- All starts are at most 500 when high-band rows have four terms. -/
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

/-- The interval [224,446] splits into starts and second terms. -/
theorem second_term_count_bounds (t sMid sHigh : Nat)
    (hBand : t + sMid = 223)
    (hExtra : sMid + sHigh = 152)
    (hHigh : sHigh ≤ 54) :
    71 ≤ t ∧ t ≤ 125 := by
  omega

/-- Four low rows account for four of the second terms in [224,446]. -/
theorem middle_second_term_count_bounds (t m : Nat)
    (hSplit : t = 4 + m)
    (htLo : 71 ≤ t)
    (htHi : t ≤ 125) :
    67 ≤ m ∧ m ≤ 121 := by
  omega

/-- The finite middle-band floor-length sum. -/
def middleFloorSum : Nat :=
  ((List.range 278).map (fun i => 2000 / (i + 223))).sum

theorem middle_floor_sum_eq_1491 : middleFloorSum = 1491 := by
  decide

/-- The H93 length budget forces exactly 101 longer middle rows. -/
theorem h93_long_middle_rows_eq_101 (longRows : Nat)
    (budget : 36 + middleFloorSum + 372 + longRows = 2000) :
    longRows = 101 := by
  rw [middle_floor_sum_eq_1491] at budget
  omega

end IRDCS.H93
