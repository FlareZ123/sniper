import Std.Tactic

/-! Exact integer-scaled signs for the algebraic threshold in
PerimeterChainAngle136.md. The trigonometric reduction is proved in prose. -/
namespace PerimeterChainAngle136

def thresholdNum (x : Int) : Int :=
  2*x^3 + 2*x^2*10000 - 2*x*10000^2 - 10000^3

theorem threshold_left_sign : thresholdNum 8546 < 0 := by decide
theorem threshold_right_sign : 0 < thresholdNum 8547 := by decide

#print axioms threshold_left_sign
#print axioms threshold_right_sign
end PerimeterChainAngle136
