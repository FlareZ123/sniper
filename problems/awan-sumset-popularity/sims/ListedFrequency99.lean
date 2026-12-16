import Std

/-! Small exact arithmetic core for the new listed-frequency argument.
The analytic lattice enumeration, thin-shell limit and density bounds are not formalized. -/

/-- The selected support-four sign classes give a strictly larger coefficient
than the weight-two upper bound, uniformly for s >= 5. -/
theorem supportFourGap (s : Nat) (hs : 5 ≤ s) :
    9 * s ≤ 3 * (2*s-3) + 4 * (3*s-9) := by omega

/-- At s=3, support-three and selected support-four classes already exceed
weight two by at least one unit per four-subset (clear denominator 6). -/
theorem weightThreeGap (a b : Nat) :
    9*a + 18*b ≤ 12*a + 26*b := by omega

/-- At s=4 the same comparison, clearing denominator 4. -/
theorem weightFourGap (a b : Nat) :
    6*a + 12*b ≤ 6*a + 27*b := by omega

/-- For k>=4, a=choose(k,3), b=choose(k,4) obey a<=4b. The
following arithmetic implication is the remaining part of the uniform gap. -/
theorem largeWeightGap (a b : Nat) (hab : a ≤ 4*b) :
    3*a + 6*b ≤ 18*b := by omega

/-- Exponent identity in the skew-suppressed reduced-basis count, rank two. -/
theorem rankTwoSkew (n a b : Int) :
    n*a + (n-2)*b = (n-1)*(a+b) - (b-a) := by grind

/-- The corresponding rank-three identity. -/
theorem rankThreeSkew (n a b c : Int) :
    (n+1)*a + (n-1)*b + (n-3)*c =
      (n-1)*(a+b+c) - ((b-a)+(c-a)+(c-b)) := by grind

/-- Weight of a positive split with a unit coefficient: gcd with the unit
ensures primitive directions, independent of the other positive weights. -/
theorem unitMakesPrimitive (s : Nat) : Nat.gcd 1 s = 1 := by simp

#print axioms supportFourGap
#print axioms weightThreeGap
#print axioms weightFourGap
#print axioms largeWeightGap
#print axioms rankTwoSkew
#print axioms rankThreeSkew
#print axioms unitMakesPrimitive
