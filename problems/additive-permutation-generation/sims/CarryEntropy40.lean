import Std

namespace CarryEntropy40

-- Algebra behind the stopped-mass bound. Analytic positivity and
-- the entropy/probability steps are in the manuscript, not formalized.
theorem lowerGap (t m : Rat) :
    2*t*t/3 - (t*m - 3*m*m/8) = 3/8*(m-4*t/3)*(m-4*t/3) := by
  grind

-- Exact common tangents to the two quadratic stop-loss bounds.
theorem lowTangent (t : Rat) :
    2*t*t/3 - (t/7 - 3/392) = 2/3*(t-3/28)*(t-3/28) := by
  grind
theorem highTangent (t : Rat) :
    t - 3/8 + 3*(1/2-t)*(1/2-t) - (t/7 - 3/392) =
      3*(t-5/14)*(t-5/14) := by
  grind

theorem lawMass : (4/3:Rat)*(3/28) + 6*(1/2-5/14) = 1 := by grind

theorem lawMean : (2/3:Rat)*(3/28)*(3/28) + 3*((1/2)*(1/2)-(5/14)*(5/14)) = 3/8 := by grind

-- The coefficient cancellation after conditioning on the literal input.
theorem lossCancellation (m a b k : Rat) :
    2*a + 2*b + (m-3)*k - m*(k-2/3) =
      2*a + 2*b + 2*m/3 - 3*k := by grind

theorem radix13Coefficient (log13 log2 log3 v : Rat) :
    (13*log13+20+3+2*(2*(2*log2-3/4*log3)+3/4*log2)+20/3-3*(5/8+log2/4+v/3))/10 =
    (13*log13+667/24+35/4*log2-3*log3-v)/10 := by grind

end CarryEntropy40
#print axioms CarryEntropy40.lowerGap
#print axioms CarryEntropy40.lowTangent
#print axioms CarryEntropy40.highTangent
#print axioms CarryEntropy40.lawMass
#print axioms CarryEntropy40.lawMean
#print axioms CarryEntropy40.lossCancellation
#print axioms CarryEntropy40.radix13Coefficient
