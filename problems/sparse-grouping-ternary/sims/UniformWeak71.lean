import Std

namespace UniformWeak71

-- Scalar numerical closure of the stopping-time variance recurrence.
theorem varianceClosure (v w : Rat) (hv : v ≤ 28) (hw : w ≤ 4/9) :
    v + 64*w ≤ 64 := by grind

-- Coefficient for the retained stopping intervals.
theorem stopCoefficient (a : Rat) (_ha : 0 ≤ a) (hb : a ≤ 1/24) :
    1+8*a ≤ 4/3 := by grind

-- Overshoot bound (relative to alpha).
theorem overshoot (a : Rat) (_ha : 0 ≤ a) (hb : a ≤ 1/24) :
    7+12*a ≤ 8 := by grind

-- Prefix discrepancy fixed-point bound.
theorem prefixStep (eta tail : Rat) :
    2*eta + (3/4)*(8*eta + tail) = 8*eta + (3/4)*tail := by grind

-- Weighted between-means variance, total stopped length at most a quarter.
theorem betweenMeans (q : Rat) (_hq : 0 ≤ q) (hQ : q ≤ 1/4) :
    16*(1-q) + 64*q ≤ 28 := by grind

-- Bound the numerical constant in the Hellinger deficit.
theorem smallEtaConstants : (15488 : Rat) * (1/4096)^2 ≤ 1/2 ∧
    (22 : Rat) / 4096 ≤ 1/24 ∧ (2 : Rat)*15488 ≤ 31000 := by grind

theorem sharpenedConstants :
    (15488 : Rat)*(1/4096)^2 ≤ 1/101 ∧
    (101/100 : Rat)*15488 ≤ 16000 ∧
    (1 : Rat)-150/4096 ≥ 24/25 ∧
    (4095/4096 : Rat)^2 ≥ 99/100 ∧
    ((24/25 : Rat)*(99/100))^2/384 ≥ 1/432 ∧
    (432 : Nat)^3 ≤ 10000^2 := by grind

#print axioms varianceClosure
#print axioms stopCoefficient
#print axioms overshoot
#print axioms prefixStep
#print axioms betweenMeans
#print axioms smallEtaConstants
#print axioms sharpenedConstants
end UniformWeak71
