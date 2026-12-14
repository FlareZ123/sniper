import Std

/-- The arithmetic cutoffs used by the affine-plane collision argument. -/
theorem cauchy_cutoffs :
    7 * 208 > 16 * 81 ∧
    9 * 191 > 16 * 98 ∧
    11 * 174 > 16 * 115 ∧
    14 * 157 > 16 * 132 ∧
    18 * 140 > 16 * 149 := by decide

/-- Small cases use the elementary bound sum (M-r_t) on pair collisions. -/
theorem small_case_cuts :
    (17 * 6 - (17 * 4 + 13) > 6 * 5 / 2) ∧
    (17 * 6 - (17 * 5 + 0) > 6 * 5 / 2) ∧
    (17 * 7 - (17 * 5 + 12) > 7 * 6 / 2) ∧
    (17 * 8 - (17 * 5 + 13) > 8 * 7 / 2) ∧
    (17 * 9 - (17 * 6 + 10) > 9 * 8 / 2) ∧
    (17 * 10 - (17 * 6 + 13) > 10 * 9 / 2) ∧
    (17 * 11 - (17 * 7 + 4) > 11 * 10 / 2) ∧
    (17 * 12 - (17 * 7 + 13) > 12 * 11 / 2) ∧
    (17 * 13 - (17 * 7 + 13) > 13 * 12 / 2) ∧
    (17 * 14 - (17 * 8 + 3) > 14 * 13 / 2) ∧
    (17 * 15 - (17 * 8 + 12) > 15 * 14 / 2) ∧
    (17 * 16 - (17 * 8 + 13) > 16 * 15 / 2) ∧
    (17 * 17 - (17 * 8 + 13) > 17 * 16 / 2) := by decide

#print axioms cauchy_cutoffs
#print axioms small_case_cuts
