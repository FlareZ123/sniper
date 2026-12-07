import Std

namespace ReserveRank59

-- Algebraic pair identity behind both finite weighted Cauchy inequalities.
theorem cauchy_pair (a b c d : Rat) :
    (a*a+b*b)*(c*c+d*d)-(a*c+b*d)*(a*c+b*d) =
      (a*d-b*c)*(a*d-b*c) := by grind

-- Combining two weighted mixtures preserves each quadratic-over-linear bound.
-- Here the positive mixture weights have already been absorbed into x,y,u,v.
theorem perspective_pair (x y u v : Rat) :
    (u+v)*(x*x*v+y*y*u)-(x+y)*(x+y)*u*v =
      (x*v-y*u)*(x*v-y*u) := by grind

-- Product-of-weights version for the square-root moment inequality.
theorem sqrt_moment_pair (a b x y : Rat) :
    (a*x+b*y)*(a*x*x*x+b*y*y*y) -
      (a*x*x+b*y*y)*(a*x*x+b*y*y) =
      a*b*x*y*(x-y)*(x-y) := by grind

-- Clearing denominators, effective cost <= h iff the left budget is bounded.
theorem budget_difference (h n : Rat) :
    h*(16-h+n)-16*n = (16-h)*(h-n) := by grind

-- On h independent axes the coefficient of every x_i^2 in q(D)P_h.
theorem axis_derivative (h : Int) : 360-24*(h-1)=24*(16-h) := by omega

-- The two Cauchy bounds needed for sharpness can be multiplied without
-- requiring division. The displayed equality is their exact combination.
theorem sharpness_difference (h n s t : Rat) :
    h*(n*t-s) = t*(h*n-s*s)+s*(s*t-h) := by grind

-- Correct sharpness normalization: s*t>=h^2, h*n>=s^2
-- imply n*t>=h*s for s,t,n,h>0 via this identity.
theorem sharpness_cleared (h n s t : Rat) :
    h*n*t-h*h*s = t*(h*n-s*s)+s*(s*t-h*h) := by grind

#print axioms cauchy_pair
#print axioms perspective_pair
#print axioms sqrt_moment_pair
#print axioms budget_difference
#print axioms axis_derivative
#print axioms sharpness_difference
#print axioms sharpness_cleared

end ReserveRank59
