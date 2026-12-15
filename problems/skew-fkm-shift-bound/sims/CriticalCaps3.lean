import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 1000000

-- The literal 17 nonzero permutation products of the normalized sparse matrix.
theorem criticalSparseDet (a b c e p q z : Int) :
  1-p*q-a*b+a*p*q*e+p*c*b*q-p*c*q*e-p*q+p*q*p*q+
  p*a*q*e-p*p*c*q*e*q+p*c*q*b-p*c*q*p*q*e-p*c*q*e+
  p*c*p*c*q*e*q*e-z*q*b*q+z*q*q*e+z*q*e*q-z*a*q*e*q*e =
  1-a*b-2*(1-a*e-b*c+c*e)*p*q+(1-c*e)^2*p^2*q^2+(2*e-b-a*e^2)*z*q^2 := by
  grind

theorem criticalDNum (t x : Int) :
  t*(t+1)*(1+x)-t*(t-1)*(1-x)*(1+x)-(t-2)*(t+1)+t*(t-2)*(1-x) =
  t*(t-1)*x^2+3*t*x+t+2 := by grind

theorem criticalQNum (t x : Int) :
  t*((t-2)*(1-x)-(t+1)*(1+x))^2 = t*(2*t*x-x+3)^2 := by grind

theorem criticalLNum (t x : Int) :
  2*t*(1-x)*(t+1)-(t+1)^2-t*(t-1)*(1-x)^2 =
  -(t*(t-1)*x^2+4*t*x-t+1) := by grind

theorem criticalDMonotonicNum (t x : Int) :
  (2*t*(t-1)*x+3*t)*(1+x)-3*(t*(t-1)*x^2+3*t*x+t+2) =
  t*(t-1)*(2*x-x^2)+3*t*(1-2*x)-3*(t+2) := by grind

theorem criticalDangerPrefactor : (-4+2+2-1 : Int) = -1 := by decide
theorem criticalPair (a b h r : Int) :
  (r+a)*(r+h*b)-(r+b)*(r+h*a)=r*(a-b)*(1-h) := by grind

#print axioms criticalSparseDet
#print axioms criticalDNum
#print axioms criticalQNum
#print axioms criticalLNum
#print axioms criticalDMonotonicNum
#print axioms criticalDangerPrefactor
#print axioms criticalPair
