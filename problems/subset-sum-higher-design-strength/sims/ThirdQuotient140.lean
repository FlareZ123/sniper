import Lean

namespace ThirdQuotient140

theorem leading_cancellation (j : Int) :
    (19*j-45)*(82-37*j-2*j*j)-(25*j+13)*(-6*j*j+17*j+2) =
      4*(28*j^3-240*j*j+738*j-929) := by
  grind

theorem next_coefficient (j : Int) :
    -(19*j-45)*(199*j+961)+(25*j+13)*(205*j-153) =
      1344*j*j-10464*j+41256 := by
  grind

theorem shifted_positive (t : Int) :
    28*(t+5)^3-240*(t+5)^2+738*(t+5)-929-2*(t+5)^3 =
      11+288*t+150*t*t+26*t^3 := by
  grind

theorem eliminant (j c l t n q u w : Int) :
    n*(q*q-j*q*w+j*u*w-t*w*w)-u*(c*q+l*u-2*t*w)*n =
      n*(q*q-j*q*w+j*u*w-t*w*w-u*(c*q+l*u-2*t*w)) := by
  grind

#print axioms leading_cancellation
#print axioms next_coefficient
#print axioms shifted_positive
#print axioms eliminant

end ThirdQuotient140
