import Lean

/-!
Exact rational inclusion checks for representative points in the q-Gauss
beyond-kernel strips. The q-Gauss summation and analytic transport theorem are
proved in the accompanying research note, not formalized in this file.
-/

theorem rank3_q_half_endpoint :
    3 ≤ 4 ∧ 3 * 1 = 1 * 3 ∧ 3 < 4 := by
  decide

theorem rank4_q_sevenths_t_point_four_one :
    343 ≤ 410 ∧ 41 * 17 ≤ 700 ∧ 833 < 1000 := by
  decide

theorem rank5_q_eightyfive_hundredths_t_point_fiftysix :
    83521 ≤ 89600 ∧ 244902 ≤ 245650 ∧ 297381 < 320000 := by
  decide

theorem rank3_q_three_quarters_t_point_four_two_five :
    63 < 64 ∧ 27 * 40 ≤ 17 * 64 ∧ 17 * 7 ≤ 120 := by
  decide

theorem rank6_q_nine_t_point_six_three :
    59049 ≤ 63000 ∧ 216657 ≤ 218700 ∧ 92853 < 100000 := by
  decide

theorem rank4_ladder_q_sevenths :
    833 < 1000 ∧ 1533 < 2000 := by
  decide

theorem rank5_ladder_q_eightyfive :
    297381 < 320000 ∧ 433381 < 480000 := by
  decide

theorem rank6_ladder_q_nine :
    92853 < 100000 ∧ 368559 < 400000 := by
  decide
