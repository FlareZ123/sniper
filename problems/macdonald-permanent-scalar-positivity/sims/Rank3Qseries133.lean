import Lean

/-!
Exact rational parameter checks for the sharpened rank-three strip.
The analytic q-Gauss identity is proved in the companion manuscript; this file
checks explicit parameter inclusions by cross-multiplying positive denominators.
-/

theorem q_tenth_example_in_rank3_strip :
    20 ≤ 21 ∧ 21 * 11 ≤ 2000 ∧ 11 < 100 := by
  decide

theorem q_half_endpoint_in_rank3_strip :
    3 ≤ 4 ∧ 3 * 1 = 1 * 3 ∧ 3 < 4 := by
  decide
