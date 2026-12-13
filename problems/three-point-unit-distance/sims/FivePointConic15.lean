import Std

-- Scalar support substitution: on a sphere |v|^2=2 c.v.
theorem sphereReduction (u s c q : Rat) (h : q = 2*c) :
    (u-s*q)^2 - q*(1-q) = (u-2*s*c)^2 - q*(1-q) := by grind

-- The coefficient of the unknown along the sphere normal is quadratic in s.
theorem sphereSourceEquation (l2 lc c2 s : Rat) :
    l2 + 4*s*lc + 4*s^2*c2 - s^2 - 1 =
      (4*c2-1)*s^2 + 4*lc*s + l2-1 := by grind

-- The four-point cofactor constraints become a norm polynomial.
-- This is the two-radical core of successive sign elimination.
theorem radicalPair (a b : Rat) :
    (a+b)*(a-b) = a^2-b^2 := by grind
theorem radicalQuartet (a b c d : Rat) :
    (a+b+c+d)*(a+b-c-d)*(a-b+c+d)*(a-b-c-d) =
    ((a+b)^2-(c+d)^2)*((a-b)^2-(c+d)^2) := by grind

-- Exact exponent balance for the five-point partition.
theorem balance :
    (12:Rat)/5 + (2/5)*(13/62) = 77/31 ∧
    (5:Rat)-12*(13/62) = 77/31 ∧
    (5:Rat)/2-3*(1/186) = 77/31 := by grind
theorem containedGap :
    (2:Rat)+13/62+1/4+1/372 < 77/31 := by grind
theorem circularGap :
    (3:Rat)-3*(13/62) < 77/31 ∧
    (2:Rat)-(13/62)/2 < 77/31 ∧
    (1:Rat)+3*(13/62)/2 < 77/31 := by grind
theorem unitGap : (77:Rat)/31 < 492/197 := by grind
theorem epsilonMargin (e : Rat) (_he : 0 < e) :
    (5:Rat)-4*(13/62)-8*(13/62-e/16) ≤ 77/31+e := by grind

#print axioms sphereReduction
#print axioms sphereSourceEquation
#print axioms radicalPair
#print axioms radicalQuartet
#print axioms balance
#print axioms containedGap
#print axioms circularGap
#print axioms unitGap
#print axioms epsilonMargin
