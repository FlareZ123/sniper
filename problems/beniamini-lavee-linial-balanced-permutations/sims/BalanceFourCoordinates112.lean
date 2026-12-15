import Std

namespace BalanceFourCoordinates112

def b2 (x : Rat) : Rat := x * (x-1)/2

def raw1 (m u v : Rat) : Rat :=
  -m^3/4 + m^2*((u^2-v^2)/2+3/4) + m*(2*u*v-5/4) + u^2-u*v+v^2/2+3/4

def raw2 (m u v : Rat) : Rat :=
  m^3/4 + m^2*((v^2-u^2)/2) + m*(-2*u*v-3/4) + 2*u^2-3*u*v-v^2/2+1/2

def raw3 (m u v : Rat) : Rat := 2*m*(m-1)*u*v+2*u^2-(m-1)^2/2

-- The nonzero entries of the outside-pair counting table for the first orbit.
-- Terms with equal positive and negative weights have already been cancelled.
def rectangles1 (m i j : Rat) : Rat :=
  b2 (m-i) + j*b2 (m-i+1)*(m-j-1)
  -i*b2 j*(m-i)-j*(i-1)*(m-i)-(i-1)*(m-i)*(m-j)
  -(i-1)*b2 (m-j)*(m-i+1)+b2 (i-1)+b2 i*(j-1)*(m-j)

theorem centered_first (m u v : Rat) :
  rectangles1 m ((m+1)/2+u) (m/2+v) = raw1 m u v := by
  simp [rectangles1, b2, raw1]
  grind

-- The nonzero outside-pair categories for the second orbit.
def rectangles2 (m i j : Rat) : Rat :=
  j*b2 (m-i+1)-j*b2 (m-i+1)*(m-j-1)-j*b2 (m-i)
  +i*b2 j*(m-i)+i*(m-i)*(j-1)+(i-1)*(m-i+1)*(m-j-1)
  +(i-1)*b2 (m-j)*(m-i+1)-b2 i*(j-1)*(m-j)
  +b2 i*(m-j)-b2 (i-1)*(m-j)

theorem centered_second (m u v : Rat) :
  rectangles2 m ((m+1)/2+u) (m/2+v) = raw2 m u v := by
  simp [rectangles2, b2, raw2]
  grind

theorem coeff_first (m x a y b : Rat) :
  raw1 m (x*m+a) (y*m+b) =
  (x*x-y*y)/2*m^4 + (x*a-y*b+2*x*y-1/4)*m^3 +
  ((a*a-b*b)/2+3/4+2*(x*b+y*a)+x*x-x*y+y*y/2)*m^2 +
  (2*a*b-5/4+2*x*a-x*b-y*a+y*b)*m + a*a-a*b+b*b/2+3/4 := by
  simp [raw1]
  grind

-- Polynomial-division remainders for the bounded-swap obstruction.
def E (m : Rat) := (m^4-m^2)/288

def Z (m z : Rat) := m*(m+1)/144+z

def X (m s I z : Rat) := s*(m-1)^2-2*I-m*(m-1)*z

def N1 (m s I J z : Rat) :=
  (m*m+2)*X m s I z+(4*m-2)*Z m z+2*s*(-m^3+3*m^2-5*m+3)+8*J-8*E m

def N2 (m s I J z : Rat) :=
  8*E m-(-m*m+4)*X m s I z-(-4*m-6)*Z m z-2*s*(m^3-3*m+2)-8*J

theorem remainder1 (m s I J z : Rat) :
  N1 m s I J z = (m*m-1)*(-2*I+10*s+m^2*(s-z-1/36)+m*(-4*s+z+1/36)-3*z+1/72)
   + (-6*I+8*J+18*s+m*(-18*s+7*z+1/72)-5*z+1/72) := by
  simp [N1,X,Z,E]
  grind

theorem remainder2 (m s I J z : Rat) :
  N2 m s I J z = (m*m-1)*(-2*I-2*s+m^2*(s-z+1/36)+m*(-4*s+z+1/36)+3*z+5/72)
   + (6*I-8*J-10*s+m*(10*s+z+5/72)+9*z+5/72) := by
  simp [N2,X,Z,E]
  grind

theorem no_first_integral (s I J : Int) : 336*J ≠ 252*I-216*s-1 := by omega

theorem no_second_integral (s I J : Int) : 72*J ≠ 54*I-900*s-5 := by omega

#print axioms centered_first
#print axioms centered_second
#print axioms coeff_first
#print axioms remainder1
#print axioms remainder2
#print axioms no_first_integral
#print axioms no_second_integral
end BalanceFourCoordinates112
