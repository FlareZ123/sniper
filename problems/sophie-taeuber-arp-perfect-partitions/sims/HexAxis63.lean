import Lean
import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace HexAxis63

-- Use scaled numerators: S=x+y+z, T=a+b+c.
def s01 (x y z a b c R : Int) := x*(y*R+a+b+c-3*b)-(x+y+z)*a
def s02 (x y z a b c R : Int) := x*(z*R+a+b+c-3*c)-(x+y+z)*a
def s12 (x y z a b c R : Int) := y*(z*R+a+b+c-3*c)-(x+y+z)*b
def s10 (x y z a b c R : Int) := y*(x*R+a+b+c-3*a)-(x+y+z)*b
def s20 (x y z a b c R : Int) := z*(x*R+a+b+c-3*a)-(x+y+z)*c
def s21 (x y z a b c R : Int) := z*(y*R+a+b+c-3*b)-(x+y+z)*c

theorem closure (x y z a b c R : Int) :
  s01 x y z a b c R-s12 x y z a b c R-s10 x y z a b c R+s21 x y z a b c R=0 ∧
  s02 x y z a b c R+s12 x y z a b c R-s20 x y z a b c R-s21 x y z a b c R=0 := by
  constructor <;> simp [s01,s02,s12,s10,s20,s21] <;> grind

-- Conversely the exact closure equations give the stated inverse radial parameters.
theorem inverse_radial (x y z a b c u v w : Int)
  (h1 : x*v-a-(y*w-b)-(y*u-b)+(z*v-c)=0)
  (h2 : x*w-a+(y*w-b)-(z*u-c)-(z*v-c)=0) :
  (x+y+z)*u=x*(u+v+w)+a+b+c-3*a ∧
  (x+y+z)*v=y*(u+v+w)+a+b+c-3*b ∧
  (x+y+z)*w=z*(u+v+w)+a+b+c-3*c := by
  grind

-- Signed double lattice area from six ordered edge vectors.
def area (a b c d e f : Int) :=
  a*b+a*c-a*e-a*f+b*c+b*d-b*f+c*d+c*e+d*e+d*f+e*f

theorem opposite_area (a b c d e f : Int)
  (h1 : a-c-d+f=0) (h2 : b+c-e-f=0) :
  2*area a b c d e f = (a+d)*(b+e)+(b+e)*(c+f)+(c+f)*(a+d)-(a-d)^2 := by
  have hd : d=a-c+f := by omega
  have he : e=b+c-f := by omega
  rw [hd,he]; simp [area]; grind

def areaNum (x y z a b c R : Int) := area
  (s01 x y z a b c R) (s02 x y z a b c R) (s12 x y z a b c R)
  (s10 x y z a b c R) (s20 x y z a b c R) (s21 x y z a b c R)

theorem area_quadratic (x y z a b c R : Int) :
    areaNum x y z a b c R = areaNum x y z a b c 0 +
    2*x*y*z*(x+y+z)*R^2 - 4*(x+y+z)*(a*y*z+b*x*z+c*x*y)*R := by
  simp [areaNum,area,s01,s02,s12,s10,s20,s21]; grind

-- Opposite-side discrepancy of the model X_i=A+t_i^2, without denominators.
theorem opposite_cubic (A a b c R : Int) :
  s01 (A+a^2) (A+b^2) (A+c^2) a b c R -
  s10 (A+a^2) (A+b^2) (A+c^2) a b c R = -(a-b)*(a-c)*(b-c) := by
  simp [s01,s10]; grind

-- Stable expression for the intercept of side ij at R0=sum t_i/X_i.
-- Multiplication by X_j X_k clears the two remaining denominators.
theorem centered_intercept (A a b c : Int) :
  let x := A+a^2
  let y := A+b^2
  let z := A+c^2
  x*(y*(a*y*z+b*x*z+c*x*y)+(a+b+c-3*b)*x*y*z) - (x+y+z)*a*x*y*z =
  x*y*((c-b)*x*z+y*(c-a)*(A-c*a)+(b-c)*(b+c)*a*z) := by
  simp; grind

-- Exact antisymmetry of the rational edge flux after clearing positive denominators.
theorem flux_pair (h k : Int) :
  (h-1)*(k+1)+(k-1)*(h+1)=2*(h*k-1) := by grind

-- Rational reference identity: T=2 sqrt(2)-2 obeys T^2+4T=4.
theorem reference (m n : Int) (h : m*m+4*m*n=4*n*n) :
  2*(m+n)^2=6*n*n+m*m := by grind

#print axioms closure
#print axioms inverse_radial
#print axioms opposite_area
#print axioms area_quadratic
#print axioms opposite_cubic
#print axioms centered_intercept
#print axioms flux_pair
#print axioms reference
end HexAxis63
