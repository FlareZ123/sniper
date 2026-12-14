import Std

set_option warningAsError true

namespace GegenEndpoint60

-- Algebraic identities for factorial-normalized S_k = i^(-k) k! C_k(i).
-- Positivity of polynomial coefficients is proved by the explicit positive
-- sum in the accompanying manuscript, rather than a numeric inequality in t.

theorem one_step (k l p q r s : Int)
    (hp : p = 2 * (k - 1 + l) * q + (k - 1) * (k + 2*l - 2) * r)
    (hs : s = 2 * (k + l) * p + k * (k + 2*l - 1) * q) :
    (k+1)*p*p-k*q*s+(k+1)*(k+2*l-2)*(k*q*q-(k-1)*r*p) =
      2*(l-1)*q*(p+k*q) := by
  grind

theorem bracket (k c a y r : Int) :
    (2*k+c)*(a*y+r)*(a*y+r)-2*c*(a*y+r)*y-(k*k-1)*c*y*y =
      (2*k+c)*r*r+(4*k*a+2*c*(a-1))*r*y+
        (2*k*a*a+c*(a-1-k)*(a-1+k))*y*y := by
  grind

theorem two_step (k l q r e2 : Int) :
    2*(l-1)*q*(2*(k-1+l)*q+(k-1)*(k+2*l-2)*r+k*q)
      -(k+1)*(k+2*l-2)*(2*(l-1)*r*(q+(k-1)*r)-k*(k+2*l-3)*e2) =
    (k+1)*(k+2*l-2)*k*(k+2*l-3)*e2 +
      2*(l-1)*((3*k+2*l-2)*q*q-2*(k+2*l-2)*q*r-
      (k*k-1)*(k+2*l-2)*r*r) := by grind

theorem base_one (l : Int) :
    2*(2*l)*(2*l) - 2*l*(2*l+3) = 2*l*(2*l-3) := by grind

theorem base_two (l : Int) :
    3*(2*l*(2*l+3))*(2*l*(2*l+3))-
      2*(2*l)*(4*l*(l+1)*(2*l+7)) =
      4*l*l*(2*l-1)*(2*l+1) := by grind

#print axioms one_step
#print axioms bracket
#print axioms two_step
#print axioms base_one
#print axioms base_two
end GegenEndpoint60
