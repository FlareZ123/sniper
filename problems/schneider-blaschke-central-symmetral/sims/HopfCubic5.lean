import Std

namespace HopfCubic5

open Std Lean.Grind

/- Finite algebra only. The accompanying proof supplies the harmonic-space
   identification, projective root multiplicities, C2 jets, and Schur criterion. -/

theorem dividedNull {R : Type u} [CommRing R] (z c a b s : R) :
    (-3*z^2*c-2*a*z^3)^2-(2*c^3)*(4*b*z^3)-4*s*z^6
      = z^3*(9*z*c^2+12*a*z^2*c+4*(a^2-s)*z^3-8*b*c^3) := by
  grind

theorem gaugeJet {R : Type u} [CommRing R] (ell qb : R)
    (h1 : 8*qb = -9) (h2 : 2*ell = 1+2*qb) : 8*ell = -5 := by
  grind

theorem schurMinus {R : Type u} [CommRing R] (a b t : R) :
    (a+b*t)^2+2*(1-2*t)*b*(a+b*t)-4*b^2*t*(1-t)
      = (a-b*t)*(a+2*b-b*t) := by
  grind

theorem schurPlus {R : Type u} [CommRing R] (a b t : R) :
    a+b*t+2*(1-2*t)*b = a+2*b-3*b*t := by
  grind

theorem densityExpansion {R : Type u} [CommRing R] (a b t : R) :
    (a+b*t)^2*(9*t^2*(1-t)-2*(1-t)^3)
      -12*b*(a+b*t)*t^3*(1-t)-4*b^2*t^4*(1-t)
      = -2*a^2+(6*a^2-4*a*b)*t+(3*a^2+12*a*b-2*b^2)*t^2
        +(-7*a^2-6*a*b+6*b^2)*t^3+(-2*a*b-13*b^2)*t^4+9*b^2*t^5 := by
  grind

/- Each coefficient is multiplied by 60/(degree+1), the exact moments of
   normalized t measure on [0,1]. This statement verifies their algebraic sum. -/
theorem momentSum {R : Type u} [CommRing R] (a b : R) :
    60*(-2*a^2)+30*(6*a^2-4*a*b)+20*(3*a^2+12*a*b-2*b^2)
      +15*(-7*a^2-6*a*b+6*b^2)+12*(-2*a*b-13*b^2)+10*(9*b^2)
      = 15*a^2+6*a*b-16*b^2 := by
  grind

theorem coercivityDifference {R : Type u} [CommRing R] (a b : R) :
    (15*a^2+6*a*b-16*b^2)-8*b^2 = 3*(5*a^2+2*a*b-8*b^2) := by
  grind

/- Exact denominator-cleared form of difference = -2/125 at b=19/20. -/
theorem rationalFailure :
    (125*(5*20^2+2*19*20-8*19^2) : Int) = -2*20^3 := by
  decide

theorem positiveGaugeRatio : (0 : Nat) < 19 ∧ (19 : Nat) < 20 := by
  decide

section Ordered
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

theorem negativeJetContradiction (ell : R) (hpos : 0 ≤ ell)
    (hjet : 8*ell = -5) : False := by
  grind

end Ordered
end HopfCubic5

#print axioms HopfCubic5.dividedNull
#print axioms HopfCubic5.gaugeJet
#print axioms HopfCubic5.schurMinus
#print axioms HopfCubic5.schurPlus
#print axioms HopfCubic5.densityExpansion
#print axioms HopfCubic5.momentSum
#print axioms HopfCubic5.coercivityDifference
#print axioms HopfCubic5.rationalFailure
#print axioms HopfCubic5.positiveGaugeRatio
#print axioms HopfCubic5.negativeJetContradiction
