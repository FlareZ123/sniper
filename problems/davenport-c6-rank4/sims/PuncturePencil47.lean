import Lean
open Lean.Grind
set_option maxHeartbeats 0
namespace PuncturePencil47
variable {K : Type} [Field K]

-- If the first centered polynomial is affine along the displacement,
-- and the difference is invariant along it, the two endpoint oddness
-- identities imply oddness at every point of the pencil. The functions
-- f, b, h are respectively the original centered value, its displacement
-- slope, and the difference polynomial on that centered input.
theorem oddPencil {V : Type} [Neg V] (f b h : V -> K)
    (h0 : forall v, f (-v) = -f v)
    (h1 : forall v, f (-v)+b (-v)+h (-v) = -(f v+b v+h v))
    (s : K) (v : V) :
    f (-v)+s*b (-v)+s*h (-v) = -(f v+s*b v+s*h v) := by
  have h2 := h0 v
  have h3 := h1 v
  grind

-- All affine combinations preserve the punctured interpolation targets.
theorem punctureValue (a b c s : K) (ha : a=c) (hb : b=c) :
    a+s*(b-a)=c := by grind

-- With a vanishing repeated-direction contraction, the cubic expansion
-- in the shift parameter is affine. This statement is independent of
-- the characteristic as a formal identity.
theorem affineAlong (s a b c d l m : K) (hc : c=0) (hd : d=0) :
    a+3*s*b+3*s*s*c+s*s*s*d+l+s*m = a+l+s*(3*b+m) := by grind

-- Exact even part of an odd cubic-plus-linear function shifted to v:
-- a=T(v,v,v), b=T(v,v,w), c=T(v,w,w), d=T(w,w,w),
-- l=L(v), m=L(w). Oddness at v means this even part vanishes.
theorem shiftedEvenPart (a b c d l m : K) :
    (a+3*b+3*c+d+l+m)+(a-3*b+3*c-d+l-m)=2*(a+l)+6*c := by grind

theorem shiftedCenterNecessity (a c l : K) (h2 : (2:K) ≠ 0)
    (h6 : (6:K) ≠ 0) (h0 : 2*(a+l)=0)
    (hv : 2*(a+l)+6*c=0) : a+l=0 /\ c=0 := by grind

-- Polarization detects the mixed bilinear contraction from its diagonal.
theorem polarize (a b c : K) (h2 : (2:K) ≠ 0)
    (ha : a=0) (hb : b=0) (hs : a+2*c+b=0) : c=0 := by grind

-- A nonzero quadratic minor cannot vanish at three distinct parameters.
theorem threeRoots (a b c x y z : K)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : a*x*x+b*x+c=0) (hy : a*y*y+b*y+c=0)
    (hz : a*z*z+b*z+c=0) : a=0 /\ b=0 /\ c=0 := by
  have hxy0 : x-y ≠ 0 := by grind
  have hxz0 : x-z ≠ 0 := by grind
  have hyz0 : y-z ≠ 0 := by grind
  have heq1 : (x-y)*(a*(x+y)+b)=0 := by grind
  have heq2 : (x-z)*(a*(x+z)+b)=0 := by grind
  have h1 : a*(x+y)+b=0 := by grind
  have h2 : a*(x+z)+b=0 := by grind
  have ha : a*(y-z)=0 := by grind
  have ha0 : a=0 := by grind
  grind

-- A two-by-two affine pencil which is the zero matrix at t has a
-- determinant with a double root there. This is the multiplicity
-- argument needed for the rank-one Hessian case, not a prime census.
theorem zeroMatrixDoubleRoot (a b c d A B C D t s : K)
    (ha : a+t*A=0) (hb : b+t*B=0)
    (hc : c+t*C=0) (hd : d+t*D=0) :
    (a+s*A)*(d+s*D)-(b+s*B)*(c+s*C) =
      (s-t)*(s-t)*(A*D-B*C) := by grind

theorem affineRoot (a b x y : K) (hxy : x ≠ y)
    (hx : a*x+b=0) (hy : a*y+b=0) : a=0 /\ b=0 := by
  have h : (x-y)*a=0 := by grind
  have h0 : x-y ≠ 0 := by grind
  grind

#print axioms oddPencil
#print axioms punctureValue
#print axioms affineAlong
#print axioms shiftedEvenPart
#print axioms shiftedCenterNecessity
#print axioms polarize
#print axioms threeRoots
#print axioms zeroMatrixDoubleRoot
#print axioms affineRoot
end PuncturePencil47
