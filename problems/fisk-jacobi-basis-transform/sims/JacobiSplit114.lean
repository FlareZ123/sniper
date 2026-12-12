import Std

namespace JacobiSplit114

-- Euler integration cancels the positive-half Poisson factor.
-- The derivative of t^(lambda+l)/(1+t)^(2lambda+2l) has this numerator.
theorem euler_numerator (lam l t : Rat) :
    (lam+l)*(1+t)-(2*lam+2*l)*t = (lam+l)*(1-t) := by grind

-- Beta integration by parts on the parameter line beta=alpha+1.
theorem beta_derivative_numerator (a b l t : Rat) (h : b=a+1) :
    (b-1+l)*(1+t)-(a+b-1+2*l)*t = (b-1+l)*(1-t) := by grind

-- Positivity of the resulting row factor.
theorem beta_derivative_positive (a b l t : Rat) (ha : 0<a) (hb : b=a+1)
    (hl : 0<=l) (ht : t<1) :
    0 < (b-1+l)*(1+t)-(a+b-1+2*l)*t := by
  rw [beta_derivative_numerator a b l t hb]
  exact Rat.mul_pos (by grind) (by grind)

-- If the smaller parameter is at the sharp threshold, the larger is in
-- the all-order beta sufficient region (one larger threshold).
theorem shifted_threshold (alpha N : Rat) (h : N-2<=alpha) : N-1<=alpha+1 := by grind

#print axioms euler_numerator
#print axioms beta_derivative_numerator
#print axioms beta_derivative_positive
#print axioms shifted_threshold
end JacobiSplit114
