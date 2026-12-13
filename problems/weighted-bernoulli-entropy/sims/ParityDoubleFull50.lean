import Lean

namespace ParityDoubleFull50

-- Mixed z,v derivative of J has nonpositive sign when x<=b.
-- Here B=b^2, X=x^2. The right side is manifestly nonnegative
-- for 0<=X<=B<=1. Algebra only, no analytic formalization.
theorem mixed_sign_identity (B X : Int) :
    1-X*(2-B) = (1-B)^2+(B-X)*(2-B) := by grind only

-- Denominator comparison used for both J_v and J_vv.
theorem denominator_product (B V : Int) :
    (1-B*V)^2 - (1-B)*(1-V) =
      B*(1-V)^2 + V*(1-B)^2 + B*V*(1-B)*(1-V) := by grind only

-- The coefficient of the scalar psi in the u-to-p Hessian transform.
theorem curvature_transform (h s y : Int) :
    -(h*h*s*s-h*y-2*h*s*s) = h*y-h*(h-2)*s*s := by grind only

-- The chain-rule contribution of v(s) and its damping term.
theorem noise_chain (h s y vp vpp : Int) :
    y*y*vpp-2*s*y*vp-2*(h-1)*s*y*vp = y*y*vpp-2*h*s*y*vp := by grind only

#print axioms mixed_sign_identity
#print axioms denominator_product
#print axioms curvature_transform
#print axioms noise_chain
end ParityDoubleFull50
