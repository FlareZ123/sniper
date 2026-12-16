import Std

namespace AbelianOrbit15

-- The endpoint base H_3 > A(H_1+H_2), after clearing denominators.
theorem endpointBase (a : Int) (ha : 4 ≤ a) : 0 < 3*a*a-12*a+2 := by
  have h : 0 ≤ a * (a-4) := Int.mul_nonneg (by omega) (by omega)
  grind

-- The induction growth factor from r ≥ 4, A ≥ 4.
theorem largeGrowth (a r : Int) (ha : 4 ≤ a) (hr : 4 ≤ r) :
    (a+1)*r ≤ (2*a-1)*(r-1) := by
  have h : 0 ≤ (a-2)*(r-4) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Central-binomial growth for the A=2 induction.
theorem centralGrowth (r : Int) (hr : 6 ≤ r) :
    3*r*r ≤ (4*r-2)*(r-1) := by
  have h : 0 ≤ r*(r-6) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Interior Vandermonde bound is strictly greater than 5A/2.
theorem interiorGrowth (a : Int) (ha : 4 ≤ a) :
    45*a < 17*a*(a-1) := by
  have h : 0 ≤ a*(a-4) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Small exact inequalities after clearing denominators.
theorem smallBases :
    (4*231 : Nat) < 2*495 ∧
    (7007*7 : Nat) < 3432*15 ∧
    (2*(2*15+3*15+20*5+252*3) : Nat) < 154*15 ∧
    (2*(2+3)*2 : Nat) < 35 := by decide

#print axioms endpointBase
#print axioms largeGrowth
#print axioms centralGrowth
#print axioms interiorGrowth
#print axioms smallBases
end AbelianOrbit15
