import Lean

/-! Exact arithmetic for the arbitrary-cardinality family. -/

theorem support_A_sum : 52 + 54 + 71 + 82 = 259 := by decide
theorem support_B_sum : 55 + 58 + 60 + 86 = 259 := by decide
theorem support_A_square_sum : 52^2 + 54^2 + 71^2 + 82^2 = 17385 := by decide
theorem support_B_square_sum : 55^2 + 58^2 + 60^2 + 86^2 = 17385 := by decide
theorem support_A_cube_gap :
    52^3 + 54^3 + 71^3 + 82^3 -
      (55^3 + 58^3 + 60^3 + 86^3) = -6192 := by decide
theorem support_A_fourth_sum : 52^4 + 54^4 + 71^4 + 82^4 = 86438529 := by decide
theorem support_B_fourth_sum : 55^4 + 58^4 + 60^4 + 86^4 = 88127937 := by decide

theorem return_square_sum : 17385 + 259^2 = 84466 := by decide
theorem return_A_fourth_sum : 86438529 + 259^4 = 4586299090 := by decide
theorem return_B_fourth_sum : 88127937 + 259^4 = 4587988498 := by decide

theorem fourth_moment_gap :
    (-7 * 84466^2 + 2 * 4586299090 : Int) -
      (-7 * 84466^2 + 2 * 4587988498) = -3378816 := by decide

theorem first_mean_scale : 14 * 120 = 1680 := by decide
theorem fourth_mean_scale : 924 * 120 / (5 * 4) = 5544 := by decide

theorem fourth_mean_nonzero_at_first_cancellation :
    462 * ((-7 * 84466^2 + 2 * 4586299090) -
      (-7 * 84466^2 + 2 * 4587988498)) = -1561012992 := by decide

theorem two_term_no_common_zero_int (x y : Int) (hx : x ≠ 0)
    (hfirst : x + y = 0) :
    -40768937912 * x + -40765559096 * y ≠ 0 := by
  omega

theorem affine_scale_fourth_gap_negative (c t : Int) (hc : 0 < c) (ht : 0 <= t) :
    -1689408 * c^4 - 24768 * c^3 * t < 0 := by
  have hc3 : 0 < c^3 := Int.pow_pos hc
  have hc4 : 0 < c^4 := Int.pow_pos hc
  have hfirst : 0 < 1689408 * c^4 := Int.mul_pos (by decide) hc4
  have hsecond : 0 <= 24768 * c^3 * t :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.le_of_lt hc3)) ht
  have hsum : 0 < 1689408 * c^4 + 24768 * c^3 * t :=
    Int.add_pos_of_pos_of_nonneg hfirst hsecond
  omega

theorem affine_scale_h13_gap_negative (c t : Int) (hc : 0 < c) (ht : 0 <= t) :
    924 * (-1689408 * c^4 - 24768 * c^3 * t) < 0 :=
  Int.mul_neg_of_pos_of_neg (by decide) (affine_scale_fourth_gap_negative c t hc ht)

theorem one_negative_short_bound (c t : Int) (hc : 0 < c) (ht : 0 <= t) :
    3 * (86*c + t) < 259*c + 4*t := by omega

theorem one_negative_long_bound (c t : Int) (hc : 0 < c) (ht : 0 <= t) :
    259*c + 4*t < 5 * (52*c + t) := by omega

theorem multiple_negative_bound (c t : Int) (hc : 0 < c) (ht : 0 <= t) :
    5 * (86*c + t) < 2 * (259*c + 4*t) := by omega

theorem one_negative_short_bound_with_spectators (q c t : Int)
    (hq : 0 <= q) (hc : 4*q < c) (ht : 0 <= t) :
    3 * (86*c + t + q) < 259*c + 4*t := by omega

theorem multiple_negative_bound_with_spectators (q c t : Int)
    (hq : 0 <= q) (hc : 4*q < c) (ht : 0 <= t) :
    5 * (86*c + t + q) < 2 * (259*c + 4*t) := by omega

theorem extra_offset_sum_not_multiple (q c j : Nat)
    (hc : 4*q < c) (hj : 0 < j) (hjmax : j <= 4*q) :
    ¬ c ∣ j := by
  exact Nat.not_dvd_of_pos_of_lt hj (by omega)

def positiveOffsets : List Nat := [0,2,3,6,8,19,30,34]

def sortedFourTuples : List (Nat × Nat × Nat × Nat) :=
  positiveOffsets.flatMap (fun a =>
    (positiveOffsets.filter (fun b => a <= b)).flatMap (fun b =>
      (positiveOffsets.filter (fun c => b <= c)).flatMap (fun c =>
        (positiveOffsets.filter (fun d => c <= d)).map (fun d => (a,b,c,d)))) )

def fourSum51 : List (Nat × Nat × Nat × Nat) :=
  sortedFourTuples.filter (fun t =>
    let (a,b,c,d) := t
    a + b + c + d == 51)

theorem exact_four_positive_representations :
    fourSum51 = [(0,2,19,30),(3,6,8,34)] := by decide
