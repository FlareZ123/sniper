import Std
set_option maxHeartbeats 0
namespace PrismCoverage88

def det0 (a01 a02 a03 a10 a12 a13 a20 a21 a23 a30 a31 a32 : Rat) : Rat :=
  a01*a10*a23*a32 + a02*a20*a13*a31 + a03*a30*a12*a21
  -a01*a12*a23*a30-a01*a13*a32*a20-a02*a21*a13*a30
  -a02*a23*a31*a10-a03*a31*a12*a20-a03*a32*a21*a10

def edge0 (x y : Rat) := x*(2-x)+y*(1-x)^2
def edge1 (x y : Rat) := x^2*(1-y)+y^2*(1-x)+x*y

theorem det_two_positive (A B C D : Rat) :
  det0 (A*C*(3-A-C)) (edge0 C D) (edge0 A B)
    (B*D*(3-B-D)) (edge0 D C) (edge0 B A)
    (B^2*D) (A^2*C) (edge1 A B)
    (B*D^2) (A*C^2) (edge1 C D) =
  -3*A*B*C*D*(A*C*(1-B)+B*C*(1-D)+B*D)*
    (B*D*(1-A)+A*C*(1-D)+A*D) := by
  unfold det0 edge0 edge1
  grind

def face0 (r s : Rat) := 1-3*r*s+r^2*s+r*s^2

theorem det_three_positive (r s t : Rat) :
  det0 (face0 s t) (face0 r t) (face0 r s)
    1 (1-r^2*t) (1-r^2*s)
    1 (1-s^2*t) (1-r*s^2)
    1 (1-s*t^2) (1-r*t^2) =
  -3*(1-r*s*t)^2*(1-r*s-r*t-s*t+2*r*s*t) := by
  unfold det0 face0
  grind

theorem three_factor (a b c : Rat) :
  1-(1-a)*(1-b)-(1-a)*(1-c)-(1-b)*(1-c)+2*(1-a)*(1-b)*(1-c) =
  a*b*(1-c)+a*c*(1-b)+b*c := by grind

#print axioms det_two_positive
#print axioms det_three_positive
#print axioms three_factor
end PrismCoverage88
