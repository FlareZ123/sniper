import Std

/-! Denominator-cleared arithmetic for the common-neighbor path calculus.
Geometry, short-link folding, and projective specialization are proved in prose. -/
namespace DomePaths6

def A (m : Nat) (y d : Int) : Int :=
  match m with
  | 0 => 0
  | 1 => 1
  | 2 => 4*(3*d-y)
  | 3 => (8*d-3*y)^2
  | 4 => 16*(3*d-y)*(2*d-y)^2
  | 5 => (5*y^2-20*y*d+16*d^2)^2
  | 6 => 4*y^2*(3*d-y)*(3*y-8*d)^2
  | 7 => (7*y^3-28*y^2*d+64*d^3)^2
  | 8 => 64*(3*d-y)*(2*d-y)^2*(y^2-8*d^2)^2
  | 9 => (3*y-8*d)^2*(3*y^3-48*y*d^2+64*d^3)^2
  | _ => 0

theorem recurrence1 (y d : Int) :
    A 2 y d = 2*(2*d-y)*A 1 y d + 2*(4*d-y) := by
  simp [A]; grind

theorem recurrence2 (y d : Int) :
    A 3 y d = 2*(2*d-y)*A 2 y d-(4*d-y)^2*A 1 y d+2*(4*d-y)^2 := by
  simp [A]; grind

theorem recurrence3 (y d : Int) :
    A 4 y d = 2*(2*d-y)*A 3 y d-(4*d-y)^2*A 2 y d+2*(4*d-y)^3 := by
  simp [A]; grind

theorem recurrence4 (y d : Int) :
    A 5 y d = 2*(2*d-y)*A 4 y d-(4*d-y)^2*A 3 y d+2*(4*d-y)^4 := by
  simp [A]; grind

theorem recurrence5 (y d : Int) :
    A 6 y d = 2*(2*d-y)*A 5 y d-(4*d-y)^2*A 4 y d+2*(4*d-y)^5 := by
  simp [A]; grind

theorem recurrence6 (y d : Int) :
    A 7 y d = 2*(2*d-y)*A 6 y d-(4*d-y)^2*A 5 y d+2*(4*d-y)^6 := by
  simp [A]; grind

theorem recurrence7 (y d : Int) :
    A 8 y d = 2*(2*d-y)*A 7 y d-(4*d-y)^2*A 6 y d+2*(4*d-y)^7 := by
  simp [A]; grind

theorem recurrence8 (y d : Int) :
    A 9 y d = 2*(2*d-y)*A 8 y d-(4*d-y)^2*A 7 y d+2*(4*d-y)^8 := by
  simp [A]; grind

theorem path3_interpolate_first (c b e : Int) :
    2*c*(2*c*b-e)+(2*c*e-b)=(4*c^2-1)*b := by grind

theorem path3_interpolate_second (c b e : Int) :
    (2*c*b-e)+2*c*(2*c*e-b)=(4*c^2-1)*e := by grind

theorem interpolation_denom (y : Int) :
    4*(2-y)^2-(4-y)^2=y*(3*y-8) := by grind

-- A resultant certificate for the triangle type, using the two quadratics in y.
def P (x z : Int) : Int :=
    -2500+8400*z-8856*z^2+3024*z^3-324*z^4
    + x*(2425-6756*z+6902*z^2-1956*z^3+153*z^4)
    + x^2*(-774+1864*z-1684*z^2+360*z^3-22*z^4)
    + x^3*(81-180*z+118*z^2-20*z^3+z^4)

def Qres (a b c d e f : Int) : Int := (a*f-c*d)^2-(a*e-b*d)*(b*f-c*e)

theorem quadratic_resultant_identity (a b c d e f : Int) :
    Qres a b c d e f = a^2*f^2-a*b*e*f-2*a*c*d*f+a*c*e^2+b^2*d*f-b*c*d*e+c^2*d^2 := by
  simp [Qres]; grind

theorem triangle_resultant (x z : Int) :
    Qres (x-4) (-2*x*z-2*x+4*z+8) (x*z^2-2*x*z+x-4*z^2+8*z-4)
         (x-9) (-8*x+48) (16*x-64) = (x-4)*P x z := by
  simp [Qres,P]; grind

theorem triangle_gram (x y z : Int) :
    let r := 4-x
    r*(r*r-(r-2)^2)-(r-2*z)*((r-2*z)*r-(r-2)*(r-2*y))
      +(r-2*y)*((r-2*z)*(r-2)-r*(r-2*y)) =
    4*((x-4)*y^2+(-2*x*z-2*x+4*z+8)*y+(x*z^2-2*x*z+x-4*z^2+8*z-4)) := by
  dsimp; grind

#print axioms recurrence1
#print axioms recurrence2
#print axioms recurrence3
#print axioms recurrence4
#print axioms recurrence5
#print axioms recurrence6
#print axioms recurrence7
#print axioms recurrence8
#print axioms path3_interpolate_first
#print axioms path3_interpolate_second
#print axioms interpolation_denom
#print axioms quadratic_resultant_identity
#print axioms triangle_resultant
#print axioms triangle_gram
end DomePaths6
