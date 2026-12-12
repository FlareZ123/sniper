import Lean
namespace HeightPoly53

def H (a b s : Int) := 12*a*s*s+6*b*s
def x (A a b l s : Int) := A+2*a*l^4+l^2*H a b s
def y (C a b m s : Int) := C+2*a*m^4+m^2*H a b s
def avg (B a b l m s : Int) :=
  B+a*(4*l^3*m+6*l*l*m*m+4*l*m^3)+l*m*H a b s
def odd (a b l m s : Int) := 3*l*m*(l+m)*(4*a*s+b)
def Q (A B C a b l m s : Int) :=
  2*x A a b l s*y C a b m s -
  (avg B a b l m s+odd a b l m s)^2 -
  (avg B a b l m s-odd a b l m s)^2
def transverse (A B C l m : Int) := A*m*m-2*B*l*m+C*l*l
def R (l m : Int) := l*l*m*m*(l+m)^2

theorem area_difference (A B C a b l m s : Int) :
  Q A B C a b l m s-Q A B C a b l m 0 =
  2*H a b s*(transverse A B C l m-18*a*R l m) := by
  unfold Q x y avg odd H transverse R
  grind

theorem transverse_value (A B C a b l m s : Int) :
  m*m*x A a b l s+l*l*y C a b m s-2*l*m*avg B a b l m s =
    transverse A B C l m-6*a*R l m := by
  unfold x y avg H transverse R
  grind

theorem constant_area_transverse (A B C a b l m s : Int)
  (h : transverse A B C l m=18*a*R l m) :
  m*m*x A a b l s+l*l*y C a b m s-2*l*m*avg B a b l m s =
    12*a*R l m := by
  rw [transverse_value,h]
  grind

theorem centered_second_difference (A a b l s k : Int) :
  x A a b l (s+l*k)+x A a b l (s-l*k)-2*x A a b l s =
  24*a*l^4*k*k := by
  unfold x H
  grind

theorem determinant_identity (x y c d : Int) :
  2*(4*x*y-(c+d)^2) = 4*(2*x*y-c*c-d*d)+2*(c-d)^2 := by grind

#print axioms area_difference
#print axioms transverse_value
#print axioms constant_area_transverse
#print axioms centered_second_difference
#print axioms determinant_identity
end HeightPoly53
