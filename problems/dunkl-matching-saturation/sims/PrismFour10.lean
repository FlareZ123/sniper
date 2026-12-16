import Std
namespace PrismFour10
set_option maxHeartbeats 2000000
/-- Differences between the two edge-count tables on four colors. -/
theorem fourColorPattern (a b c d e f : Int)
    (h1 : a+b+c=0) (h2 : a+d+e=0)
    (h3 : b+d+f=0) (h4 : c+e+f=0) :
    a=f ∧ b=e ∧ c=d ∧ a+b+c=0 := by omega

section UniversalRing
variable {R : Type} [Lean.Grind.CommRing R]
/-- Two Plucker patterns and their mixed products. -/
theorem mixedSum (A B A' B' : R) :
    A*B'+B*A'=A*A'+B*B'-(B-A)*(B'-A') := by grind
theorem mixedProduct (A B A' B' : R) :
    (A*B')*(B*A')=(A*A')*(B*B') := by grind
theorem mixedQuadratic (A B A' B' : R) :
    (A*B')*(A*B') -
    (A*A'+B*B'-(B-A)*(B'-A'))*(A*B') +
    (A*A')*(B*B')=0 := by grind

def detG (a b c d e f : R) : R :=
  a*a*f*f+b*b*e*e+c*c*d*d-2*(a*b*e*f+a*c*d*f+b*c*d*e)
def qG (a b c d e f x y z w : R) : R :=
  a*x*y+b*x*z+c*x*w+d*y*z+e*y*w+f*z*w
def halfAdj (a b c d e f t1 t2 t3 t4 : R) : R :=
  d*e*f*t1*t1+b*c*f*t2*t2+a*c*e*t3*t3+a*b*d*t4*t4 +
  f*(a*f-b*e-c*d)*t1*t2 -
  e*(a*f-b*e+c*d)*t1*t3 -
  d*(a*f+b*e-c*d)*t1*t4 -
  c*(a*f+b*e-c*d)*t2*t3 -
  b*(a*f-b*e+c*d)*t2*t4 +
  a*(a*f-b*e-c*d)*t3*t4

/-- This identity is valid without dividing by 2, including characteristic two. -/
theorem gramPullback (a b c d e f x y z w : R) :
    halfAdj a b c d e f
      (a*y+b*z+c*w) (a*x+d*z+e*w)
      (b*x+d*y+f*w) (c*x+e*y+f*z)
    = detG a b c d e f * qG a b c d e f x y z w := by
  simp [halfAdj,detG,qG]
  grind

/-- Polarization of the half-adjugate quadratic; the coefficient
    on a diagonal entry is twice the displayed diagonal monomial. -/
theorem polarHalfAdj (a b c d e f x y z w X Y Z W : R) :
    halfAdj a b c d e f (x+X) (y+Y) (z+Z) (w+W) -
      halfAdj a b c d e f x y z w - halfAdj a b c d e f X Y Z W =
    2*d*e*f*x*X+2*b*c*f*y*Y+2*a*c*e*z*Z+2*a*b*d*w*W+
    f*(a*f-b*e-c*d)*(x*Y+y*X)-
    e*(a*f-b*e+c*d)*(x*Z+z*X)-
    d*(a*f+b*e-c*d)*(x*W+w*X)-
    c*(a*f+b*e-c*d)*(y*Z+z*Y)-
    b*(a*f-b*e+c*d)*(y*W+w*Y)+
    a*(a*f-b*e-c*d)*(z*W+w*Z) := by
  simp [halfAdj]
  grind
end UniversalRing
#print axioms fourColorPattern
#print axioms mixedSum
#print axioms mixedProduct
#print axioms mixedQuadratic
#print axioms gramPullback
#print axioms polarHalfAdj
end PrismFour10
