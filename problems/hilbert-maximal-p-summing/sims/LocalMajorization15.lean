import Std

-- Algebra behind the second-order singular-value loss.
theorem lossCancellation (a b : Rat) :
    -(a+b) - (a-b) = -2*a := by grind

-- No division-by-small-gap issue: the numerator factors exactly.
theorem squareGap (a b : Rat) : a^2-b^2=(a-b)*(a+b) := by grind

theorem lossGapCleared (a b : Rat) :
    ((a+b)*(a+b)+(a-b)*(a+b)) = 2*a*(a+b) := by grind

-- One-factor log-ratio contribution, after clearing denominators.
theorem logRatioAlgebra (x y : Rat) :
    (y-x)*(y+x)^2 = (y^2-x^2)*(x+y) := by grind

-- tanh-addition monotonicity on [0,1] after clearing the positive denominator.
theorem productRatioMonotone (q r : Rat) (hq : 0 ≤ q) (hq1 : q ≤ 1) (hr : 0 ≤ r) :
    q*(1+q*r) ≤ q+r := by
  have h1 : 0 ≤ 1-q := by grind
  have h2 : 0 ≤ 1+q := by grind
  have h3 : 0 ≤ (1-q)*(1+q) := Rat.mul_nonneg h1 h2
  have h4 : 0 ≤ r*((1-q)*(1+q)) := Rat.mul_nonneg hr h3
  grind

theorem covarianceSplit (s a b : Rat) : s*(a+b)-a=s*b-(1-s)*a := by grind

#print axioms lossCancellation
#print axioms squareGap
#print axioms lossGapCleared
#print axioms logRatioAlgebra
#print axioms productRatioMonotone
#print axioms covarianceSplit
