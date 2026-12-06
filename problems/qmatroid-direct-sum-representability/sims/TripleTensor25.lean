import Lean
open Lean.Grind

/-! Explicit determinant realizations of a pair of 2-by-2 matrices
    when the first matrix is zero or has been reduced to E00. -/
namespace TripleTensor25
variable {F : Type} [CommRing F]

def det3 (u v w : F × F × F) : F :=
  u.1 * (v.2.1 * w.2.2 - v.2.2 * w.2.1) -
  u.2.1 * (v.1 * w.2.2 - v.2.2 * w.1) +
  u.2.2 * (v.1 * w.2.1 - v.2.1 * w.1)

def slices (u0 u1 v0 v1 w0 w1 : F × F × F) : List F :=
  [det3 u0 v0 w0, det3 u0 v1 w0, det3 u1 v0 w0, det3 u1 v1 w0,
   det3 u0 v0 w1, det3 u0 v1 w1, det3 u1 v0 w1, det3 u1 v1 w1]

theorem zeroSlice (a b c d : F) :
  slices (1,0,0) (0,1,0) (-c,a,0) (-d,b,0) (0,0,0) (0,0,1)
    = [0,0,0,0,a,b,c,d] := by
  simp [slices,det3]
  <;> grind

theorem rankOneZeroCorner (a b c : F) :
  slices (1,0,0) (0,0,1) (0,1,0) (0,0,1) (0,0,1) (-c,-b,a)
    = [1,0,0,0,a,b,c,0] := by
  simp [slices,det3]
  <;> grind

theorem rankOnePivot (a b c d k : F) (h : d*k=c) :
  slices (1,0,0) (0,1,0) (0,1,k) (0,0,1) (0,0,1) (d,-b,a-k*b)
    = [1,0,0,0,a,b,c,d] := by
  simp [slices,det3]
  <;> grind

theorem commonQuadratic (a b u v : F) :
  (v*a)*b - (u*a+v*b)*(a+u*b) = -u*(a*a+u*a*b+v*b*b) := by
  grind

#print axioms zeroSlice
#print axioms rankOneZeroCorner
#print axioms rankOnePivot
#print axioms commonQuadratic
end TripleTensor25
