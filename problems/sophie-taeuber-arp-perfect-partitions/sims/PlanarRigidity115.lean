import Std

/-! Exact scalar identities underlying quantitative planar-map rigidity.
Real geometry, linear algebra and counting are proved in the manuscript. -/
namespace PlanarRigidity115

def lor (s u c d : Int) : Int := s*s-u*u-2*c*c-2*d*d

def bil (s u c d t x y z : Int) : Int := s*t-u*x-2*c*y-2*d*z

-- The integer-scaled midpoint area identity.
theorem parallelogram (s u c d t x y z : Int) :
    lor (s+t) (u+x) (c+y) (d+z) +
      lor (s-t) (u-x) (c-y) (d-z) =
      2*lor s u c d+2*lor t x y z := by
  unfold lor
  grind

theorem midpoint_difference (s u c d t x y z : Int) :
    lor s u c d-lor t x y z =
      bil (s+t) (u+x) (c+y) (d+z) (s-t) (u-x) (c-y) (d-z) := by
  unfold lor bil
  grind

-- Integer-scaled projection orthogonal to the positive midpoint.
theorem projection_tangent (s u c d t x y z : Int) :
    let k := lor s u c d
    let h := bil s u c d t x y z
    bil s u c d (k*t-h*s) (k*x-h*u) (k*y-h*c) (k*z-h*d)=0 := by
  dsimp [lor, bil]
  grind

theorem projection_norm (s u c d t x y z : Int) :
    let k := lor s u c d
    let h := bil s u c d t x y z
    lor (k*t-h*s) (k*x-h*u) (k*y-h*c) (k*z-h*d) =
      k*k*lor t x y z-k*h*h := by
  dsimp [lor, bil]
  grind

-- Exact weighted Lagrange identity for the three spatial coordinates.
theorem spatial_cauchy (u c d x y z : Int) :
    (u*u+2*c*c+2*d*d)*(x*x+2*y*y+2*z*z)-
      (u*x+2*c*y+2*d*z)^2 =
      2*(u*y-c*x)^2+2*(u*z-d*x)^2+4*(c*z-d*y)^2 := by grind

-- The tangent direction has a definite negative Lorentz norm.
theorem tangent_identity (s u c d t x y z : Int)
    (h : bil s u c d t x y z=0) :
    -s*s*lor t x y z =
      lor s u c d*(x*x+2*y*y+2*z*z)+
        2*(u*y-c*x)^2+2*(u*z-d*x)^2+4*(c*z-d*y)^2 := by
  have h1 : s*t=u*x+2*c*y+2*d*z := by unfold bil at h; omega
  have h2 : (s*t)^2=(u*x+2*c*y+2*d*z)^2 := by rw [h1]
  have h3 := spatial_cauchy u c d x y z
  unfold lor
  grind

theorem tangent_bound (s u c d t x y z : Int)
    (h : bil s u c d t x y z=0) :
    lor s u c d*(x*x+2*y*y+2*z*z) ≤ -s*s*lor t x y z := by
  have h1 := tangent_identity s u c d t x y z h
  have h2 := Int.sq_nonneg (u*y-c*x)
  have h3 := Int.sq_nonneg (u*z-d*x)
  have h4 := Int.sq_nonneg (c*z-d*y)
  omega

-- Distinct normalized lattice coordinates have an integral cross-gap.
theorem fraction_gap (a b p q : Int) (h : a*q≠b*p) :
    1≤a*q-b*p ∨ 1≤b*p-a*q := by omega

-- Vertex count from Euler and degree sum, including six boundary exceptions.
theorem vertex_edge_bound (r v e : Nat) (he : v+r=e+1)
    (hd : 3*v≤2*e+6) : v≤2*r+4 ∧ e≤3*r+3 := by omega

-- Dimension and minor size used in the Cramer estimate.
theorem dimension_bound (r v : Nat) (h : v≤2*r+4) :
    2*r+2*v≤6*r+8 := by omega

#print axioms parallelogram
#print axioms midpoint_difference
#print axioms projection_tangent
#print axioms projection_norm
#print axioms spatial_cauchy
#print axioms tangent_identity
#print axioms tangent_bound
#print axioms fraction_gap
#print axioms vertex_edge_bound
#print axioms dimension_bound
end PlanarRigidity115
