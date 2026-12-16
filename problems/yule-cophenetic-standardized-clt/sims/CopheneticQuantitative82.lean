import Lean

namespace CopheneticQuantitative82

-- Generating function for q(x) = x(x+1)/2: coefficient identity for q^2.
-- Multiply its series by (1-z)^5, including the x>=5 tail.
def twiceQ (x : Int) : Int := x*(x+1)
theorem fourthDifference (x : Int) :
  twiceQ x ^ 2 - 5 * twiceQ (x-1) ^ 2 + 10 * twiceQ (x-2) ^ 2 -
    10 * twiceQ (x-3) ^ 2 + 5 * twiceQ (x-4) ^ 2 - twiceQ (x-5) ^ 2 = 0 := by
  unfold twiceQ
  grind

theorem firstCoefficients :
  twiceQ 0 ^ 2 = 0 ∧ twiceQ 1 ^ 2 = 4 ∧
  twiceQ 2 ^ 2 - 5 * twiceQ 1 ^ 2 = 16 ∧
  twiceQ 3 ^ 2 - 5 * twiceQ 2 ^ 2 + 10 * twiceQ 1 ^ 2 = 4 ∧
  twiceQ 4 ^ 2 - 5 * twiceQ 3 ^ 2 + 10 * twiceQ 2 ^ 2 - 10 * twiceQ 1 ^ 2 = 0 := by
  decide

-- Variance derived from the generating-function second moment.
theorem generatingVariance (k m : Int) :
  (k+1)*((k+m+1)*(k+m+2)+(k+3)*(k+m+1)*(m-1)+(m-1)*(m-2))
  - (k+m)*m*(k+2)*(k+3) = (k+m+1)*(m-1)*(k-1) := by grind

-- Finite mean-square coefficient ratio and continuum comparison factors.
theorem squareRatio (k : Int) : (k+2)*(k+3) = k*(k-1) + 6*(k-1) + 12 := by grind

theorem denomCompare (k : Int) : (k-1)*(k+2)*(k+3) = k^3+4*k^2+k-6 := by grind

theorem pairProductSquare (a b : Int) : (a+b)^2-a^2-b^2=2*a*b := by grind

-- Antiderivative integrand, after t=z^2 and the inner integration.
theorem cubicDivision (z : Int) : z^3*(1-z)=(-z^3+2*z^2-2*z+2)*(1+z)-2 := by grind

#print axioms fourthDifference
#print axioms firstCoefficients
#print axioms generatingVariance
#print axioms squareRatio
#print axioms denomCompare
#print axioms pairProductSquare
#print axioms cubicDivision

end CopheneticQuantitative82
