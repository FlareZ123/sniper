import Lean
open Lean.Grind

/-! Algebraic identities for the square-tangent cubic obstruction.
The manuscript supplies trace descent, the determinant expansion, the
interpolation/circuit argument and point counting. -/
namespace ClubHigherHeadCubic2
variable {F : Type} [Field F]

-- The cubic coefficient after the rank-one tangent vanishes.  The two
-- second-order b terms cancel, including in characteristic two.
theorem cubicCancellation (b2x xb2 xC1x : F) (h : b2x=xb2) :
  b2x-xb2+xC1x=xC1x := by grind only

-- Polynomial kernel in the split trace coordinates.  This coefficient
-- identity also works in characteristic two.
theorem cauchyPolar (ai aj ui uj c : F) (h : ai≠aj) :
  (aj-ai)*(-c*(ui-uj)^2/(aj-ai)) =
  c*(2*ui*uj-ui^2-uj^2) := by grind

theorem cauchyDiagonal4 (x y z w a b c d : F) :
  (x+y+z+w)*(a^2*x+b^2*y+c^2*z+d^2*w)-(a*x+b*y+c*z+d*w)^2 =
  (a-b)^2*x*y+(a-c)^2*x*z+(a-d)^2*x*w+
  (b-c)^2*y*z+(b-d)^2*y*w+(c-d)^2*z*w := by grind only

-- Leading two coefficients of (U(t)-U(y))^2/(t-y) for a cubic U.
-- The lower-degree polynomial is explicit, rather than inferred from
-- sampled evaluations.
theorem cubicCauchyExpansion (t y a b c : F) :
  (t-y)*(a*(t^2+t*y+y^2)+b*(t+y)+c)^2 =
  a^2*t^5+(a^2*y+2*a*b)*t^4+
  (a^2*y^2+2*a*b*y+2*a*c+b^2)*t^3+
  (-(a^2*y^3)+2*a*c*0+b^2*y+2*b*c)*t^2+
  (-(a^2*y^4)-2*a*b*y^3-b^2*y^2+c^2)*t+
  (-a^2*y^5-2*a*b*y^4-(2*a*c+b^2)*y^3-2*b*c*y^2-c^2*y) := by grind only

-- Coefficient identity from polarization at a circuit supported in a
-- quadratic agreement block.  All denominators are nonzero.
theorem crossCoefficient (t ai ak u k ci ck : F)
    (hi : t≠ai) (hk : t≠ak) :
  (t-ai)*(t-ak)*
    (u*k*(1/(t-ai)-1/(t-ak))-ck*(t-ak)/(t-ai)-ci*(t-ai)/(t-ak)) =
  u*k*(ai-ak)-ck*(t-ak)^2-ci*(t-ai)^2 := by grind

-- If the outside interpolation is quadratic, evaluation at the two
-- distinct inside nodes forces the common row parameter.
theorem insideEvaluation (ai ak pi pk k ci ck : F)
    (h : ai≠ak) (hpi : pi≠0) (hpk : pk≠0)
    (h1 : pi*k*(ai-ak)=ck*(ai-ak)^2)
    (h2 : pk*k*(ai-ak)=ci*(ak-ai)^2) :
  ci*pi=ck*pk ∧ k=ci*(ai-ak)/pk := by grind

theorem zeroInsideCoefficients (ai ak ci ck : F) (h : ai≠ak)
    (h1 : ck*(ai-ak)^2=0) (h2 : ci*(ak-ai)^2=0) :
  ci=0 ∧ ck=0 := by grind

-- Two-dimensional row span in the two-quadratic case.
theorem commonRow (a t pa pt c : F) (ha : pa≠0) (ht : pt≠0) :
  c*(t-a)/(pa*pt)=(1/pa)*(c*t/pt)-(a/pa)*(c/pt) := by grind

-- Combinatorial count for a maximal four-point quadratic block.
theorem fourBlockBound (n outside : Nat) (h : n=outside+4)
    (hcover : outside≤7) : n≤11 := by omega

theorem twoBlockDimension (n b : Nat) (hn : 12≤n) (h : n=2*b) :
  3≤b-3 := by omega

#print axioms cubicCancellation
#print axioms cauchyPolar
#print axioms cauchyDiagonal4
#print axioms cubicCauchyExpansion
#print axioms crossCoefficient
#print axioms insideEvaluation
#print axioms zeroInsideCoefficients
#print axioms commonRow
#print axioms fourBlockBound
#print axioms twoBlockDimension
end ClubHigherHeadCubic2
