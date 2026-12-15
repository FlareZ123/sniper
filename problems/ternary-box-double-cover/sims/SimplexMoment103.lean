import Std

/- Exact integer-scaled certificates for the critical point and the mean constant. -/
def D : Int := 1000000000000
def zLo : Int := 275327963502
def zHi : Int := 275327963503
def uLo : Int := 1372089403224
def uHi : Int := 1372089403228

def criticalPolyScaled (n : Int) : Int :=
  -15 * D^12 + 321 * n^2 * D^10 - 734 * n^3 * D^9 +
  1146 * n^4 * D^8 + 902 * n^5 * D^7 - 6092 * n^6 * D^6 +
  5304 * n^7 * D^5 - 119 * n^8 * D^4 - 534 * n^9 * D^3 -
  28 * n^10 * D^2 - 168 * n^11 * D + 224 * n^12

def quadraticScaled (n m : Int) : Int :=
  3*m^2*D^3*(D-2*n) - 3*m*D^4*(D-2*n) -
  3*m*n*D^3*(D-2*n) - m*n^4*(D-2*n) -
  4*n^3*D^2*(D-2*n) - 24*n^4*D^2

def meanDenominator (n m : Int) : Int :=
  6*m*D^3 - 3*D^4 - 3*n*D^3 - n^4

theorem critical_left_sign : criticalPolyScaled zLo < 0 := by decide
theorem critical_right_sign : 0 < criticalPolyScaled zHi := by decide
theorem quadratic_lower_sign : quadraticScaled zLo uLo < 0 := by decide
theorem quadratic_upper_sign : 0 < quadraticScaled zHi uHi := by decide
theorem positive_root_derivative :
    2*uLo*3*D^3 > 3*D^4 + 3*zHi*D^3 + zHi^4 := by decide
theorem mean_lower_bound :
    (10:Int)^7 * 2*zLo^4 > 26115 * meanDenominator zLo uHi := by decide
theorem mean_upper_bound :
    26116 * meanDenominator zHi uLo > (10:Int)^7 * 2*zHi^4 := by decide

#print axioms critical_left_sign
#print axioms critical_right_sign
#print axioms quadratic_lower_sign
#print axioms quadratic_upper_sign
#print axioms positive_root_derivative
#print axioms mean_lower_bound
#print axioms mean_upper_bound
