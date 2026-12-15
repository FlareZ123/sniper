import Std

namespace ArithmeticSchatten3

-- Exact denominator-cleared scalar polynomials used at q = 4/3.
def A (u : Rat) := 1+u^3
def Z (u : Rat) := 1+u^4
def B (u : Rat) := 1-u^3
def C (u : Rat) := 1-u
def P (u : Rat) := u^10+4*u^9+7*u^8+12*u^7+9*u^6+8*u^5+9*u^4+12*u^3+7*u^2+4*u+1

theorem endpointOne (u : Rat) :
  B u ^ 2 * A u ^ 2 * Z u - C u * B u * A u ^ 4 - 12*u^5*C u ^ 2*Z u
    = u*C u ^ 4*P u := by
  unfold A Z B C P
  grind

theorem endpointTwo (u : Rat) :
  Z u ^ 2 - C u*B u*Z u - C u ^ 2*u^3 = u*A u ^ 2 := by
  unfold A Z B C
  grind

theorem endpointThree (u : Rat) :
  B u ^ 2*Z u ^ 2 - C u*B u*A u ^ 2*Z u - 2*u^3*C u*B u*(Z u-C u*B u)
    = u*C u ^ 4*(1+u)^3*(1+u+u^2)*A u := by
  unfold A Z B C
  grind

-- Convex interpolation in z = c^2 and affine determinant dependence on x^2.
theorem affineNonnegative (lo hi w : Rat) (hlo : 0 ≤ lo) (hhi : 0 ≤ hi)
    (hw : 0 ≤ w) (hw1 : w ≤ 1) : 0 ≤ (1-w)*lo+w*hi := by
  have h : 0 ≤ 1-w := by grind
  have h1 := Rat.mul_nonneg h hlo
  have h2 := Rat.mul_nonneg hw hhi
  grind

-- Completing squares in a generic second directional derivative.
theorem completeSquare (a b x : Rat) :
  a*(x+b)^2 = a*x^2+2*a*b*x+a*b^2 := by grind

#print axioms endpointOne
#print axioms endpointTwo
#print axioms endpointThree
#print axioms affineNonnegative
#print axioms completeSquare
end ArithmeticSchatten3
