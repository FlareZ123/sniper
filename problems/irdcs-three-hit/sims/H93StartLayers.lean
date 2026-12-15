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
  have hpos : 0 < a := ha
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

/-- Literal full-row length, with the extra hit determined by the remainder. -/
theorem full_row_length (n a d : Nat) (hd : 0 < d)
    (ha : 1 ≤ a) (had : a ≤ d) (hdn : d ≤ n) :
    (n - a) / d + 1 = n / d + (if a ≤ n % d then 1 else 0) := by
  have hdiv := Nat.div_add_mod n d
  rw [Nat.mul_comm d (n / d)] at hdiv
  have hr := Nat.mod_lt n hd
  have hq : 0 < n / d := Nat.div_pos hdn hd
  by_cases h : a ≤ n % d
  · rw [ite_eq_left h]
    have hu : (n / d + 1) * d = n / d * d + d := by
      rw [Nat.add_mul, Nat.one_mul]
    have hlo : n / d * d ≤ n - a := by omega
    have hhi : n - a < (n / d + 1) * d := by rw [hu]; omega
    rw [Nat.div_eq_of_lt_le hlo hhi]
  · rw [ite_eq_right h]
    have hp : n / d - 1 + 1 = n / d := by omega
    have hm : (n / d - 1) * d + d = n / d * d := by
      calc
        (n / d - 1) * d + d = (n / d - 1 + 1) * d := by
          rw [Nat.add_mul, Nat.one_mul]
        _ = n / d * d := by rw [hp]
    have hlo : (n / d - 1) * d ≤ n - a := by omega
    have hhi : n - a < (n / d - 1 + 1) * d := by rw [hp]; omega
    rw [Nat.div_eq_of_lt_le hlo hhi]
    omega

/-- The 278 mandatory H93 middle moduli, in increasing order. -/
def middleFloorLengths : List Nat :=
  (List.range 278).map (fun i => 2000 / (i + 223))

set_option maxRecDepth 4096 in
/-- Modulus 400 belongs to the five-hit floor band, not the four-hit band. -/
theorem h93_middle_floor_histogram :
    middleFloorLengths.count 8 = 28 ∧ middleFloorLengths.count 7 = 35 ∧
    middleFloorLengths.count 6 = 48 ∧ middleFloorLengths.count 5 = 67 ∧
    middleFloorLengths.count 4 = 100 := by decide

set_option maxRecDepth 4096 in
theorem h93_middle_floor_sum : middleFloorLengths.sum = 1492 := by decide

set_option maxRecDepth 4096 in
/-- The admissible longer middle moduli are exactly 251..399 and 401..499. -/
theorem h93_long_eligible_moduli :
    ((List.range 278).map (fun i => i + 223)).filter
      (fun d => decide (2000 / d < 8 ∧ 0 < 2000 % d)) =
    (List.range 149).map (fun i => i + 251) ++
      (List.range 99).map (fun i => i + 401) := by decide

/-- The exact point budget forces 100 longer middle rows, never 101. -/
theorem h93_long_middle_quota (m : Nat)
    (h : 36 + middleFloorLengths.sum + 372 + m = 2000) : m = 100 := by
  rw [h93_middle_floor_sum] at h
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
