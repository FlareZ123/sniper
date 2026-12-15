import Std.Tactic

namespace PhaseGlobal69

-- All numbers are exact rational constants in the written Gamma-cut argument.
theorem lowerGammaMass : (1/2 : Rat) / ((10/9)^2) = 81/200 := by decide +kernel

theorem firstCaseStrict : (7/6 : Rat) * (81/200) > 4/9 := by decide +kernel

theorem secondCaseStrict : (7/6 : Rat) * (81/200) > 2/9 := by decide +kernel

theorem firstCaseUpper : (2 : Rat) * (3/2) * (1/9) * (1 + 1/3) = 4/9 := by decide +kernel

theorem secondCaseUpper : (2 : Rat) * (1/9) = 2/9 := by decide +kernel

theorem timePower : (9/2 : Rat)^3 > 9^2 := by decide +kernel

theorem gammaDerivativeGap : -(3/2 : Rat) + 1/3 = -(7/6) := by decide +kernel

theorem netDerivative (p q : Rat) (hp : p ≤ -(7/6)*(81/200))
    (hq : q ≤ 4/9) : p + q < 0 := by
  grind

#print axioms lowerGammaMass
#print axioms firstCaseStrict
#print axioms secondCaseStrict
#print axioms firstCaseUpper
#print axioms secondCaseUpper
#print axioms timePower
#print axioms gammaDerivativeGap
#print axioms netDerivative
end PhaseGlobal69
