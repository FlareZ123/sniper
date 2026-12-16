import Std

namespace HopfQuinticRigidity5
open Std Lean.Grind

/- Finite algebra for the short complete quintic proof. Differential jets,
   spherical geometry, and the C2 divisibility lemma remain in its prose. -/

section Ring
variable {R : Type u} [CommRing R]

theorem secondJetBridge (a b c : R) :
    3*(36*a^3-145*a*c-90*b^2)+29*a*(15*c-4*a^2)
      = -2*(4*a^3+135*b^2) := by
  grind

theorem factorExpansion (alpha z : R) :
    (1+alpha*z)^3*(2-3*alpha*z)^2
      = 4-15*alpha^2*z^2-5*alpha^3*z^3
          +15*alpha^4*z^4+9*alpha^5*z^5 := by
  grind

theorem quintupleNull (z c a b s : R) :
    (-4*z^3*c^2-2*a*z^4*c)^2
      -(3*z*c^4)*(z^5+4*b*z^4*c)-4*s*z^8*c^2
      = z^5*c^2*(13*z*c^2+16*a*z^2*c+4*(a^2-s)*z^3-12*b*c^3) := by
  grind

theorem quintupleJet (ell qb : R)
    (h1 : 12*qb = -13) (h2 : 2*ell = 1+2*qb) : 12*ell = -7 := by
  grind

theorem purePowerCoefficient (m : R) :
    (m*(m+2))^2-(m*(m+1))*(m*(m-1)) = m^2*(4*m+5) := by
  grind

theorem purePowerJet (m ell qb : R)
    (h1 : 4*(m+1)*qb = -(4*m+5)) (h2 : 2*ell = 1+2*qb) :
    4*(m+1)*ell = -(2*m+3) := by
  have h3 := congrArg (fun x : R => 2*(m+1)*x) h2
  grind

end Ring

section Field
variable {R : Type u} [Field R] [IsCharP R 0]

theorem cubicConstraint (a b c : R)
    (h1 : 15*c = 4*a^2) (h2 : 36*a^3-145*a*c-90*b^2 = 0) :
    4*a^3+135*b^2 = 0 := by
  have h := secondJetBridge a b c
  grind

theorem zeroBranch (a b c d : R) (ha : a=0)
    (hc : 15*c = 4*a^2) (hd : 25*d = 12*a*b)
    (hb : 4*a^3+135*b^2 = 0) : b=0 ∧ c=0 ∧ d=0 := by
  have hb2 : b*b=0 := by grind
  have hb0 := Field.of_mul_eq_zero hb2
  grind

theorem parameterRelations (a b : R) (ha : a ≠ 0)
    (hb : 4*a^3+135*b^2 = 0) :
    15*(3*b/a)^2 = -4*a ∧ 5*(3*b/a)^3 = -4*b := by
  grind

theorem fullFactorization (a b c d z : R) (ha : a ≠ 0)
    (hc : 15*c = 4*a^2) (hd : 25*d = 12*a*b)
    (hb : 4*a^3+135*b^2 = 0) :
    4*(1+a*z^2+b*z^3+c*z^4+d*z^5)
      = (1+(3*b/a)*z)^3*(2-3*(3*b/a)*z)^2 := by
  have hp := parameterRelations a b ha hb
  have hf := factorExpansion (3*b/a) z
  grind

end Field

section Ordered
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

theorem quintupleContradiction (ell : R)
    (hpos : 0 ≤ ell) (hjet : 12*ell = -7) : False := by
  grind

end Ordered
end HopfQuinticRigidity5

#print axioms HopfQuinticRigidity5.secondJetBridge
#print axioms HopfQuinticRigidity5.factorExpansion
#print axioms HopfQuinticRigidity5.quintupleNull
#print axioms HopfQuinticRigidity5.quintupleJet
#print axioms HopfQuinticRigidity5.purePowerCoefficient
#print axioms HopfQuinticRigidity5.purePowerJet
#print axioms HopfQuinticRigidity5.cubicConstraint
#print axioms HopfQuinticRigidity5.zeroBranch
#print axioms HopfQuinticRigidity5.parameterRelations
#print axioms HopfQuinticRigidity5.fullFactorization
#print axioms HopfQuinticRigidity5.quintupleContradiction
