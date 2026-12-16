import Std

/-! Independent exact cross-multiplication of the three strict rational
margins in Agent32's p=1/2 quantitative theorem. -/

theorem theorem2_balanced_margin :
    59 * 1700 * 2^21 > 23 * 3600 * 2^21 + 23 * 3600 * 1700 := by decide

theorem theorem2_large_margin :
    12 * 244800 * 2^21 > 3381 * 845 * 2^21 + 46 * 845 * 244800 := by decide

theorem theorem2_small_margin :
    244800 * 2^21 > 3381 * 52 * 2^21 + 23 * 52 * 244800 := by decide
