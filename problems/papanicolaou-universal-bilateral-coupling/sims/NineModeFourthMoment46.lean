import Lean

/-! Exact arithmetic for the nine-frequency support
    {52,54,55,58,60,71,82,86,-259}. -/

theorem support_A_sum : 52 + 54 + 71 + 82 = 259 := by decide
theorem support_B_sum : 55 + 58 + 60 + 86 = 259 := by decide
theorem support_A_square_sum : 52^2 + 54^2 + 71^2 + 82^2 = 17385 := by decide
theorem support_B_square_sum : 55^2 + 58^2 + 60^2 + 86^2 = 17385 := by decide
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

/-- If the two return monomials cancel in the first mean, their distinct
    integer fourth-moment coefficients cannot cancel in the next selected mean. -/
theorem two_term_no_common_zero_int (x y : Int) (hx : x ≠ 0)
    (hfirst : x + y = 0) :
    -40768937912 * x + -40765559096 * y ≠ 0 := by
  omega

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
