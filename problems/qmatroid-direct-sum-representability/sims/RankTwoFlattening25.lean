import Lean
open Lean.Grind

/-! Explicit determinant realizations of the split and tangent normal forms
    of two-dimensional pencils of 2-by-2 matrices. -/
namespace RankTwoFlattening25
variable {F : Type} [CommRing F]

def det3 (a b c d e f g h i : F) : F :=
  a * (e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

def det4 (a b c d e f g h i j k l m n o p : F) : F :=
  a * det3 f g h j k l n o p - b * det3 e g h i k l m o p +
  c * det3 e f h i j l m n p - d * det3 e f g i j k m n o

set_option maxHeartbeats 10000000 in
theorem splitSplit (a b c x y z w : F) :
  det4 1 x 0 0 (-a*y) 1 y 0 0 0 1 z ((a*b-c)*w) 0 (-b*w) 1 =
  1 + a*x*y + b*z*w + c*x*y*z*w := by
  simp [det4, det3]
  <;> grind

set_option maxHeartbeats 10000000 in
theorem tangentSplit (b c d x y z w : F) :
  det4 (1+c*x) (c*x) x 0 (c*y) (1+c*y) y 0
    0 0 1 z ((d-c*b)*w) ((d-c*b)*w) (-b*w) 1 =
  1 + c*(x+y) + b*z*w + d*(x+y)*z*w := by
  simp [det4, det3]
  <;> grind

set_option maxHeartbeats 10000000 in
theorem tangentTangent (b c d x y z w : F) :
  det4 (1+b*x) (b*x) x x (b*y) (1+b*y) y y
    (-(d-b*c)*z) (-(d-b*c)*z) (1+c*z) (c*z)
    (-(d-b*c)*w) (-(d-b*c)*w) (c*w) (1+c*w) =
  1 + b*(x+y) + c*(z+w) + d*(x+y)*(z+w) := by
  simp [det4, det3]
  <;> grind

#print axioms splitSplit
#print axioms tangentSplit
#print axioms tangentTangent
end RankTwoFlattening25
