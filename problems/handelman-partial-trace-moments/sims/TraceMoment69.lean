import Lean

namespace TraceMoment69

def T (x : Int × Int × Int × Int × Int) : Int :=
  x.1 + x.2.1 + x.2.2.1 + x.2.2.2.1 + x.2.2.2.2

def mul (x y : Int × Int × Int × Int × Int) : Int × Int × Int × Int × Int :=
  (x.1*y.1, x.2.1*y.2.1, x.2.2.1*y.2.2.1,
   x.2.2.2.1*y.2.2.2.1, x.2.2.2.2*y.2.2.2.2)

def add (x y : Int × Int × Int × Int × Int) : Int × Int × Int × Int × Int :=
  (x.1+y.1, x.2.1+y.2.1, x.2.2.1+y.2.2.1,
   x.2.2.2.1+y.2.2.2.1, x.2.2.2.2+y.2.2.2.2)

def neg (x : Int × Int × Int × Int × Int) : Int × Int × Int × Int × Int :=
  (-x.1,-x.2.1,-x.2.2.1,-x.2.2.2.1,-x.2.2.2.2)

def x : Int × Int × Int × Int × Int := (1,1,-1,-1,0)
def y : Int × Int × Int × Int × Int := (-3,3,1,-1,0)
def w : Int × Int × Int × Int × Int := (5,-5,15,-15,0)
def a := add w y
def b := add w (neg y)

theorem witness_orthogonality : T y = 0 ∧ T (mul x y) = 0 ∧ T (mul (mul x x) y) = 0 ∧ T (mul w y) = 0 := by decide

theorem witness_linear_denominator : T (mul (mul x w) y) = -60 := by decide

theorem witness_quadratic : 3*T (mul (mul w w) y) + T (mul (mul y y) y) = 0 := by decide

theorem witness_moments : T a = T b ∧ T (mul a a) = T (mul b b) ∧
  T (mul (mul a a) a) = T (mul (mul b b) b) ∧
  T (mul (mul (mul a a) a) a) - T (mul (mul (mul b b) b) b) = 46080 := by decide

theorem square_diff (u v : Int) : (u+v)^2-(u-v)^2 = 4*u*v := by grind

theorem cube_diff (u v : Int) : (u+v)^3-(u-v)^3 = 6*u^2*v+2*v^3 := by grind

theorem fourth_diff (u v : Int) : (u+v)^4-(u-v)^4 = 8*(u^3*v+u*v^3) := by grind

theorem isotropic_line (qww qwx qxx t : Int) (h : qxx = 0) :
  qww + 2*t*qwx + t^2*qxx = qww + 2*t*qwx := by grind

theorem gram_det (n : Int) : n*(4*4) - 4*(4*4) = 16*(n-4) := by grind

theorem homogenized_cubic (q r l : Int) :
  (6*l)^2 * (3*q+r) - 6*(6*l)*(3*q+r)*l = 0 := by grind

#print axioms gram_det
#print axioms homogenized_cubic
#print axioms witness_orthogonality
#print axioms witness_linear_denominator
#print axioms witness_quadratic
#print axioms witness_moments
#print axioms square_diff
#print axioms cube_diff
#print axioms fourth_diff
#print axioms isotropic_line
end TraceMoment69
