import Std
set_option maxHeartbeats 0
namespace Prism88

theorem high_residual (R T U W Z s t : Rat) :
  -6*(R*T-U*s-W*t)+(6*R*T-3*(U+W)+Z) =
  (U-Z)*(6*s-3)+(W-Z)*(6*t-3)+Z*(6*(s+t)-5) := by grind

theorem low_bulk (a b m k s t : Rat) :
  (a*m+k)*(b*m+k)-k*(b*m+k)*s-k*(a*m+k)*t =
  a*b*m^2+k*m*(a*(1-t)+b*(1-s))+k^2*(1-s-t) := by grind

theorem degree_two (c d p : Rat) :
  (c+d)*(d*(1-p)+c*p)=c^2*p+d^2*(1-p)+c*d := by grind

theorem degree_two_bulk (c d p : Rat) :
  (d*(1-p)+c*p)^2=c^2*p^2+d^2*(1-p)^2+2*c*d*p*(1-p) := by grind

theorem degree_three_margin (a b u v : Rat) :
  a*(a+2*b)*(1+v)+3*b^2-(1-u)*(2*(a+b)*(a+2*b)-a*(a+3*b)*(1-v)-b*(a+b)*(1-u)) =
  a^2*u*v+a^2*u+a*b*u^2+3*a*b*u*v+a*b*u-a*b*v+b^2*u^2+2*b^2*u := by grind

theorem degree_four_margin (a b u v z : Rat) (hz : b*z=a) :
  (a*z+2*a+3*b)*v-(1-u)*((a+3*b)*v+(a+b)*u) =
  (a+b)*(z*v-(1-u)*u)+(a+3*b)*u*v := by grind

theorem cross_max (p : Rat) : 6-24*p*(1-p)=6*(2*p-1)^2 := by grind

-- The degree-four argument uses u <= (a/b+u)*v, already derived in the manuscript by elementary integration.
theorem degree_four_slack (a b u v z : Rat) :
  (a+b)*(z*v-(1-u)*u)+(a+3*b)*u*v =
  (a+b)*(z*v+u*v-u)+(a+b)*u^2+2*b*u*v := by grind

#print axioms high_residual
#print axioms low_bulk
#print axioms degree_two
#print axioms degree_two_bulk
#print axioms degree_three_margin
#print axioms degree_four_margin
#print axioms cross_max
#print axioms degree_four_slack
end Prism88
