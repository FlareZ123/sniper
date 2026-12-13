import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace DoubleRootUniform41
variable {R : Type} [CommRing R]

-- The five-off/one-singular triple-ratio identity.
theorem fiveOffFactor (a b c d e : R) :
  e*(a*b+c*d-a*c-b*d)=e*(a-d)*(b-c) := by grind

-- Clearing the four denominators in the six-off complementary identity.
-- f(x)=1/(1-k*x), but no division is used in this lemma.
theorem sixOffFactor (a b c d k : R) :
  (1-k*c*d)*(1-k*a*c)*(1-k*b*d)
  +(1-k*a*b)*(1-k*a*c)*(1-k*b*d)
  -(1-k*a*b)*(1-k*c*d)*(1-k*b*d)
  -(1-k*a*b)*(1-k*c*d)*(1-k*a*c)
  = -k*(a-d)*(b-c)*(a*b*c*d*k*k-1) := by grind

-- Complement equations for a six-word, using A=a1*...*a6.
theorem complementProduct (x y r s : R) (h : x*r+y*s=0) :
  x*x*r+x*y*s=0 := by
  have hz : x*(x*r+y*s)=0 := by rw [h]; grind
  grind

-- Ratio values in the R=0 unequal-squares branch.
theorem ratioSum (r s : R) : -2*r+(-(r+s))+3*r+s=0 := by grind
theorem ratioCoincidence (r s : R) (h : 2*r+s=0) : -(r+s)=r := by grind

-- Three-color normal vectors sum to zero (both coordinates).
theorem triangleFirst (u v w : R) : (v-w)+(w-u)+(u-v)=0 := by grind
theorem triangleSecond (u v w : R) :
  u*(v-w)+v*(w-u)+w*(u-v)=0 := by grind

-- When X+Y+Z=0 the pure cubic and mixed pair class products share XYZ.
theorem trianglePure (x y z : R) (h : x+y+z=0) : x^3+y^3+z^3=3*x*y*z := by grind
theorem triangleMixed (x y z : R) (h : x+y+z=0) : x*x*y+x*y*y= -x*y*z := by grind

-- Compare a pair of complementary products with a nonzero common ratio.
theorem pairedSquares (a b c d u : R) (hu : d*u=1)
    (h1 : a*c=b*d) (h2 : b*c=a*d) : a*a=b*b := by
  have hh : (a*a-b*b)*d=0 := by grind
  have hz : (a*a-b*b)*(d*u)=0 := by grind
  grind

#print axioms fiveOffFactor
#print axioms sixOffFactor
#print axioms complementProduct
#print axioms ratioSum
#print axioms ratioCoincidence
#print axioms triangleFirst
#print axioms triangleSecond
#print axioms trianglePure
#print axioms triangleMixed
#print axioms pairedSquares
end DoubleRootUniform41
