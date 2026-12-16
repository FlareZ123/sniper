import Std
open Lean.Grind

set_option maxHeartbeats 3000000

namespace LatticePencil40

variable {R : Type} [CommRing R]

def q (a b c d e f x y z : R) : R :=
  a*x*x + b*y*y + c*z*z + 2*d*x*y + 2*e*x*z + 2*f*y*z

def bil (a b c d e f x y z u v w : R) : R :=
  a*x*u + b*y*v + c*z*w + d*(x*v+y*u) + e*(x*w+z*u) + f*(y*w+z*v)

-- Determinant of the compression in an orthonormal plane frame.
theorem compressionCofactor (a b c d e f x y z u v w : R) :
    q a b c d e f x y z * q a b c d e f u v w -
      (bil a b c d e f x y z u v w)^2 =
    q (b*c-f*f) (a*c-e*e) (a*b-d*d)
      (e*f-d*c) (d*f-e*b) (d*e-a*f)
      (y*w-z*v) (z*u-x*w) (x*v-y*u) := by
  simp [q,bil]
  grind

-- In the repeated eigenvalue case, the rank-one perturbation has this
-- compressed characteristic polynomial.
theorem rankOneCompression (l k a b z : R) :
    (l+k*a*a-z)*(l+k*b*b-z)-(k*a*b)^2 =
      (l-z)*(l-z+k*(a*a+b*b)) := by grind

-- One coordinate of the pencil virtual center gives a pole whose
-- coefficient is exactly the square of the residual coordinate.
theorem poleSquare (d s r : R) :
    (d*s+r)^2 = d*(d*s*s+2*s*r)+r*r := by grind

-- Affine ellipse completion in a binary integral metric.
theorem ellipseCompletion (a b c d e x y : R)
    (h : a*x*x+b*x*y+c*y*y+d*x+e*y=0) :
    let delta := 4*a*c-b*b
    let u := delta*x+2*c*d-b*e
    let v := delta*y+2*a*e-b*d
    2*a*u*u+2*b*u*v+2*c*v*v =
      2*a*(2*c*d-b*e)^2+2*b*(2*c*d-b*e)*(2*a*e-b*d)+
        2*c*(2*a*e-b*d)^2 := by
  dsimp
  grind

theorem binaryNorm (a b c u v : R) :
    (2*a*u+b*v)^2+(4*a*c-b*b)*v*v =
      2*a*(2*a*u*u+2*b*u*v+2*c*v*v) := by grind

-- For z=2D M u, z^t adj(M) z =4D^2 det(M) u^t M u.
theorem adjugateShell (a b c d e f x y z den : R) :
    q (b*c-f*f) (a*c-e*e) (a*b-d*d)
      (e*f-d*c) (d*f-e*b) (d*e-a*f)
      (2*den*(a*x+d*y+e*z)) (2*den*(d*x+b*y+f*z))
      (2*den*(e*x+f*y+c*z)) =
    4*den*den*(a*b*c+2*d*e*f-a*f*f-b*e*e-c*d*d)*q a b c d e f x y z := by
  simp [q]
  grind

end LatticePencil40

#print axioms LatticePencil40.compressionCofactor
#print axioms LatticePencil40.rankOneCompression
#print axioms LatticePencil40.poleSquare
#print axioms LatticePencil40.ellipseCompletion
#print axioms LatticePencil40.binaryNorm
#print axioms LatticePencil40.adjugateShell
