import Std

/-! Exact scalar algebra for the degree-explicit unit-midpoint-support bound.
The differential geometry, Bezout, curve decomposition, probabilistic
critical-point charging, and crossing inequality are proved in prose. -/
namespace MidpointSurface143

structure V where
  x : Rat
  y : Rat
  z : Rat

def add (u v : V) : V := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def sub (u v : V) : V := ⟨u.x-v.x,u.y-v.y,u.z-v.z⟩
def scale (s : Rat) (u : V) : V := ⟨s*u.x,s*u.y,s*u.z⟩
def dot (u v : V) : Rat := u.x*v.x+u.y*v.y+u.z*v.z
def cross (u v : V) : V := ⟨u.y*v.z-u.z*v.y,u.z*v.x-u.x*v.z,u.x*v.y-u.y*v.x⟩
def sq (u : V) : Rat := dot u u

/-- The two normals defining a common-neighbor circle give a tangent
perpendicular to the chord of the two pole vertices. -/
theorem commonCircleTangent (p q r : V) :
    dot (cross (sub p q) (sub p r)) (sub r q) = 0 := by
  cases p; cases q; cases r
  simp [dot,cross,sub]
  grind

/-- Same tangent is perpendicular to both unit-sphere radii. -/
theorem commonCircleNormals (p q r : V) :
    dot (cross (sub p q) (sub p r)) (sub p q) = 0 ∧
    dot (cross (sub p q) (sub p r)) (sub p r) = 0 := by
  cases p; cases q; cases r
  simp [dot,cross,sub]
  grind

/-- Reflection at the midpoint reverses its sphere normal. -/
theorem oppositeRadii (p q : V) :
    sub (scale (1/2) (add p q)) p = scale (-1) (sub (scale (1/2) (add p q)) q) := by
  cases p; cases q
  simp [sub,scale,add]
  constructor <;> grind

/-- Half-radius sphere is exactly the image of the unit sphere under the
midpoint map, with no division by a displacement coordinate. -/
theorem midpointRadius (p q : V) :
    sq (sub (scale (1/2) (add p q)) p) = (1/4) * sq (sub q p) := by
  cases p; cases q
  simp [sq,dot,sub,scale,add]
  grind

structure Sym where
  a : Rat
  b : Rat
  c : Rat
  d : Rat
  e : Rat
  f : Rat

def mul (H : Sym) (u : V) : V :=
  ⟨H.a*u.x+H.b*u.y+H.c*u.z,H.b*u.x+H.d*u.y+H.e*u.z,H.c*u.x+H.e*u.y+H.f*u.z⟩
def adj (H : Sym) : Sym :=
  ⟨H.d*H.f-H.e^2,H.c*H.e-H.b*H.f,H.b*H.e-H.c*H.d,
   H.a*H.f-H.c^2,H.b*H.c-H.a*H.e,H.a*H.d-H.b^2⟩
def tr (H : Sym) : Rat := H.a+H.d+H.f

/-- The cofactor formula for the determinant of the restricted Hessian.
It is valid for arbitrary vectors, not only an orthonormal frame. -/
theorem restrictedDet (H : Sym) (u v : V) :
    dot u (mul H u) * dot v (mul H v) - (dot u (mul H v))^2 =
      dot (cross u v) (mul (adj H) (cross u v)) := by
  cases H; cases u; cases v
  simp [dot,mul,adj,cross]
  grind

/-- The trace of the tangent restriction after alignment of the normal.
The general formula follows by orthogonal basis invariance in prose. -/
theorem restrictedTraceNormal (H : Sym) (s : Rat) :
    sq ⟨0,0,s⟩ * tr H - dot ⟨0,0,s⟩ (mul H ⟨0,0,s⟩) =
      s^2*(H.a+H.d) := by
  cases H
  simp [sq,dot,mul,tr]
  grind

/-- Normal-coordinate Gaussian-curvature numerator at principal curvatures
+2,-2. Here s is the length of the gradient. -/
theorem oppositeCurvatures (s b c e f : Rat) :
    let H : Sym := ⟨2*s,b,c,-2*s,e,f⟩
    dot ⟨0,0,s⟩ (mul (adj H) ⟨0,0,s⟩) + 4*(sq ⟨0,0,s⟩)^2 = -(s*b)^2 := by
  simp [dot,mul,adj,sq]
  grind

end MidpointSurface143

#print axioms MidpointSurface143.commonCircleTangent
#print axioms MidpointSurface143.commonCircleNormals
#print axioms MidpointSurface143.oppositeRadii
#print axioms MidpointSurface143.midpointRadius
#print axioms MidpointSurface143.restrictedDet
#print axioms MidpointSurface143.restrictedTraceNormal
#print axioms MidpointSurface143.oppositeCurvatures
