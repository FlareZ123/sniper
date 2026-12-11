import Std

namespace PoissonLift14

def s2 (a b : Int) := a*(a+b)
def s3 (a b c : Int) := a*a*a+2*a*a*b+a*b*b+a*b*c
def s4 (a b c d : Int) := a^4+3*a^3*b+3*a*a*b*b+2*a*a*b*c+a*b^3+2*a*b*b*c+a*b*c*c+a*b*c*d

def m1 (y : Int) := y
def m2 (a y : Int) := y^2+a*y
def m3 (a b y : Int) := y^3+3*a*y^2+s2 a b*y
def m4 (a b c y : Int) := y^4+6*a*y^3+(3*a*a+4*s2 a b)*y^2+s3 a b c*y
def m5 (a b c d y : Int) := y^5+10*a*y^4+(15*a*a+10*s2 a b)*y^3+(10*a*s2 a b+5*s3 a b c)*y^2+s4 a b c d*y

def det3 (u v w x z : Int) := u*w*z + 2*v*w*x-u*x*x-z*v*v-w*w*w

theorem shifted_det_factor (a b c d y : Int) :
  det3 (m1 y) (m2 a y) (m3 a b y) (m4 a b c y) (m5 a b c d y) =
  a^2*y^3*(4*a*a*b*y+4*a*b*b*y-4*a*b*c*y+6*a*b*y^2+2*a*y^3+b*b*c*d+b*b*c*y+b*c*c*y+b*c*d*y+b*c*y^2) := by
  unfold det3 m1 m2 m3 m4 m5 s2 s3 s4
  grind

#print axioms shifted_det_factor

end PoissonLift14
