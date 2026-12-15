import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 1000000

-- Exact power comparisons for the phase-root brackets.
theorem radialBInfinity : (11 : Nat)^11 < 7^14 := by decide
theorem radialB4 : (31 : Nat)^31 * 4^192 < 17^34 * 3^96 * 6^96 := by decide
theorem radialB8 : (19 : Nat)^19 * 8^240 < 11^22 * 7^140 * 10^100 := by decide

-- Using exp(1) < 11/4, these clear the three logarithmic moment margins.
theorem radialMoment4 : (9 : Nat)^3 * 11^20 < 7936^3 * 4^20 := by decide
theorem radialMoment8 : (11 : Nat)^11 < 475^2 * 4^11 := by decide
theorem radialMomentLarge : (11 : Nat)^29 < 176^6 * 4^29 := by decide

-- Cleared numerator on the middle interval; coefficients except linear
-- are positive in the domain 0 < B < 1, giving strict convexity in v >= 0.
theorem radialDensityNumerator (v B : Int) :
  B * (1-v) * (1+v)^3 + v * (3*v-1) * (1+v)^2 - 2*v*(1-v)^2 =
  (3-B)*v^4 + (3-2*B)*v^3 + 5*v^2 + (2*B-3)*v+B := by
  grind

-- Clearing the positive denominator of the two-node interpolation remainder.
theorem radialStieltjesRemainder (r a c v : Int) :
  v*(r+a)*(r+c) - r*v*(r+v) - a*c*(r+v) = -r*(v-a)*(v-c) := by
  grind

#print axioms radialBInfinity
#print axioms radialB4
#print axioms radialB8
#print axioms radialMoment4
#print axioms radialMoment8
#print axioms radialMomentLarge
#print axioms radialDensityNumerator
#print axioms radialStieltjesRemainder
