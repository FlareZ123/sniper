import Std

/-!
Agent 6 independent algebra companion to Agent 96's frozen
`cubic-extension-agent96.md`, blob ef52080106e8e0540aa42542ed5dc8f51ce8489c.

Checks the polynomial identities in equations (3), (11), (15), (16), and (22)
for arbitrary elements of an arbitrary commutative ring. These are unbounded
symbolic statements, not numerical evaluations. The source's analytic
moment/Toeplitz bridge, positive-semidefinite elimination, convex-hull argument,
and root-enumeration algorithm are outside this companion's formal scope.

Lean 4.36.0-rc2 with Std only, no native_decide or added axioms.
-/

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace CubicIdentitiesReview6

variable {R : Type} [Lean.Grind.CommRing R]

def h (l : R) : R := l * (1 - l)
def P (u v l : R) : R := h l - u^2 * (1-l) - v^2*l
def Q (w z l : R) : R := h l - w^2 * (1-l) - z^2*l
def C (u v w z l : R) : R := u*w*(1-l) + v*z*l
def L (w l : R) : R := 2*w^2*(1-l) - h l
def U (z l : R) : R := h l - 2*z^2*l

def delta (u v w z : R) : R := u*z-v*w

def AL (u v w z : R) : R := (u+w)^2-(v+z)^2-4*w^2
def BL (u v w z : R) : R :=
  (delta u v w z)^2-(u+w)^2+4*w^2*(1+w^2-u*w+v*z)
def CL (u w : R) : R := 4*w^3*(u-w)

def AU (u v w z : R) : R := (v-z)^2-(u-w)^2-4*z^2
def BU (u v w z : R) : R :=
  2*(u-w)^2-(v-z)^2-(delta u v w z)^2+4*z^2*(1-z^2-v*z+u*w)
def CU (u v w z : R) : R := (delta u v w z)^2-(u-w)^2-4*u*w*z^2

def JL (u v w z l : R) : R := AL u v w z*l^2+BL u v w z*l+CL u w
def JU (u v w z l : R) : R := AU u v w z*l^2+BU u v w z*l+CU u v w z

/-- Equation (11): the proposed interval length is twice Q. -/
theorem interval_length (w z l : R) : U z l - L w l = 2*Q w z l := by
  unfold U L Q h
  grind

/-- The four explicit quadratics in equation (15). -/
theorem expanded_quadratics (u v w z l : R) :
    P u v l = -l^2+(1+u^2-v^2)*l-u^2 ∧
    Q w z l = -l^2+(1+w^2-z^2)*l-w^2 ∧
    C u v w z l-L w l = -l^2+(1+2*w^2+v*z-u*w)*l+u*w-2*w^2 ∧
    U z l-C u v w z l = -l^2+(1-2*z^2-v*z+u*w)*l-u*w := by
  unfold P Q C L U h
  grind

/-- Equations (14)-(16), first numerator, with the exact source coefficients. -/
theorem lower_factor_identity (u v w z l : R) :
    P u v l * Q w z l - (L w l-C u v w z l)^2 = (1-l)*JL u v w z l := by
  unfold P Q L C h JL AL BL CL delta
  grind

/-- Equations (14)-(16), second numerator, with the exact source coefficients. -/
theorem upper_factor_identity (u v w z l : R) :
    P u v l * Q w z l - (C u v w z l-U z l)^2 = l*JU u v w z l := by
  unfold P Q C U h JU AU BU CU delta
  grind

/-- Equation (22), the cubic endpoint factorization. -/
theorem cubic_endpoint_identity (u w : R) :
    (u*w-(2*w^2-1))^2-(1-u^2)*(1-w^2) = (u-w)*(u-(4*w^3-3*w)) := by
  grind

#print axioms interval_length
#print axioms expanded_quadratics
#print axioms lower_factor_identity
#print axioms upper_factor_identity
#print axioms cubic_endpoint_identity

end CubicIdentitiesReview6
