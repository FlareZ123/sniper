import Std
namespace ZigzagSquareTail12

-- The strict gap when q_h>0 and its tail hazard is <=19h/(20m).
theorem positiveGap (m h : Int) :
    m*(20*m-19*h)-20*m*(m-h)=m*h := by grind

-- The negative-q small-index gap after adding at least 1/(12h) relative mass.
theorem negativeGap (m h : Int) :
    m*(12*h+1)-12*h*(m-h)=m+12*h*h := by grind

-- The partial-fraction bound for tan(z)/z, with u the square of 2z/pi.
theorem tangentTerm (r u v : Int) (hr : 1 ≤ r) (hu : 0 ≤ u) :
    r*r*(v-u) ≤ r*r*v-u := by
  have h1 : 0 ≤ (r-1)*(r+1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ u*(r*r-1) := Int.mul_nonneg hu (by grind)
  grind

-- Clearing the factor 1-3^(-2h-3) against the Euler ratio's extra factor.
theorem eulerSlack (h p : Int) (hh : 1 ≤ h) (hp : 2*h+1 ≤ p) :
    (2*h+1)*(p-1) ≥ 2*h*p := by grind

-- The leading-degree denominator after a Q-endpoint word is converted to t.
theorem quadraticConversion (t A C : Int) :
    4*A*A*(t*t+t)+A*A*C = C*(t+A)*(t+A)+(4*A-2*C)*t*(t+A)+(4*A*A-4*A+C)*t*t := by grind

#print axioms positiveGap
#print axioms negativeGap
#print axioms tangentTerm
#print axioms eulerSlack
#print axioms quadraticConversion
end ZigzagSquareTail12
