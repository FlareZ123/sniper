import Lean

/-! Independent local algebra for central-edge pivoting and forest-core condensation.
The graph, matrix rank and determinant block arguments are proved in prose. -/
namespace ForestCore15
open Lean.Grind

-- The two columns of the local core force pivot solve all two coordinates.
theorem pivot_x {K : Type} [Field K] (ax ay bx b_y cx cy t : K) :
  (bx*cy-b_y*cx) * (t*ax) + (-t*(ax*cy-ay*cx))*bx + (-t*(bx*ay-b_y*ax))*cx = 0 := by
  grind

theorem pivot_y {K : Type} [Field K] (ax ay bx b_y cx cy t : K) :
  (bx*cy-b_y*cx) * (t*ay) + (-t*(ax*cy-ay*cx))*b_y + (-t*(bx*ay-b_y*ax))*cy = 0 := by
  grind

-- A force on one endpoint, opposite at the other, has zero total moment.
theorem edge_moment {K : Type} [Field K] (ax ay bx b_y t : K) :
  ax*(t*(b_y-ay)) - ay*(t*(bx-ax)) + bx*(t*(ay-b_y)) - b_y*(t*(ax-bx)) = 0 := by
  grind

-- Two-terminal columns are scalar multiples of their hub edge, using an
-- incident bracket as the denominator (no coordinate-gap restriction).
theorem two_terminal_x {K : Type} [Field K] (dx dy qx qy fx fy : K)
    (h : dx*fy-dy*fx = 0) :
    (dx*qy-dy*qx)*fx = dx*(fx*qy-fy*qx) := by
  grind

theorem two_terminal_y {K : Type} [Field K] (dx dy qx qy fx fy : K)
    (h : dx*fy-dy*fx = 0) :
    (dx*qy-dy*qx)*fy = dy*(fx*qy-fy*qx) := by
  grind

-- The central-edge pivots transfer the normalization of the stress from 78
-- to 37 and 13. This identity is the cleared central normalization factor.
theorem central_normalization {K : Type} [Field K]
    (a b c d e f g h s37 s13 : K)
    (h1 : a*s37=g) (h2 : c*s13=h*s37) :
    (a*b*c*d*e*f)*s13 = g*h*b*d*e*f := by
  grind

-- The complete cleared projected-hub identity; a,b are the two denominators
-- of reciprocal Ceva coefficients and U,V their numerators.
theorem projected_hub {K : Type} [Field K]
    (t s14 s16 j u v a b U V : K)
    (h1 : a*s14*u=t*j*U) (h2 : b*s16*v=t*j*V) :
    a*b*(-t*j+s14*u+s16*v)=t*j*(b*U+a*V-a*b) := by
  grind

-- Column scaling in the reduced matrix preserves the kernel after splitting
-- the inactive columns. State the local one-column cases without matrix axioms.
theorem scale_active {K : Type} [Field K] (g x y : K) (hg : g ≠ 0)
    (h : g*x=g*y) : x=y := by
  grind

theorem scale_inactive {K : Type} [Field K] (x : K) : (0:K)*x=0 := by
  grind

#print axioms pivot_x
#print axioms pivot_y
#print axioms edge_moment
#print axioms two_terminal_x
#print axioms two_terminal_y
#print axioms central_normalization
#print axioms projected_hub
#print axioms scale_active
#print axioms scale_inactive
end ForestCore15
