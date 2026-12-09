import Lean

theorem schur_factor (a b c : Rat) :
  a*(a-b)*(a-c)+b*(b-a)*(b-c)+c*(c-a)*(c-b) =
  (a-b)*(a-b)*(a+b-c)+c*(a-c)*(b-c) := by grind

theorem schur_symmetric (a b c : Rat) :
  a*(a-b)*(a-c)+b*(b-a)*(b-c)+c*(c-a)*(c-b) =
  (a+b+c)^3-4*(a+b+c)*(a*b+b*c+c*a)+9*a*b*c := by grind

theorem coupling_moment (a b c : Rat) :
  a*(a+b+c-2*a)^2+b*(a+b+c-2*b)^2+c*(a+b+c-2*c)^2 =
  (a+b+c)^3-4*(a+b+c)*(a*b+b*c+c*a)+12*a*b*c := by grind

#print axioms schur_factor
#print axioms schur_symmetric
#print axioms coupling_moment

theorem pair_coefficients (t q r : Rat)
    (hr : r*(2*t+2*q)=t^2+2*t*q+3*q^2/4) :
    2*(r-t)*q+(2*r*t-t^2)=3*q^2/4 := by grind

theorem weighted_secant (A B H M : Rat) :
    M*(2*A*H+B*H^2)-H*(2*A*M+B*M^2) = B*H*M*(H-M) := by grind

theorem gap_identity (n a b : Rat) :
  3*(n*(n-1)*(n-2)/6*a^3+(n-1)*(n-2)*a^2*b+(n-2)*a*b^2)*
      (a*n+b)*(a*n+3*b) -
  ((n-4)*a*(a*n+b)*(a*n+3*b)+a*(a+b)*n*(2*a*n+4*b))*
      (n*(n-1)/2*a^2+2*(n-1)*a*b+b^2) =
  a*b^2*(a+b)*(n-3)*(a*n+2*b) := by grind

#print axioms pair_coefficients
#print axioms weighted_secant
#print axioms gap_identity
