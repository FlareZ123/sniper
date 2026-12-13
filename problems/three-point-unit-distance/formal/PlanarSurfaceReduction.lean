import Lean

namespace PlanarSurfaceReduction

variable {K : Type} [Field K]

/-- If the sphere is centered in the plane z=0, unit distance from (x,y,0)
to a point (u,v,w) on the sphere is a line equation in the projected (u,v)-plane. -/
theorem plane_sphere_projection
    (x y u v w radiusSq : K)
    (hSphere : u^2 + v^2 + w^2 = radiusSq) :
    (x - u)^2 + (y - v)^2 + w^2 = 1 ↔
      2*x*u + 2*y*v = x^2 + y^2 + radiusSq - 1 := by
  constructor <;> intro h <;> linear_combination hSphere + h

/-- For perpendicular planes y=0 and z=0, unit distance becomes incidence
between a paraboloid image point and a line. -/
theorem perpendicular_plane_projection
    (x z u v : K) :
    (x - u)^2 + z^2 + v^2 = 1 ↔
      x^2 + z^2 = 2*u*x + 1 - u^2 - v^2 := by
  constructor <;> intro h <;> linear_combination h

end PlanarSurfaceReduction
