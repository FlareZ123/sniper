import Std

namespace TwoVertex123

-- A T=z, B/A=r, C/A=h, x=X^{-1}. Clearing the three nonempty-layer
-- denominators in the chain formula gives this integral polynomial.
def numerator (x r h z : Int) : Int :=
  1 - x*(1+r+2*h-x*h)*z + (-r*(1-2*x)+x*h*(1+r))*z^2 - x^2*r*h*z^3

def clearedChains (x r h z : Int) : Int :=
  (1-z)*(1-r*z)*(1-h*z)
  +(1-x)*z*(1-r*z)*(1-h*z)
  +(1-x)*r*z*(1-z)*(1-h*z)
  +(1-x)^2*h*z*(1-z)*(1-r*z)
  +(1-x)^2*h*z^2*(1-r*z)
  +(1-x)^2*r*h*z^2*(1-z)

theorem chain_numerator (x r h z : Int) : clearedChains x r h z = numerator x r h z := by
  unfold clearedChains numerator
  grind

-- In the equal multiplicity case A=B, the cancellation is exact.
def equalNumerator (x h z : Int) : Int :=
  1+(1-2*x-2*x*h+x^2*h)*z+x^2*h*z^2

theorem equal_cancel (x h z : Int) : numerator x 1 h z = (1-z)*equalNumerator x h z := by
  unfold numerator equalNumerator
  grind

-- Homogenized evaluation at z=1/x (unequal private multiplicity gap >=2).
theorem gap_ge_two_eval (x r h : Int) :
  x^3 - x^3*(1+r+2*h-x*h) + x*(-r*(1-2*x)+x*h*(1+r)) - x^2*r*h
    = x*(1-x)^2*(x*h-r) := by
  grind

-- Homogenized evaluation at z=1/y, x=y^2, r=y^2 (gap exactly one).
theorem gap_one_eval (y h : Int) :
  y^3-y^4*(1+y^2+2*h-y^2*h)+y*(-y^2*(1-2*y^2)+y^2*h*(1+y^2))-y^6*h
    = y^3*(1-y)^2*(h-y) := by
  grind

-- The equal-multiplicity factor is never zero at the ghost root z=-1.
theorem ghost_eval (x h : Int) : equalNumerator x h (-1) = 2*x+2*x*h := by
  unfold equalNumerator
  grind

-- Clearing the factor 1+z gives the exact normalized local expression.
theorem normalized_identity (x h z : Int) :
  equalNumerator x h z = (1+z)*(1+x^2*h*z)-2*x*(1+h)*z := by
  unfold equalNumerator
  grind

-- Jury/Schur strict inequality algebra for the reciprocal quadratic.
theorem reciprocal_lower (x h : Int) :
  1+(1-2*x-2*x*h+x^2*h)+x^2*h = 2*(1-x)*(1-x*h) := by
  grind

theorem reciprocal_upper (x h : Int) :
  1-(1-2*x-2*x*h+x^2*h)+x^2*h = 2*x*(1+h) := by
  grind

-- For |z|<=1, lambda in [0,1], expand the squared modulus inequality
-- |1+lambda z|^2-lambda^2|1+z|^2 = (1-lambda)(1+lambda+2lambda Re z).
theorem modulus_ratio_identity (l u v : Int) :
  (1+l*u)^2+(l*v)^2-l^2*((1+u)^2+v^2) = (1-l)*(1+l+2*l*u) := by
  grind

#print axioms chain_numerator
#print axioms equal_cancel
#print axioms gap_ge_two_eval
#print axioms gap_one_eval
#print axioms ghost_eval
#print axioms normalized_identity
#print axioms reciprocal_lower
#print axioms reciprocal_upper
#print axioms modulus_ratio_identity
end TwoVertex123
