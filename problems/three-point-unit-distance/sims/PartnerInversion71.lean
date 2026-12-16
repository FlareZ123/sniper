import Std

/-!
A finite exact witness for a conformal inversion of the unit sphere that
exchanges two sphere points whose Euclidean distance is not one.  The
coordinates are stored homogeneously so every certificate is checked by the
kernel using integer arithmetic only.

This witness shows that an ambient Möbius automorphism of the sphere need
not be a Euclidean isometry.  It does not by itself identify the specific
source-partner involution in the geometric problem.
-/

structure HPoint3 where
  x : Int
  y : Int
  z : Int
  w : Int
  deriving DecidableEq, Repr

def onUnitSphere (p : HPoint3) : Prop :=
  p.x^2 + p.y^2 + p.z^2 = p.w^2

def chordNumerator (p q : HPoint3) : Int :=
  (p.x*q.w - q.x*p.w)^2 +
  (p.y*q.w - q.y*p.w)^2 +
  (p.z*q.w - q.z*p.w)^2

def chordDenominator (p q : HPoint3) : Int := (p.w*q.w)^2

def source : HPoint3 := { x := 0, y := 1, z := 0, w := 1 }
def partner : HPoint3 := { x := 12, y := 5, z := 0, w := 13 }

theorem source_on_unit_sphere : onUnitSphere source := by
  change 0^2 + 1^2 + 0^2 = 1^2
  decide

theorem partner_on_unit_sphere : onUnitSphere partner := by
  change 12^2 + 5^2 + 0^2 = 13^2
  decide

theorem chord_squared_numerator : chordNumerator source partner = 208 := by
  decide

theorem chord_squared_denominator : chordDenominator source partner = 169 := by
  decide

theorem partner_not_unit_distance :
    chordNumerator source partner ≠ chordDenominator source partner := by
  decide

/-!
The corresponding inversion is
  I(x) = c + lambda * (x-c) / |x-c|^2,
with c=(3/2,0,0), lambda=5/4 and x=(0,1,0).  Its image is
(12/13,5/13,0).  The next identities are the exact cross-multiplied
coordinate checks, and 3^2 = 2^2 + 5 is the sphere-preservation condition
|c|^2 = 1 + lambda for the unit sphere.
-/

theorem inversion_sphere_parameter : 3^2 = 2^2 + 5 := by
  decide

theorem inversion_radius_numerator : 13 = 3^2 + 2^2 := by
  decide

theorem inversion_x_coordinate :
    2*12 - 3*13 = 5*(2*0 - 3*1) := by
  decide

theorem inversion_y_coordinate :
    5*1 - 0*13 = 5*(1*1 - 0*1) := by
  decide

#print axioms source_on_unit_sphere
#print axioms partner_on_unit_sphere
#print axioms partner_not_unit_distance
