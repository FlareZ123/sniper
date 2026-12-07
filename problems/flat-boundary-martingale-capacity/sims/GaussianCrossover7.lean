import Std
namespace GaussianCrossover7

-- All equations below are denominator-cleared algebra, not formal Gaussian analysis.
theorem hinge_moment (q f b t : Rat) :
    (2*f-b*q)-2*t*q+t*t*(f-b*q) =
      (1+t*t)*(f-b*q)+(f-2*t*q) := by grind

theorem hinge_deficit (q f b t : Rat) :
    (f-b*q)-((2*f-b*q)-2*t*q+t*t*(f-b*q)) =
      2*t*q-f-t*t*(f-b*q) := by grind

theorem threshold_derivative (r rp b t : Rat) :
    -rp*(r-b)-(2*t-r)*(rp-1) =
      2*t*(1-rp)-(r-b*rp) := by grind

theorem threshold_equation (r rp b : Rat) :
    r-b*rp = b*(1-rp)+(r-b) := by grind

theorem variance_derivative (r d V rp dp : Rat)
    (hr : rp=r*d) (hd : dp= -V) :
    -rp*d-r*dp = r*(V-d*d) := by grind

theorem gaussian_score_square (z v lam : Rat) :
    z*z-v-2*lam*z*v+lam*lam*v*v = (z-lam*v)*(z-lam*v)-v := by grind

theorem rank_one_test_coefficients (z v n a p pp ppp : Rat)
    (ha : n*a=v) :
    (z*z-v)*p-2*n*a*z*pp+n*n*a*a*ppp =
      (z*z-v)*p-2*v*z*pp+v*v*ppp := by grind

#print axioms hinge_moment
#print axioms hinge_deficit
#print axioms threshold_derivative
#print axioms threshold_equation
#print axioms variance_derivative
#print axioms gaussian_score_square
#print axioms rank_one_test_coefficients
end GaussianCrossover7
