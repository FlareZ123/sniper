import Std

-- Rational scalar identities for the quantitative plateau dual.
-- The measure inequalities and optimization on real intervals are analytic.
def gapA (e x : Rat) : Rat := (4*e^2-20*e*x+41*x^2)/32
def gapB (e x : Rat) : Rat := (-2*e+3*x)^2/40
def gapC (e x : Rat) : Rat := -e*x+e/2+x^2+3*x/4-1/2
def gapD (e x : Rat) : Rat := -e*x+e/2-x^2+7*x/4-5/8
def intA (e x : Rat) : Rat := (4*e^2*x-10*e*x^2+41*x^3/3)/32
def intB (e x : Rat) : Rat := (4*e^2*x-6*e*x^2+3*x^3)/40
def intC (e x : Rat) : Rat := -e*x^2/2+e*x/2+x^3/3+3*x^2/8-x/2
def intD (e x : Rat) : Rat := -e*x^2/2+e*x/2-x^3/3+7*x^2/8-5*x/8

def bA (e x : Rat) : Rat := e*x/4-5*x^2/16
def bB (e x : Rat) : Rat := e*x/5-3*x^2/20
def bC (x : Rat) : Rat := x/2-x^2/2

theorem near_gap (e : Rat) :
  intA e (2*e/13) + intB e (2*e/3) - intB e (2*e/13) = 11*e^3/468 := by
  unfold intA intB
  grind

theorem middle_gap (e : Rat) :
  intA e (2*e/13) + intB e ((5-2*e)/7) - intB e (2*e/13) +
  intD e (1/2) - intD e ((5-2*e)/7) =
  -(24*e^3-208*e^2+156*e-39)/2912 := by
  unfold intA intB intD
  grind

theorem upper_gap (e : Rat) :
  intA e ((4-2*e)/3) + intC e (1/4) - intC e ((4-2*e)/3) +
  intD e (1/2) - intD e (1/4) = -(2*e^3-12*e^2+15*e-7)/72 := by
  unfold intA intC intD
  grind

theorem large_gap (e : Rat) :
  intC e (1/4) + intD e (1/2) - intD e (1/4) = (e-1)/8 := by
  unfold intC intD
  grind

theorem near_mass (e : Rat) :
  bA e (2*e/13) + bB e (2*e/3) - bB e (2*e/13) = 11*e^2/156 := by
  unfold bA bB
  grind

theorem middle_mass (e : Rat) :
  bA e (2*e/13) + bB e ((5-2*e)/7) - bB e (2*e/13) +
  bC (1/2) - bC ((5-2*e)/7) = -(18*e^2-104*e+39)/728 := by
  unfold bA bB bC
  grind

theorem upper_mass (e : Rat) :
  bA e ((4-2*e)/3) + bC (1/2) - bC ((4-2*e)/3) = -(2*e^2-8*e+5)/24 := by
  unfold bA bC
  grind

theorem large_mass : bC (1/2) = 1/8 := by unfold bC; grind

theorem physical_line (a D d W theta : Rat) (h : theta = 1+a*(D-d)) :
  W*(theta-1) = W*a*(D-d) := by grind

#print axioms near_gap
#print axioms middle_gap
#print axioms upper_gap
#print axioms large_gap
#print axioms near_mass
#print axioms middle_mass
#print axioms upper_mass
#print axioms large_mass
#print axioms physical_line
