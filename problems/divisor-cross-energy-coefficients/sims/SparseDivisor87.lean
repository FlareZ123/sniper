import Std

namespace SparseDivisor87

-- The cubic F(t) = 16 a t^3 - 3 K t + C has its minimum
-- at t = h on t >= 0 when K = 16 a h^2.
theorem cubic_difference (a h t : Rat) :
    (16*a*t^3-48*a*h^2*t) - (16*a*h^3-48*a*h^2*h) =
      16*a*(t-h)^2*(t+2*h) := by grind

-- At the interior optimum a = s^2, b^2 = 8 s (1-s)^2.
theorem negative_boundary_identity (s : Rat) :
    2*s*(4*(1-s^2)^2-8*s*(1-s)^2) =
      8*s*(1-s)^2*(1+s^2) := by grind

-- The critical point is in [0,1] precisely on the appropriate branch.
theorem branch_identity (s : Rat) :
    (1-s)^2*(1+s^2)-8*s^2 = (s^2-4*s+1)*(s+1)^2 := by grind

-- The normalized top coefficient is bounded by sqrt(32/27).
theorem top_deficit (s : Rat) :
    32-216*s*(1-s)^2 = 8*(3*s-1)^2*(4-3*s) := by grind

-- With u = sqrt(2)*a^(1/4), the total coefficient on the
-- curved branch is u^4/4 + 2*u - u^3.
theorem total_deficit (u : Rat) :
    5-(u^4+8*u-4*u^3) = (u-1)^2*(5+2*u-u^2) := by grind

-- The two positive-relation Schur-Cohn bounds intersect at a=1/3.
theorem positive_branch_identity (a : Rat) :
    a*(1+a)^2-(1-a)^2*(1+a) = (1+a)*(3*a-1) := by grind

-- On the curved positive branch a >= 1/3, the sum is <= 5/3.
theorem positive_total_deficit (a : Rat) :
    a*(5-3*a)^2-9*(1-a)^2*(1+a) = (3*a-1)*(9-7*a) := by grind

-- Explicit rational negative-relation witness a=1/9, b=13/12.
theorem rational_witness : (1:Rat) < 13/12 ∧
    (13/12:Rat)^2 < 32/27 ∧ (1:Rat) < 1/9+13/12 := by grind

#print axioms cubic_difference
#print axioms negative_boundary_identity
#print axioms branch_identity
#print axioms top_deficit
#print axioms total_deficit
#print axioms positive_branch_identity
#print axioms positive_total_deficit
#print axioms rational_witness
end SparseDivisor87
