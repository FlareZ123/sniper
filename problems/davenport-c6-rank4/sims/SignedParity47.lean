import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace SignedParity47
variable {K : Type} [Field K]

-- The coefficient of st in the two-variable Boolean interpolation is the
-- alternating corner sum divided by four. This statement avoids division.
theorem mixedCoefficient (a b c d : K)
  : (a+b+c+d) - (a+b-c-d) - (a-b+c-d) + (a-b-c+d) = 4*d := by grind

-- The first and second replacement coefficients satisfy these identities
-- before the socle pairing. They are polynomial identities in the factors.
theorem replacement (e a b x y : K)
  : (e*x*b)*y = (e*x*y)*b ∧ (e*a*y)*x = (e*x*y)*a ∧
    (e*a*b)*x*y = (e*x*y)*a*b := by grind

-- A nonzero diagonal contraction detects a coefficient in an orthogonal
-- relation. The vector-space proof selects a nonzero coordinate functional.
theorem diagonalCoefficient (c h : K) (hh : h ≠ 0)
  (h0 : c*h = 0) : c = 0 := by grind

-- Four position pair exchanges reduce three mixed evaluations to one.
theorem fourPosition (xy xz yz : K) (h1 : xz-yz=0)
  (h2 : xy-yz=0) (h3 : xy-xz=0) : xy=xz ∧ xz=yz := by grind

-- In the four-distinct affine-plane case, a nonzero off-axis pair of
-- coefficients makes both diagonal contractions multiples of the same K.
theorem planeForm (a b qxx qxy qyy : K)
  (h1 : a*qxx + b*qxy=qxy) (h2 : a*qxy+b*qyy=qxy)
  : a*qxx=(1-b)*qxy ∧ b*qyy=(1-a)*qxy := by grind
theorem axisSingular (b qxy qyy : K) (hb : b ≠ 0) (hb1 : b ≠ 1)
  (h1 : b*qxy=qxy) (h2 : b*qyy=qxy) : qxy=0 ∧ qyy=0 := by
  have h : (b-1)*qxy=0 := by grind
  have hn : b-1 ≠ 0 := by grind
  grind

-- Changing a singleton sign at two distinct points kills the product of
-- the derivative tensor with the line direction.
theorem twoSigned (a b x y : K) (hxy : x ≠ y)
  (h1 : b-x*a=0) (h2 : b-y*a=0) : a=0 := by
  have h : (x-y)*a=0 := by grind
  have hn : x-y ≠ 0 := by grind
  grind

-- The four rank-one component restrictions force a diagonal cubic's
-- value on every good triple to vanish.
theorem fourComponents (a b c d x y z w : K)
  (h1 : x=0) (h2 : y=0) (h3 : z=0) (h4 : w=0)
  : a*x+b*y+c*z+d*w=0 := by grind

#print axioms mixedCoefficient
#print axioms replacement
#print axioms diagonalCoefficient
#print axioms fourPosition
#print axioms planeForm
#print axioms axisSingular
#print axioms twoSigned
#print axioms fourComponents
end SignedParity47
