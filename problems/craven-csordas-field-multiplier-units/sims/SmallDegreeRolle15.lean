import Std

namespace SmallDegreeRolle15
open Lean.Grind

section Ring
variable {K : Type} [CommRing K]

def r1 (u v w : K) := u+v+w
def r2 (u v w : K) := u-v-w
def r3 (u v w : K) := -u+v-w
def r4 (u v w : K) := -u-v+w

theorem sum_roots (u v w : K) :
    r1 u v w + r2 u v w + r3 u v w + r4 u v w = 0 := by
  unfold r1 r2 r3 r4
  grind

theorem second_roots (u v w : K) :
    r1 u v w*r2 u v w + r1 u v w*r3 u v w + r1 u v w*r4 u v w +
    r2 u v w*r3 u v w + r2 u v w*r4 u v w + r3 u v w*r4 u v w =
    -2*(u*u+v*v+w*w) := by
  unfold r1 r2 r3 r4
  grind

theorem third_roots (u v w : K) :
    r1 u v w*r2 u v w*r3 u v w + r1 u v w*r2 u v w*r4 u v w +
    r1 u v w*r3 u v w*r4 u v w + r2 u v w*r3 u v w*r4 u v w =
    8*u*v*w := by
  unfold r1 r2 r3 r4
  grind

theorem derivative_identity (u v w x : K) :
    (x-r2 u v w)*(x-r3 u v w)*(x-r4 u v w) +
    (x-r1 u v w)*(x-r3 u v w)*(x-r4 u v w) +
    (x-r1 u v w)*(x-r2 u v w)*(x-r4 u v w) +
    (x-r1 u v w)*(x-r2 u v w)*(x-r3 u v w) =
    4*(x*x*x - (u*u+v*v+w*w)*x - 2*u*v*w) := by
  unfold r1 r2 r3 r4
  grind

theorem depression_identity (a b c : K) (h : a+b+c=0) :
    2*(a*b+a*c+b*c) = -(a*a+b*b+c*c) := by
  have h' : (a+b+c)*(a+b+c)=0 := by rw [h]; grind
  grind

theorem cubic_disc_identity (a b c : K) (h : a+b+c=0) :
    (a-b)^2*(a-c)^2*(b-c)^2 = -4*(a*b+a*c+b*c)^3 - 27*(a*b*c)^2 := by
  have hc : c = -a-b := by grind
  rw [hc]
  grind
end Ring

section Field
variable {K : Type} [Field K]

theorem normalized_parameters (s t a : K) (h2 : (2:K) ≠ 0)
    (hs : s*s = 2+2*a) (ht : t*t=2-2*a) :
    let u := (s+t)/2
    let v := (s-t)/2
    u*u+v*v+1=3 ∧ u*v=a := by
  have hi := Field.mul_inv_cancel h2
  dsimp
  constructor <;> grind

theorem pythagorean_discriminant (x y r : K) (hr : r*r=3) (hn : r ≠ 0) :
    (x+y/r)^2 - (x+y/r)*(x-y/r)+(x-y/r)^2=x*x+y*y := by
  have hi := Field.mul_inv_cancel hn
  grind
end Field

end SmallDegreeRolle15

#print axioms SmallDegreeRolle15.sum_roots
#print axioms SmallDegreeRolle15.second_roots
#print axioms SmallDegreeRolle15.third_roots
#print axioms SmallDegreeRolle15.derivative_identity
#print axioms SmallDegreeRolle15.depression_identity
#print axioms SmallDegreeRolle15.cubic_disc_identity
#print axioms SmallDegreeRolle15.normalized_parameters
#print axioms SmallDegreeRolle15.pythagorean_discriminant
