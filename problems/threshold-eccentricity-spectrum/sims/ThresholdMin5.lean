import Std
namespace ThresholdMin5

-- Polynomial identities supporting the transfer-matrix reconstruction.
theorem zeroStep (x p q : Int) : x*p + 2*(p+x*q) = x*(p+2*q)+2*p := by grind

theorem twoStep (x p q : Int) : (x*p-4*q)+2*(p+(x+4)*q) = (x+2)*(p+2*q) := by grind

theorem twoStepTop (x p q : Int) : x*p-4*q = (x+2)*p-2*(p+2*q) := by grind

theorem borderIdentity (z t p q : Int) : 2*((z-t)*p-t*q) = (2*z-t)*p-t*(p+2*q) := by grind

-- Determinant of the two left boundary rows, after clearing denominators.
theorem rowDet (z c : Int) : c*((z-c)*(z-1)-(z+c)*(z+1)) = -2*c*z*(c+1) := by grind
theorem columnDet (z : Int) : (-z-1)-(z-1) = -2*z := by grind
theorem detMul (a b c d e f g h : Int) :
  (a*e+b*g)*(c*f+d*h)-(a*f+b*h)*(c*e+d*g) = (a*d-b*c)*(e*h-f*g) := by grind

-- Strict sign preservation for alternating zero and two runs at x=-1.
theorem zeroRunSign (u v s : Int) (hu : 0 < u) (hv : v < 0) (hs : 1 <= s) :
  v-2*s*u < -u := by
  have h := Int.mul_nonneg (by omega : 0 <= s-1) (by omega : 0 <= u)
  grind

theorem twoRunSign (u v d : Int) (hu : 0 < u) (hv : v < 0) (hd : 1 <= d) :
  -v < u-2*d*v := by
  have h := Int.mul_nonneg (by omega : 0 <= d-1) (by omega : 0 <= -v)
  grind

#print axioms zeroStep
#print axioms twoStep
#print axioms twoStepTop
#print axioms borderIdentity
#print axioms rowDet
#print axioms columnDet
#print axioms detMul
#print axioms zeroRunSign
#print axioms twoRunSign
end ThresholdMin5
