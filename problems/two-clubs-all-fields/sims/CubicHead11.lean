import Lean
open Lean.Grind

/-! Division-free algebra in the cubic-subfield obstruction. The manuscript
proves the geometric reduction, the finite-field point-count argument, and
small-field exhaustive coverage separately. No finite-field structure is
axiomatized here. -/
namespace CubicHead11
variable {F : Type} [Field F]

def normCubic (t e1 e2 e3 : F) := t^3+e1*t^2+e2*t+e3

-- Completing the square after y=s+alpha*t^3 in the skew-adjoint case.
theorem shiftIdentity (s t alpha k1 D e1 h kw R P : F)
    (hk : k1 = -(2*alpha*D)) :
    D*(s+alpha*t^3)^2 + P*(h+alpha*t*kw+k1*s+alpha^2*D*t^2*(e1-t))-R =
    D*(s+alpha*t^3)^2 + k1*P*(s+alpha*t^3) +
      P*(h+alpha*t*kw+alpha^2*D*t^2*(e1+t))-R := by
  grind

-- Discriminant, with denominators cleared. The quartic itself has
-- P*( (alpha^2*e2-alpha*kw/D)*t+alpha^2*e3-h/D )+R/D.
theorem discriminantIdentity (t alpha k1 D e1 e2 e3 h kw R : F)
    (hk : k1 = -(2*alpha*D)) :
    let P := normCubic t e1 e2 e3
    (k1*P)^2-4*D*(P*(h+alpha*t*kw+alpha^2*D*t^2*(e1+t))-R) =
      4*D*(P*((alpha^2*D*e2-alpha*kw)*t+alpha^2*D*e3-h)+R) := by
  simp [normCubic]
  grind

-- Division of a quadratic square by a monic cubic: displayed remainder
-- is degree <= 2, so the two quotient coefficients are forced.
theorem squareQuotient (t a b c e1 e2 e3 : F) :
    (a-b*t+c*t^2)^2 =
    normCubic t e1 e2 e3*(c^2*t-2*b*c-e1*c^2) +
    ((b^2+2*a*c+2*b*c*e1+c^2*e1^2-c^2*e2)*t^2 +
      (-2*a*b+2*b*c*e2+c^2*e1*e2-c^2*e3)*t +
      a^2+2*b*c*e3+c^2*e1*e3) := by
  simp [normCubic]
  grind

-- The coefficient comparison is turned into a homogeneous cubic identity
-- by eliminating theta1 using M = D*theta1+e1*L and L=D*theta2.
theorem homogeneousIdentity (k1 alpha D e1 e3 h kappa b c L M : F)
    (hk : k1 = -(2*alpha*D)) (hL : L=D*c) (hM : M=D*b+e1*L)
    (hc : D*(alpha^2*D*e3-h) = kappa*D^2*(-2*b*c-e1*c^2)) :
    k1^2*e3-4*h*D=4*kappa*(e1*L^2-2*M*L) := by
  grind

-- At the extended conjugate point (X,Y,Z)=(s,1,1), D=0, M=L,
-- e1=s+2, e3=s. Cancellation of s ≠ 0 forces a square relation.
theorem conjugateSpecialization (k1 kappa L s : F) (hs : s ≠ 0)
    (h : k1^2*s=4*kappa*((s+2)*L^2-2*L*L)) :
    k1^2=4*kappa*L^2 := by
  grind

-- Nonsquare kappa is incompatible with a nonzero square on this identity.
theorem nonsquareContradiction (k1 kappa L : F) (hk : k1 ≠ 0)
    (hns : forall r : F, r^2 ≠ kappa)
    (h : k1^2=4*kappa*L^2) : False := by
  have h2L : 2*L ≠ 0 := by
    intro hz
    have hh : k1^2=0 := by grind
    grind
  have hi : (2*L)*(2*L)⁻¹=1 := by
    exact Field.mul_inv_cancel h2L
  apply hns (k1*(2*L)⁻¹)
  grind

-- Non-skew odd case: after finding a trace-zero slope a=B*Sw,
-- this is the nonzero coefficient obtained by shifting z by t*1.
theorem linearCoefficient (k1 B A v u : F) (hv : B*v=1/2+A)
    (hu : u=-(B*k1*v)) (ht : (2:F) ≠ 0) :
    k1+2*u = -(2*k1*A) := by
  have hi : (2:F)*(2:F)⁻¹=1 := Field.mul_inv_cancel ht
  grind

#print axioms shiftIdentity
#print axioms discriminantIdentity
#print axioms squareQuotient
#print axioms homogeneousIdentity
#print axioms conjugateSpecialization
#print axioms nonsquareContradiction
#print axioms linearCoefficient
end CubicHead11
