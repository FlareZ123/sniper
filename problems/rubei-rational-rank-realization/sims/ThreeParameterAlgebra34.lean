import Lean

/-!
Scalar algebra supporting the paper proof in
three-parameter-density-agent34.md.

The statements below hold in an arbitrary field of characteristic different
from two (where that assumption is used), so they apply to real points, not
merely to rational test inputs. They certify determinant normal forms, the
singular cubic classification, and constancy of a quadratic on its critical
set. They do NOT formalize rational density, matrix rank, quotient dimensions,
interval boundaries, or the complete three-parameter theorem.
-/

namespace ThreeParameterAlgebra34

open Lean.Grind

variable {F : Type} [Field F]

def det2 (a b c d : F) : F := a*d-b*c

def det3 (a b c d e f g h i : F) : F :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def cubic (a b c d x y z : F) : F :=
  x*y*z-a*x-b*y-c*z+d

theorem diagonal_determinant
    (x y z a12 a13 a21 a23 a31 a32 : F) :
    det3 x a12 a13 a21 y a23 a31 a32 z =
      cubic (a23*a32) (a13*a31) (a12*a21)
        (a12*a23*a31+a13*a21*a32) x y z := by
  unfold det3 cubic
  grind

theorem rank_one_update_determinant_affine
    (a b c d p q r s t : F) :
    det2 (a+t*p*r) (b+t*p*s) (c+t*q*r) (d+t*q*s) =
      det2 a b c d+t*(a*q*s+d*p*r-b*q*r-c*p*s) := by
  unfold det2
  grind

theorem critical_cubic_product (a b c d x y z : F)
    (hf : cubic a b c d x y z = 0)
    (hx : y*z = a) (hy : x*z = b) (hz : x*y = c) :
    2*x*y*z = d := by
  unfold cubic at hf
  grind

theorem critical_cubic_nonzero_coordinates (a b c d x y z : F)
    (hf : cubic a b c d x y z = 0)
    (hx : y*z = a) (hy : x*z = b) (hz : x*y = c)
    (hd : d ≠ 0) :
    x = d/(2*a) ∧ y = d/(2*b) ∧ z = d/(2*c) := by
  have hp := critical_cubic_product a b c d x y z hf hx hy hz
  have hax : (2*a)*x = d := by grind
  have hby : (2*b)*y = d := by grind
  have hcz : (2*c)*z = d := by grind
  have ha : 2*a ≠ 0 := by intro h; grind
  have hb : 2*b ≠ 0 := by intro h; grind
  have hc : 2*c ≠ 0 := by intro h; grind
  have hai := Field.mul_inv_cancel ha
  have hbi := Field.mul_inv_cancel hb
  have hci := Field.mul_inv_cancel hc
  simp only [Field.div_eq_mul_inv]
  constructor
  · grind
  constructor <;> grind

theorem critical_cubic_zero_coordinates (a b c x y z : F)
    (h2 : (2 : F) ≠ 0)
    (hf : cubic a b c 0 x y z = 0)
    (hx : y*z = a) (hy : x*z = b) (hz : x*y = c) :
    (x = 0 ∧ b = 0 ∧ c = 0) ∨
    (y = 0 ∧ a = 0 ∧ c = 0) ∨
    (z = 0 ∧ a = 0 ∧ b = 0) := by
  have hp := critical_cubic_product a b c 0 x y z hf hx hy hz
  have hp' : (2 : F)*(x*y*z) = 0 := by grind
  have hxyz : x*y*z = 0 := (Field.of_mul_eq_zero hp').resolve_left h2
  rcases Field.of_mul_eq_zero hxyz with hxy | hzz
  · rcases Field.of_mul_eq_zero hxy with hxx | hyy
    · left; constructor; exact hxx; constructor <;> grind
    · right; left; constructor; exact hyy; constructor <;> grind
  · right; right; constructor; exact hzz; constructor <;> grind

theorem zero_cubic_coordinate_planes (a b c y z x : F) :
    cubic a 0 0 0 0 y z = 0 ∧
    cubic 0 b 0 0 x 0 z = 0 ∧
    cubic 0 0 c 0 x y 0 = 0 := by
  unfold cubic
  constructor; grind
  constructor <;> grind

def quadratic (a b c d e f g x y z : F) : F :=
  a*x*y+b*x*z+c*y*z+d*x+e*y+f*z+g

theorem quadratic_critical_values_equal
    (a b c d e f g x y z X Y Z : F)
    (h2 : (2 : F) ≠ 0)
    (hxx : a*y+b*z+d = 0)
    (hxy : a*x+c*z+e = 0)
    (hxz : b*x+c*y+f = 0)
    (hXx : a*Y+b*Z+d = 0)
    (hXy : a*X+c*Z+e = 0)
    (hXz : b*X+c*Y+f = 0) :
    quadratic a b c d e f g x y z =
      quadratic a b c d e f g X Y Z := by
  have hp : (2 : F)*(quadratic a b c d e f g x y z -
      quadratic a b c d e f g X Y Z) = 0 := by
    unfold quadratic
    grind
  have hz := (Field.of_mul_eq_zero hp).resolve_left h2
  grind

theorem column_line_intersection
    (c1 c2 u1 u2 v1 v2 : F)
    (huv : u1*v2-u2*v1 ≠ 0) :
    let t := -(c1*v2-c2*v1)/(u1*v2-u2*v1)
    (c1+t*u1)*v2-(c2+t*u2)*v1 = 0 := by
  have hi := Field.mul_inv_cancel huv
  simp only [Field.div_eq_mul_inv]
  grind

#print axioms diagonal_determinant
#print axioms rank_one_update_determinant_affine
#print axioms critical_cubic_product
#print axioms critical_cubic_nonzero_coordinates
#print axioms critical_cubic_zero_coordinates
#print axioms zero_cubic_coordinate_planes
#print axioms quadratic_critical_values_equal
#print axioms column_line_intersection

end ThreeParameterAlgebra34
