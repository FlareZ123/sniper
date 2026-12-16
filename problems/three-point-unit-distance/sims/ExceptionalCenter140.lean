import Std

/-!
Exact core-Lean certificates for the two exceptional-center normal forms
in the three-point unit-distance rational-map classification.

The algebraic identities are cross-multiplied, so no denominator is silently
cancelled. The final inversion lemma sends the tangent plane at a unit vector
c to the unit sphere centered at c.
-/
namespace ExceptionalCenter140

/-- The stereographic image of a point in the plane has unit norm. -/
theorem stereographic_center_unit (a b : Rat) :
    (2*a)^2 + (2*b)^2 + (a^2 + b^2 - 1)^2 = (a^2 + b^2 + 1)^2 := by
  grind

/-- The plane normal form maps each unit sphere centered in z=0
    into the tangent plane at the corresponding stereographic point. -/
theorem plane_tangent_factor (a b x y z : Rat) :
    4*a*x + 4*b*y + (a^2+b^2-1)*(x^2+y^2+z^2-2)
      - (a^2+b^2+1)*(x^2+y^2+z^2)
      = -2*((x-a)^2+(y-b)^2+z^2-1) := by
  grind

theorem plane_center_tangent (a b x y z : Rat)
    (h : (x-a)^2+(y-b)^2+z^2=1) :
    4*a*x + 4*b*y + (a^2+b^2-1)*(x^2+y^2+z^2-2)
      = (a^2+b^2+1)*(x^2+y^2+z^2) := by
  have h' := plane_tangent_factor a b x y z
  rw [h] at h'
  grind

/-- The radial normal form maps each unit sphere centered on |p|=R
    into the tangent plane at p/R. -/
theorem sphere_tangent_factor (r x y z px py pz : Rat) :
    (2*(px*x+py*y+pz*z) - (r^2+x^2+y^2+z^2-1)
      = -((x-px)^2+(y-py)^2+(z-pz)^2-1))
      ↔ px^2+py^2+pz^2 = r^2 := by
  grind

theorem sphere_center_tangent (r x y z px py pz : Rat)
    (hp : px^2+py^2+pz^2=r^2)
    (h : (x-px)^2+(y-py)^2+(z-pz)^2=1) :
    2*(px*x+py*y+pz*z) = r^2+x^2+y^2+z^2-1 := by
  have h' := (sphere_tangent_factor r x y z px py pz).2 hp
  rw [h] at h'
  grind

/-- Inversion x ↦ 2x/|x|² sends the tangent plane c·x=1,
    for |c|=1, to the unit sphere centered at c. -/
theorem inversion_tangent_plane
    (cx cy cz yx yy yz : Rat)
    (hc : cx^2+cy^2+cz^2=1)
    (ht : cx*yx+cy*yy+cz*yz=1)
    (hn : yx^2+yy^2+yz^2 ≠ 0) :
    (2*yx/(yx^2+yy^2+yz^2)-cx)^2
      +(2*yy/(yx^2+yy^2+yz^2)-cy)^2
      +(2*yz/(yx^2+yy^2+yz^2)-cz)^2 = 1 := by
  grind

end ExceptionalCenter140

#print axioms ExceptionalCenter140.stereographic_center_unit
#print axioms ExceptionalCenter140.plane_tangent_factor
#print axioms ExceptionalCenter140.plane_center_tangent
#print axioms ExceptionalCenter140.sphere_tangent_factor
#print axioms ExceptionalCenter140.sphere_center_tangent
#print axioms ExceptionalCenter140.inversion_tangent_plane
