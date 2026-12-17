import Std

namespace PolynomialGapCutoff145

/-- The weighted block eliminant is a polynomial combination of the two differences. -/
theorem weightedElimination (b q M G H g h : Int) :
    (b*G-g)*((q-M)*H+h) - ((b+M)*H-h)*(q*G+g) =
      -(b+q)*(M*G*H+g*H-h*G) := by
  grind

/-- Clearing the common geometric denominator gives the limiting trinomial. -/
theorem geometricTrinomial (L M X Y : Int) :
    M*(1-X)*(1-Y) - L*X*(1-Y) + M*Y*(1-X) =
      M-(L+M)*X+L*X*Y := by
  grind

/-- Second derivative at a common unity root, after multiplication by its square. -/
theorem unitySecondDerivative (L M : Int) :
    -(L+M)*L*(L-1)+L*(L+M)*(L+M-1)=L*M*(L+M) := by
  grind

/-- First-order cancellation at a double unity root, with denominators cleared. -/
theorem unityFirstOrder (L M alpha y D z : Int) :
    M*(alpha*L*(L-1)*D+2*alpha*L*z+2*y*L*D) -
      L*(-alpha*M*(M+1)*D+2*alpha*M*z+2*y*M*D) =
      alpha*L*M*(L+M)*D := by
  grind

/-- The weighted second difference decomposition used for the interior estimate. -/
theorem weightedSecondDifference (j x y : Int) :
    (j+1)*x*y-2*j*x+(j-1) =
      -(j+1)*x*(x-y)-2*(1-x)+(j+1)*(1-x)*(1-x) := by
  grind

/-- The exterior equation is rearranged without division by a block polynomial. -/
theorem exteriorTrinomial (L M X Y : Int) :
    M*X-(L+M)+L*Y=L*(Y-1)-M*(1-X) := by
  grind

/-- Linear terms in the weighted exponential mean cancel exactly. -/
theorem phaseLinearCancel (L M s : Int) :
    M*(-L*s)+L*(M*s)=0 := by
  grind

/-- The exact lattice congruence behind the two small phase errors. -/
theorem latticeError (L M t k l : Int) :
    M*(L*t-k)-L*(M*t-l)=L*l-M*k := by
  grind

end PolynomialGapCutoff145

#print axioms PolynomialGapCutoff145.weightedElimination
#print axioms PolynomialGapCutoff145.geometricTrinomial
#print axioms PolynomialGapCutoff145.unitySecondDerivative
#print axioms PolynomialGapCutoff145.unityFirstOrder
#print axioms PolynomialGapCutoff145.weightedSecondDifference
#print axioms PolynomialGapCutoff145.exteriorTrinomial
#print axioms PolynomialGapCutoff145.phaseLinearCancel
#print axioms PolynomialGapCutoff145.latticeError
