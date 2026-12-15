import Std
set_option warningAsError true
set_option maxHeartbeats 1000000
namespace HorizontalQuartic119
theorem stable_depression (P E : Int) :
    (16 + P + E)^2 - 3*(P+E)*(16+P+E) + 2*(E-P)^2 =
      8*(36-(P+2)*(E+2)) := by grind
theorem negative_depression (t s : Int) :
    4*(t-s)*((t+s)^2-3*(t+s)^2+2*(t-s)^2) =
      -32*t*s*(t-s) := by grind
theorem one_endpoint_depression (T Z : Int) :
    -4*(T+Z)^3 + 2*(T+Z)*(12*T^2-6*(T+Z)^2)-8*(T+Z)^3 =
      -24*(T+Z)*Z*(2*T+Z) := by grind
theorem two_endpoint_pairs (T Z x : Int) :
    (T+x)^4+(T-x)^4-(T+Z+x)^4-(T+Z-x)^4 =
    2*(T^4-(T+Z)^4)-12*Z*(2*T+Z)*x^2 := by grind
theorem centered_exception (x w z : Int) :
    16*(x+z)^4+16*(z-x)^4-(2*z+w)^4-(2*z-w)^4 =
    2*(4*x^2-w^2)*(4*x^2+w^2+24*z^2) := by grind
theorem next_coefficient (r : Int) :
    (r-3)*(r-2)^2-(r-2)*(r-3)^2 = (r-3)*(r-2) := by grind
theorem neighbor_fourth_identity (n k s : Int) :
    k*(n-1)^4+s*(n+1)^4 =
      (k+s)*(n^4+6*n^2+1)+4*(s-k)*(n^3+n) := by grind
theorem no_join_discriminant (r : Int) :
    9*r^4-(8+r^4)=8*(r^4-1) := by grind
#print axioms stable_depression
#print axioms negative_depression
#print axioms one_endpoint_depression
#print axioms two_endpoint_pairs
#print axioms centered_exception
#print axioms next_coefficient
#print axioms neighbor_fourth_identity
#print axioms no_join_discriminant
end HorizontalQuartic119
