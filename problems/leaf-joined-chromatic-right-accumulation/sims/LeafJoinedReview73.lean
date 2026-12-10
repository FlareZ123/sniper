import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace LeafJoinedReview73

-- Twice the numerator of the Schwarzian of x -> lambda/(1+x)^d,
-- after dividing by its nonzero first derivative and clearing (1+x)^2.
theorem schwarzianNumerator (d : Rat) :
    2*(d+1)*(d+2)-3*(d+1)*(d+1) = 1-d*d := by grind

theorem schwarzianNegative (d : Rat) (hd : 1 < d) :
    2*(d+1)*(d+2)-3*(d+1)*(d+1) < 0 := by
  rw [schwarzianNumerator]
  have h : 0 < (d-1)*(d+1) := by
    apply Rat.mul_pos <;> grind
  grind

-- Let u=f''/f', v=f'''/f', and similarly s,t for g, with a=g'.
-- Then g-composition has logarithmic derivative u*a+s, and its
-- normalized third derivative is v*a^2+3*u*a*s+t.
-- This is the cross-term cancellation in S(f o g).
theorem schwarzianComposition (u v s t a : Rat) :
    2*(v*a*a+3*u*a*s+t)-3*(u*a+s)*(u*a+s) =
    (2*v-3*u*u)*a*a+(2*t-3*s*s) := by grind

theorem negativeComposition (S T a : Rat) (hS : S < 0) (hT : T < 0) :
    S*a*a+T < 0 := by
  have hsq : 0 <= a*a := by
    rcases (Rat.le_total : 0 <= a ∨ a <= 0) with ha|ha
    · exact Rat.mul_nonneg ha ha
    · have hna : 0 <= -a := by grind
      have hh := Rat.mul_nonneg hna hna
      grind
  have hprod : S*(a*a) <= 0 := by
    have hh := Rat.mul_nonneg (show 0 <= -S by grind) hsq
    grind
  grind

-- For positive G', Q=(G')^(-1/2), the normalized second derivative
-- Q''/Q is 3/4*(G''/G')^2 - 1/2*G'''/G' = -S(G)/2.
theorem reciprocalDerivativeCurvature (u v : Rat) (h : 2*v-3*u*u < 0) :
    0 < 3*u*u-2*v := by grind

-- Monotonicity of the modulus of the fixed-point multiplier dp/(1+p),
-- in denominator-cleared form. The critical condition p <= 1/(d-1).
theorem subcriticalMultiplier (d p : Rat) (hd : 1 < d) (hp : 0 <= p)
    (h : (d-1)*p <= 1) :
    0 <= d*p ∧ d*p <= 1+p := by
  constructor
  · apply Rat.mul_nonneg <;> grind
  · grind

-- The strict convexity contradiction is represented as the elementary
-- chord inequality between the two derivative-equality points.
theorem chordContradiction (h q : Rat) (hq : 1 <= q) (hh : q < h*1+(1-h)*1) : False := by
  grind

-- Exact cubic ray obstruction: for r>1, the sign at 0 and at 1/r
-- identifies the small root. This is the denominator-cleared evaluation.
theorem rayAtReciprocal (r : Rat) (hr : 1 < r) :
    1-r*r*r < 0 := by
  have h1 : 0 < (r-1)*(r*r+r+1) := by
    apply Rat.mul_pos
    · grind
    · have hsq := Rat.mul_nonneg (show 0 <= r by grind) (show 0 <= r by grind)
      grind
  grind

-- The inverse branch parameter has a double zero at the ramification
-- point after clearing the denominator A*x. This factorization supplies
-- an independent algebraic proof of the local degree two assertion.
theorem inverseBranchFactor (A B x a eta : Rat)
    (h1 : A*eta = -3*B*a*a) (h2 : 2*B*a*a*a = -1) :
    1-B*x*x*x-A*eta*x = -B*(x-a)*(x-a)*(x+2*a) := by grind

theorem inverseBranchNonzero (B a : Rat) (hB : B < 0) (ha : Not (a = 0)) :
    Not (B*a = 0) := by
  intro h
  have hB' : Not (B = 0) := by grind
  exact Rat.mul_eq_zero.mp h |>.elim hB' ha

#print axioms schwarzianNumerator
#print axioms schwarzianNegative
#print axioms schwarzianComposition
#print axioms negativeComposition
#print axioms reciprocalDerivativeCurvature
#print axioms subcriticalMultiplier
#print axioms chordContradiction
#print axioms rayAtReciprocal
#print axioms inverseBranchFactor
#print axioms inverseBranchNonzero

end LeafJoinedReview73
