import Lean
open Lean.Grind

/-! Four-variable quadratic-pencil identity for a completely anisotropic
    four-tensor after splitting the quadratic extension. -/
namespace AnisotropicBasechange25
variable {F : Type} [CommRing F]
set_option maxHeartbeats 10000000 in
theorem quadraticPencil (a ab b bb c cb d db u x y z w : F)
    (h1 : d*cb=b*u) (h2 : db*c=-(bb*u))
    (h3 : c*cb+d*db=a*ab-(a+u)*(ab-u)) :
  (x+a*z+b*w)*(y+bb*z+ab*w)-(c*z+d*w)*(db*z+cb*w) -
    (x+(a+u)*z+b*w)*(y+bb*z+(ab-u)*w) = u*(x*w-y*z) := by
  grind
#print axioms quadraticPencil
end AnisotropicBasechange25
