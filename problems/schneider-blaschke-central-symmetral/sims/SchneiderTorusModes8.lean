import Std
set_option maxHeartbeats 0
namespace SchneiderTorusModes8

theorem indicial (m k : Int) :
  (m-k^2)*m*(m-1)+k^2*(m-1)^2 = (m-1)*(m^2-k^2) := by grind

theorem low_elimination (d j : Int) :
  j*(8*d^2-16*j*d-j)+2*j*(16*d^2-4*j*d) = j*(40*d^2-24*j*d-j) := by grind

theorem high_low_cleared (n l s : Int) :
  40*(l*s)^2+48*s^2*l*s*n-4*s^2*n^2 =
  4*s^2*(10*l^2+12*l*s*n-n^2) := by grind

theorem same_sign_elimination (e g : Int) :
  3*(-88*e-16*g)-(-72*e-48*g-24) = -192*e+24 := by grind

theorem opposite_sign_elimination (e g : Int) :
  3*(-8*e-16*g-32)-(-24*e-48*g+24) = -120 := by grind

theorem high_coefficient (e : Int) :
  4*(16*8-48*e-8)+(192*e-24) = 456 := by grind

#print axioms indicial
#print axioms low_elimination
#print axioms high_low_cleared
#print axioms same_sign_elimination
#print axioms opposite_sign_elimination
#print axioms high_coefficient
end SchneiderTorusModes8
