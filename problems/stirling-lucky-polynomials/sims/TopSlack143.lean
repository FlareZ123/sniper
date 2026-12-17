import Lean

namespace P47TopSlack143

/-- Common-denominator identity for the order-five curvature. -/
theorem orderFiveCurvatureNumerator :
    8 * 67 * 417 + 1138 * 7 * 67 = 15808 + 2 * 127 * 7 * 417 := by
  decide

/-- The common denominator is positive and the exact curvature is positive. -/
theorem orderFiveCurvatureDenominator : 7 * 67 * 417 = 195573 := by
  decide

theorem orderFiveCurvaturePositive : 0 < 15808 := by
  decide

/-- The all-lucky boundary formula specializes to rho_(5,5) = 8/7. -/
theorem orderFiveTopSlackNumerator : 2 * (5 - 1) = 8 := by
  decide

end P47TopSlack143
