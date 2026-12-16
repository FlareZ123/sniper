import Lean
import Std

namespace PerimeterMultiplicity6
set_option maxHeartbeats 1000000

-- Algebraic certificates for the accompanying analytic proof.

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a := 0) (b := x)) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have h2 := Rat.mul_nonneg hn hn
    grind

theorem central_energy (x y : Rat) :
  3*x*x-4*x*y+3*y*y+(x-y)/3+4/9-13/30 =
  (x+y)*(x+y)/2+(5/2)*(x-y+1/15)*(x-y+1/15) := by grind

theorem central_min (x y : Rat) :
  13/30 ≤ 3*x*x-4*x*y+3*y*y+(x-y)/3+4/9 := by
  have h := central_energy x y
  have h1 := sq_nonneg (x+y)
  have h2 := sq_nonneg (x-y+1/15)
  grind

theorem angular_coercivity (x y : Rat) :
  2*(x*x+(y-x)*(y-x)+y*y) = 3*x*x+4*(y-x/2)*(y-x/2) := by grind

theorem outside_cell_gap (x y : Rat) (hx : x ≤ -1/3)
    (hy : 3/10 ≤ y) (hy' : y ≤ 2/3) :
    13/30 < 3*x*x+y*(1-y) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ -x-1/3 by grind) (show 0 ≤ -x+1/3 by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ y-3/10 by grind) (show 0 ≤ 7/10-y by grind)
  grind

theorem fourier_determinant (w A B C D E c : Rat) :
  (w+2*A*c+2*B*(2*c*c-1))*(C+2*D*c) -
  (E+2*C*c+2*D*(2*c*c-1))*(A+2*B*c) =
  w*C-A*E+2*(A*D-B*C)+2*c*(w*D-B*E) := by grind

theorem slope_limit_determinant (w s c : Rat) :
  w*(s*w)+2*((7/10*w)*(-s*w)-(3/10*w)*(s*w))+2*c*w*(-s*w)
  = -s*w*w*(1+2*c) := by grind

theorem height_comparison_cleared (u v : Rat) :
  v*u*u*(1+v*v)-u*v*v*(1+u*u)=u*v*(u-v)*(1-u*v) := by grind

theorem fixed_base_perimeter_cleared (u v : Rat) :
  ((1-u*u)*v+(1-v*v)*u) = (u+v)*(1-u*v) ∧
  ((1+u*u)*v+(1+v*v)*u) = (u+v)*(1+u*v) := by grind

theorem crossed_product (u1 u2 v1 v2 : Rat) :
  u1*v1+u2*v2-u1*v2-u2*v1=(u2-u1)*(v2-v1) := by grind

theorem swapped_roots (u1 u2 v1 v2 : Rat) (h1 : u1*v1=u2*v2)
    (h2 : u1*u1+v1*v1=u2*u2+v2*v2) :
  (u1*u1-u2*u2)*(u1*u1-v2*v2)=0 := by grind

#print axioms central_energy
#print axioms central_min
#print axioms angular_coercivity
#print axioms outside_cell_gap
#print axioms fourier_determinant
#print axioms slope_limit_determinant
#print axioms height_comparison_cleared
#print axioms fixed_base_perimeter_cleared
#print axioms crossed_product
#print axioms swapped_roots
end PerimeterMultiplicity6
