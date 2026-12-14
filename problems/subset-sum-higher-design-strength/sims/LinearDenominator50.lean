import Std

set_option maxHeartbeats 800000

-- A recurrence for the coefficient pair of (u+v*sqrt(C))^n.
-- At x^2=C modulo d, each step multiplies the evaluated residue by u+v*x.
theorem evalStep (d C x u v L B k : Int)
    (h : C - x*x = d*k) :
    (u*L+v*B*C)+(v*L+u*B)*x - (u+v*x)*(L+B*x) = d*(v*B*k) := by
  grind

-- Integral-basis recurrence for omega^2=b*omega+A*b*p.
theorem integralEvalStep (d A b p x L B k : Int)
    (h : A*b*p+b*x-x*x=d*k) :
    (A*p*L+A*b*p*B)+(L+(A*p+b)*B)*x - (A*p+x)*(L+B*x)
      = d*(B*k) := by
  grind

-- Evaluating the integral-basis polynomial at x=-a/2, a=4*A.
theorem integralRootDefect (A b p : Int) :
    4*(A*b*p+b*(-2*A)-(-2*A)*(-2*A))
      = b*(4*A*p+b)-(4*A+b)*(4*A+b) := by
  grind

-- Inverse-coordinate identity after removing the common factor d;
-- d divides L-MB and the right hand side, so it divides BM(Dz-y).
theorem linearGate (d D M B L z y k j : Int)
    (hL : L-M*B=d*k) (hV : D*M*B*z-L*y=d*j) :
    B*M*(D*z-y)=d*(j+k*y) := by
  grind

-- Bezout cancellation uses only the unit property.
theorem cancelUnit (d q x i j k : Int)
    (hunit : q*i+d*j=1) (hdiv : q*x=d*k) :
    x=d*(k*i+j*x) := by
  grind

-- The norm defect is linear in the two opposite digits.
theorem defectDigits (a b n : Int) :
    b*(a+b)*(1+a*n)-(a+b)*(a+b) = a*(a+b)*(b*n-1) := by
  grind

-- Normalized norm identity in the new linear coordinates.
theorem normLinear (c t D z y w : Int)
    (h : c*(z*z-w*w)=t*(y*y-D*D*w*w)) :
    t*(D*z-y)*(D*z+y)=(D*D*t-c)*(z*z-w*w) := by
  grind

#print axioms evalStep
#print axioms integralEvalStep
#print axioms integralRootDefect
#print axioms linearGate
#print axioms cancelUnit
#print axioms defectDigits
#print axioms normLinear
