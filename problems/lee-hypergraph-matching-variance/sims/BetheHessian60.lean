import Std

namespace BetheHessian60

-- Algebra behind the Cauchy--Schwarz allocation.
theorem denom_identity (k x y : Rat) :
    (1-x-y)*(1-k*y) + k*y*(1-y) = 1-x+(k*x-1)*y := by
  grind

theorem margin_identity (k x y : Rat) :
    k*x*(1-x)*(1-k*y) - (k*x-1)*(1-x+(k*x-1)*y) =
      (1-x)-(1+k*(k-2)*x)*y := by
  grind

-- Derivative numerator of the critical scalar ratio.
theorem derivative_identity (k A x : Rat) :
    k*A*x*(1-x) - (k-1)*(1+A*x)*(1-x) + x*(1+A*x) =
      (A+k)*x-(k-1) := by
  grind

-- For the scalar threshold A=k(k-2), derivative numerator factorizes.
theorem threshold_derivative (k x : Rat) :
    (k*(k-2)+k)*x-(k-1) = (k-1)*(k*x-1) := by
  grind

-- Jensen remainder after clearing positive denominators for f(y)=(1-ky)/(1-x+(kx-1)y).
-- For a linear fractional function N/D, the second-order tangent remainder is explicit.
theorem tangent_identity (k x a y : Rat) :
    (1-k*y)*(1-x+(k*x-1)*a)^2 -
      (1-k*a)*(1-x+(k*x-1)*a)*(1-x+(k*x-1)*y) +
      (k-1)*(y-a)*(1-x+(k*x-1)*y) =
      (k-1)*(k*x-1)*(y-a)^2 := by
  grind

-- Local low-occupancy capacity and weighted Cauchy--Schwarz.
theorem capacity_monotone (k x y : Rat) (hk : 1 <= k) (hxy : x <= y) :
    (1-x)*(1-k*y) <= (1-y)*(1-k*x) := by
  have h : 0 <= (k-1)*(y-x) := Rat.mul_nonneg (by grind) (by grind)
  have he : (1-y)*(1-k*x) - (1-x)*(1-k*y) = (k-1)*(y-x) := by grind
  grind

theorem square_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · exact Rat.pow_nonneg h
  · have h' : 0 <= -x := by grind
    have hs : 0 <= (-x)^2 := Rat.pow_nonneg h'
    have he : (-x)^2 = x^2 := by grind
    rwa [he] at hs

theorem cauchy_cleared (a b p q : Rat) :
    p*q*(a+b)^2 <= (q*a^2+p*b^2)*(p+q) := by
  have h := square_nonneg (q*a-p*b)
  have he : (q*a^2+p*b^2)*(p+q)-p*q*(a+b)^2 = (q*a-p*b)^2 := by grind
  grind

theorem tangent_nonnegative (k x a y : Rat) (hk : 1 <= k) (hx : 1 <= k*x) :
    0 <= (1-k*y)*(1-x+(k*x-1)*a)^2 -
      (1-k*a)*(1-x+(k*x-1)*a)*(1-x+(k*x-1)*y) +
      (k-1)*(y-a)*(1-x+(k*x-1)*y) := by
  rw [tangent_identity]
  exact Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (square_nonneg _)

-- Polynomial certificates of the sharp critical scalar inequality.
-- t=k*x-1; multiply by k^k after substituting x=(1+t)/k.
theorem critical3 (t : Rat) :
    (2+t)^3-4*(1+t)^2*(2-t) = t^2*(5*t+6) := by grind

theorem critical4 (t : Rat) :
    (3+2*t)^4-27*(1+t)^3*(3-t) = t^2*(43*t^2+96*t+54) := by grind

theorem critical5 (t : Rat) :
    (4+3*t)^5-256*(1+t)^4*(4-t) = t^2*(499*t^3+1620*t^2+1760*t+640) := by grind

theorem critical6 (t : Rat) :
    (5+4*t)^6-3125*(1+t)^5*(5-t) =
      t^2*(7221*t^4+30720*t^3+49125*t^2+35000*t+9375) := by grind

-- Threshold exact at the three previously missing ranks.
theorem rank3_unit : (3-1 : Nat)^(3-1) > (3-2 : Nat)^3 := by decide
theorem rank4_unit : (4-1 : Nat)^(4-1) > (4-2 : Nat)^4 := by decide
theorem rank5_unit : (5-1 : Nat)^(5-1) > (5-2 : Nat)^5 := by decide
theorem rank6_above : (6-1 : Nat)^(6-1) < (6-2 : Nat)^6 := by decide

end BetheHessian60
#print axioms BetheHessian60.denom_identity
#print axioms BetheHessian60.margin_identity
#print axioms BetheHessian60.derivative_identity
#print axioms BetheHessian60.threshold_derivative
#print axioms BetheHessian60.tangent_identity
#print axioms BetheHessian60.rank3_unit
#print axioms BetheHessian60.rank4_unit
#print axioms BetheHessian60.rank5_unit
#print axioms BetheHessian60.rank6_above
#print axioms BetheHessian60.capacity_monotone
#print axioms BetheHessian60.square_nonneg
#print axioms BetheHessian60.cauchy_cleared
#print axioms BetheHessian60.tangent_nonnegative
#print axioms BetheHessian60.critical3
#print axioms BetheHessian60.critical4
#print axioms BetheHessian60.critical5
#print axioms BetheHessian60.critical6
