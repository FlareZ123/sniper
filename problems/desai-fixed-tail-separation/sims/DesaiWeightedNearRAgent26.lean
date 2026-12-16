import Std

namespace DesaiWeightedNearRAgent26

-- Clearing p^2 in the first coefficient of 1-(p-1)R_1-pR_2.
theorem firstCoefficient (p a K : Rat) :
    -(p-1)*(p-a-K) - (3*p+1-2*a-2*K) =
      (p+1)*(a+K-p-1) := by grind

-- At the critical saddle, the two ell_2 terms in the cubic homogeneous
-- beta logarithm cancel identically.  These are the cleared numerators.
theorem criticalEllTwoCancellation (p u : Rat) :
    8*p^2*u*(-4*(p+1)+2*(p+1)^2) -
      16*p^2*(p+1)*(p-1)*u = 0 := by grind

theorem criticalBetaNumerator (p : Rat) :
    4*p*(p+1)^3*(p-1) + (p+1)^3*(p-1)^3 =
      (p^2-1)*(p+1)^4 := by grind

theorem criticalLogSecondNumerator (p : Rat) :
    3*(p^2-1) - 4*(p^2-1) = -(p^2-1) := by grind

-- This handles the signed long-singleton mixture: the quotient recursion
-- does not need its coefficients to be a convex combination.
theorem quotientThird (g1 g2 g3 f1 f2 f3 c h3 : Rat)
    (hc : c = g1-f1) (h2 : c^2 = g2-f2-c*f1)
    (hh3 : h3 = g3-f3-c*f2-c^2*f1) :
    h3-c^3 = g3-f3-c*g2 := by grind

-- The two relevant grids after multiplying the derivative weights by A.
theorem scaledSecond (A H g1 g2 f1 f2 G1 G2 F1 F2 : Rat)
    (hg1 : A^2*H*g1=G1) (hg2 : A^4*H*g2=G2)
    (hf1 : A*f1=F1) (hf2 : A^3*f2=F2) :
    A^4*H^2*(g2+g1*f1-g1^2-f2) =
      H*G2+A*H*G1*F1-G1^2-A*H^2*F2 := by
  rw [← hg1, ← hg2, ← hf1, ← hf2]
  grind

#print axioms firstCoefficient
#print axioms criticalEllTwoCancellation
#print axioms criticalBetaNumerator
#print axioms criticalLogSecondNumerator
#print axioms quotientThird
#print axioms scaledSecond
end DesaiWeightedNearRAgent26
