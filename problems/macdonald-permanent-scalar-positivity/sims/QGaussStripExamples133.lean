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
