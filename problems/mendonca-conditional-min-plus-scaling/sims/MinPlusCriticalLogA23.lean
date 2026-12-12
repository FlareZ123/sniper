import Std

/-! Exact rational inequalities used in the critical logarithmic correction
argument. The transcendental/integral comparisons remain analytic. -/

def posPart (x : Rat) : Rat := if x <= 0 then 0 else x

theorem squareNonnegative (x : Rat) : 0 <= x*x := by
  by_cases hx : 0 <= x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 <= -x := by grind
    have hs := Rat.mul_nonneg hn hn
    grind

theorem nonnegativeQuadratic (f s : Rat) : 0 <= f*f-f*s+s*s := by
  have h1 := squareNonnegative (2*f-s)
  have h2 := squareNonnegative s
  grind

theorem clippedProductUpper (f a b : Rat) (hf : 0 <= f)
    (ha : 0 <= a) (hb : 0 <= b) :
    posPart (f-a)*posPart (f-b) <= f*f-f*(a+b)+(a+b)*(a+b) := by
  have h := nonnegativeQuadratic f (a+b)
  by_cases h1 : f-a <= 0
  · simp [posPart, h1]; exact h
  · by_cases h2 : f-b <= 0
    · simp [posPart, h2]; exact h
    · have h3 := squareNonnegative a
      have h4 := squareNonnegative b
      have h5 := Rat.mul_nonneg ha hb
      simp only [posPart, ite_eq_right h1, ite_eq_right h2]
      grind

-- On a small square in the crossing kernel both alpha+beta-1 and alpha*beta
-- have a uniform strictly positive lower bound c.
theorem logisticStrictNumerator (A alpha beta c : Rat)
    (hA : 0 <= A) (hc1 : c <= alpha+beta-1) (hc2 : c <= alpha*beta) :
    c*A*(1+A) <= A*(alpha+beta-1)+A*A*alpha*beta := by
  have h1 := Rat.mul_nonneg hA (show 0 <= alpha+beta-1-c by grind)
  have h2 := Rat.mul_nonneg (squareNonnegative A) (show 0 <= alpha*beta-c by grind)
  grind

theorem logisticDenominatorBound (A alpha beta : Rat)
    (hA : 0 <= A) (ha : 0 <= alpha) (hb : 0 <= beta)
    (ha1 : alpha <= 1) (hb1 : beta <= 1) :
    (1+A*alpha)*(1+A*beta) <= (1+A)*(1+A) := by
  have h1 := Rat.mul_nonneg hA (show 0 <= 1-alpha by grind)
  have h2 := Rat.mul_nonneg hA (show 0 <= 1-beta by grind)
  have h3 := Rat.mul_nonneg ha (show 0 <= 1-beta by grind)
  have h4 : 0 <= 1-alpha*beta := by grind
  have h5 := Rat.mul_nonneg (squareNonnegative A) h4
  grind

theorem conditionalProductGap (m dv dw : Rat) :
    m*m-(m-dv)*(m-dw) = m*(dv+dw)-dv*dw := by grind

-- Optimize the thin moving-front strip of width O(theta^(2/3)).
theorem cubicFrontMargin (c x : Rat) (hc : 0 <= c) (hx : 0 <= x) :
    27*(-x*x*x+c*x*x) <= 4*c*c*c := by
  have h := Rat.mul_nonneg (squareNonnegative (3*x-2*c))
    (show 0 <= 3*x+c by grind)
  grind

theorem stationaryUpperStep (t R : Rat) : (t-R)*(t+R) <= t*t := by
  have h := squareNonnegative R
  grind

-- Exact normalized critical recursion a_(n+1)-a_n, after clearing n^2.
theorem scaledRecursion (n f K : Rat) :
    (n+1)*(n*f-f*f/2+K/2)-n*n*f
      = n*f+(n+1)*(K-f*f)/2 := by grind

-- The fixed-k upper comparison uses K<=B/n^2 and C^2-2C>=B.
theorem stationaryInductionGate (C B : Rat) (h : B <= C*C-2*C) :
    2*C <= C*C-B := by grind

#print axioms squareNonnegative
#print axioms nonnegativeQuadratic
#print axioms clippedProductUpper
#print axioms logisticStrictNumerator
#print axioms logisticDenominatorBound
#print axioms conditionalProductGap
#print axioms cubicFrontMargin
#print axioms stationaryUpperStep
#print axioms scaledRecursion
#print axioms stationaryInductionGate
