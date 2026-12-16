import Std

/- Scalar algebra for the all-Dyson kernel proof. The actual integral,
   finite matrix resolvent signs, stability and analytic root arguments
   are mathematical, not formalized by these declarations. -/
namespace DysonKernel120

def phi (x : Int) : Int := x * (1-x)
def lam (j c : Int) : Int := j*(j+c)
def gap (m j c g : Int) : Int := (m-j)*(m+j+c+g)

theorem phi_division (u z : Int) :
    phi u = (u+z-1)*(z-u)+phi z := by unfold phi; grind

theorem phi_pair (u v z : Int) :
    phi u*(z-v)-phi v*(z-u) =
      (u-v)*((z-u)*(z-v)+phi z) := by unfold phi; grind

theorem cross_division (u z y : Int) :
    phi u*(y-z) = (z-y)*(z-u)*(y-u)+phi z*(y-u)-phi y*(z-u) := by
  unfold phi
  grind

theorem diagonal_gap (m j c g : Int) :
    lam m c - lam j c + g*(m-j) = gap m j c g := by
  unfold lam gap
  grind

theorem ratio_numerator (m j c g : Int) :
    gap m (j+1) c g + g*(2*j+c+2) =
      (m-j-1+g)*(m+j+c+1) := by unfold gap; grind

theorem ratio_sign (m j c g : Int) :
    (m-j-1+g)*(m+j+c+1)-gap m j c g = (g-1)*(2*j+c+1) := by
  unfold gap
  grind

theorem shifted_eigenvalue (m j c g : Int) :
    lam m c-lam j c+g*(2*m+c+g)=(m-j+g)*(m+j+c+g) := by
  unfold lam
  grind

theorem integer_shift (m j c g : Int) :
    (m-j+g)*(m+j+c+g) =
      gap m j c g + g*(2*m+c+g-(m-j)) := by unfold gap; grind

theorem euler_polarization (z y : Int) :
    phi z-phi y = (z-y)*(1-z-y) ∧
    phi z*y-phi y*z = -(z-y)*z*y := by unfold phi; constructor <;> grind

theorem homogeneous_curve (t u : Int) :
    (t^2-u)*((1-t)^2-u) = (t*(t-1))^2-2*u*t*(t-1)-phi u := by
  unfold phi
  grind

theorem shift_euler (a m k : Int) :
    (a-m)+(m-k)=a-k := by omega

theorem shift_positive (a m k : Int) (ha : m<a) (hk : k≤m) : 0<a-k := by omega

theorem two_coordinate_distance (a b : Int) :
    a*a+b*b-2*a*b=(a-b)^2 := by grind

#print axioms phi_division
#print axioms phi_pair
#print axioms cross_division
#print axioms diagonal_gap
#print axioms ratio_numerator
#print axioms ratio_sign
#print axioms shifted_eigenvalue
#print axioms integer_shift
#print axioms euler_polarization
#print axioms homogeneous_curve
#print axioms shift_euler
#print axioms shift_positive
#print axioms two_coordinate_distance
end DysonKernel120
