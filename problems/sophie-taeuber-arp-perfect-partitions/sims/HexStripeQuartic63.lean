import Lean
import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexStripeQuartic63

-- The one-dimensional null-Lagrangian energy cancellation.
theorem row_energy_scalar (u v w : Int) :
    -2*u*(v+w-2*u)-(v-u)^2-(u-w)^2 = -(v*v+w*w-2*u*u) := by grind

-- Summation by parts around the four-residue circle, with an arbitrary
-- vertical second-difference field z and horizontal slopes u.
theorem four_cycle_ibp (u0 u1 u2 u3 z0 z1 z2 z3 : Int) :
    (u0-u3)*z0+(u1-u0)*z1+(u2-u1)*z2+(u3-u2)*z3 =
      -(u0*(z1-z0)+u1*(z2-z1)+u2*(z3-z2)+u3*(z0-z3)) := by grind

-- The beta cross terms cancel when the horizontal-slope sums are zero.
theorem four_mixed_squares (u0 u1 u2 u3 b : Int)
    (h : u0+u1+u2+u3=0) :
    (b+u0)^2+(b+u1)^2+(b+u2)^2+(b+u3)^2 =
      4*b*b+u0*u0+u1*u1+u2*u2+u3*u3 := by grind

-- After summing the leading-area coefficients over four residues.
theorem leading_convexity (a d x y : Int)
    (ha : 0<a) (hd : 1<d)
    (h : 2*(d-1)*a*x=d*(y*y+(x-y)*(x-y))) : 0≤x := by
  have hp := Int.mul_pos (Int.mul_pos (by omega : 0<(2:Int)) (show 0<d-1 by omega)) ha
  have hq1 := Int.sq_nonneg y
  have hq2 := Int.sq_nonneg (x-y)
  have hq := Int.mul_nonneg (show 0≤d by omega) (show 0≤y*y+(x-y)*(x-y) by grind)
  apply Classical.byContradiction
  intro hn
  have hh := Int.mul_neg_of_pos_of_neg hp (show x<0 by omega)
  omega

-- Equal null rays along a hole row propagate across the whole four-cycle
-- unless the horizontal edge factor vanishes.
theorem special_shear (a b : Int) (h : b*(b+a)=0) : b=0 ∨ b= -a := by
  rcases Int.mul_eq_zero.mp h with h0|h1
  · exact Or.inl h0
  · exact Or.inr (by omega)

structure Shape where
  x : Int
  y : Int
  c : Int
  e : Int

def area (s : Shape) : Int := 2*s.x*s.y-s.c*s.c-s.e*s.e
-- Reflection (i,j) -> (j-i,j).
def reflect (s : Shape) : Shape := ⟨s.x,s.x+s.y-s.c-s.e,s.x-s.c,s.x-s.e⟩

theorem reflected_mass (s : Shape) : area (reflect s)=area s := by
  cases s; simp [area,reflect]; grind

theorem reflected_null_ray (a : Int) : reflect ⟨a,a,a,a⟩=⟨a,0,0,0⟩ := by
  simp [reflect]

theorem reflected_shear (a b : Int) (h : b= -a) : -a-b=0 := by omega

-- A constant positive vertical width and constant clips force a constant
-- horizontal width whenever the two areas agree.
theorem constant_width (x z y c e : Int) (hy : 0<y)
    (h : 2*x*y-c*c-e*e=2*z*y-c*c-e*e) : x=z := by
  have hm : (x-z)*(2*y)=0 := by grind
  have hx : x-z=0 := (Int.mul_eq_zero.mp hm).resolve_right (by omega)
  omega

-- Exact power bookkeeping for R*L^2 <= sqrt(A*K), L ~ R^(2/3).
theorem radius_power (r l a k : Int) (h : 3*l=2*r) (hr : 2*r+4*l≤a+k) :
    14*r≤3*(a+k) := by omega

#print axioms row_energy_scalar
#print axioms four_cycle_ibp
#print axioms four_mixed_squares
#print axioms leading_convexity
#print axioms special_shear
#print axioms reflected_mass
#print axioms reflected_null_ray
#print axioms reflected_shear
#print axioms constant_width
#print axioms radius_power
end HexStripeQuartic63
