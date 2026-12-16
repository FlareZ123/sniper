import Init.Omega

namespace WeakReciprocal18

-- A boundary arc has 0,1,2 acute endpoints.  Each exceptional
-- breakpoint contributes a second acute endpoint.
theorem boundary_excess (a0 a1 a2 m h q : Int)
    (hm : m = a0+a1+a2) (ha : m+h = a1+2*a2)
    (h0 : 0 <= a0) (hq : 2*a2 <= 3*q) :
    h = a2-a0 ∧ h <= a2 ∧ 2*h <= 3*q := by omega

-- The exterior walk has one incidence per ordinary breakpoint,
-- at most two at a noncorner exceptional breakpoint.
theorem outer_walk_count (ordinary triple split p m h : Int)
    (_ht : 0 <= triple) (hs : 0 <= split)
    (hm : m=ordinary+triple+split) (hh : h=triple+split)
    (hp : p=ordinary+2*triple+split) : p <= m+h := by omega

-- In axial coordinate area a triangle contributes 1/2, a rhombus 1,
-- and a regular unit hexagon 3. Remove the hexagonal holes.
theorem good_face_area_twice (r E F3 F4 F6 P : Int)
    (he : r-E+F3+F4+F6=1)
    (hi : 3*F3+4*F4+6*F6+P=2*E) :
    F3+2*F4=2*r-P-2-4*F6 := by omega

theorem total_face_area_twice (r E F3 F4 F6 P : Int)
    (he : r-E+F3+F4+F6=1)
    (hi : 3*F3+4*F4+6*F6+P=2*E) :
    F3+2*F4+6*F6=2*r-P-2+2*F6 := by omega

-- The same side-product bound works when a clip is zero or equals a span.
theorem weak_side_product (X Y C E K : Int)
    (hK : K=2*(X*Y)-C*C-E*E)
    (hc : C*C<=X*Y) (he : E*E<=X*E) : X*(Y-E)<=K := by
  rw [Int.mul_sub]
  omega

-- At site (i,j), Y-C = g(i,j-1)-g(i,j)-g(i+1,j)+g(i+1,j+1).
-- At (i+1,j), Y-E is the same expression.
theorem shared_side_weak (g00 g01 g0m g10 g11 g1m : Int) :
    (g01+g0m-2*g00)-(g10+g01-g11-g00) =
    (g11+g1m-2*g10)-(g00+g1m-g0m-g10) := by omega

-- The row identity X(i,j+1)-X(i,j)=C(i-1,j)-C(i,j).
theorem row_difference_weak (g00 g01 g10 g11 gm0 gm1 : Int) :
    (g11+gm1-2*g01)-(g10+gm0-2*g00) =
    (g00+gm1-g01-gm0)-(g10+g01-g11-g00) := by omega

-- Exponents: P <= n^(2/3+o(1)) r^(-1/3), r >= n^(1/2+eps),
-- and a good arrangement cell loses a factor n^(2*delta+o(1)).
theorem width_with_holes (n r p v w eps delta err : Int)
    (hr : 2*r >= n+2*eps) (hp : 3*p <= 2*n-r+3*err)
    (hv : v >= r-2*delta-err) (hw : w >= v-p) :
    3*w >= 4*eps-6*delta-6*err := by omega

-- If the width loss is small, the relative hole area vanishes too.
theorem hole_decay (n r eps delta : Int)
    (hr : 2*r>=n+2*eps) (hd : 2*delta<=n) :
    r-delta>=eps := by omega

-- Lx=R^(1/2+beta), Ly=R^beta; per-site high difference exponent.
theorem anisotropic_per_site (b q M m : Int)
    (hm : b*m>q*M+q+2*b) : q*M+q+2*b-b*m<0 := by omega

#print axioms boundary_excess
#print axioms outer_walk_count
#print axioms good_face_area_twice
#print axioms total_face_area_twice
#print axioms weak_side_product
#print axioms shared_side_weak
#print axioms row_difference_weak
#print axioms width_with_holes
#print axioms hole_decay
#print axioms anisotropic_per_site

end WeakReciprocal18
