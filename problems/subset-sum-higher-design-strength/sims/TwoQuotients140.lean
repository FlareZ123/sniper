import Lean

namespace TwoQuotients140

theorem quotient_expanded (r ell e s a C L Q F : Int)
    (hC : C=4*e-2*s) (hL : L=2*s-e)
    (hF : F=r*r-ell*Q) (ha : a=F-s*(r-ell)) :
    ((4*r-ell)*e-2*F)*(8*r-ell-2*s)-8*C*ell*Q =
      8*C*F+(8*L-C)*r*ell-(2*C*s+16*a)*r-
        L*ell*ell+(2*a-2*L*s)*ell+4*a*s := by
  grind

theorem second_coefficient (e s a C L : Int)
    (hC : C=4*e-2*s) (hL : L=2*s-e) :
    (8*L-C)*(3*s*L+23*a)+108*C*s*s-288*a*s-6*L*a =
      -108*s^3+306*e*s*s+36*e*e*s+(114*s-270*e)*a := by
  grind

theorem coefficient_determinant (j : Int) :
    6*j*(82-37*j-2*j*j)*(19*j-45) -
      (-18*j^3+51*j*j+6*j)*(26+50*j) =
      24*j*(28*j^3-240*j*j+738*j-929) := by
  grind

theorem shifted_cubic (t : Int) :
    28*(t+5)^3-240*(t+5)^2+738*(t+5)-929 =
      261+438*t+180*t*t+28*t^3 := by
  grind

#print axioms quotient_expanded
#print axioms second_coefficient
#print axioms coefficient_determinant
#print axioms shifted_cubic

end TwoQuotients140
