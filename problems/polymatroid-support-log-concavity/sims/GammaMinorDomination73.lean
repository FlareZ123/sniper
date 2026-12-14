import Std

namespace GammaMinorDomination73

-- Use scaled integer variables: q = a/b, s = (b-a)/b.
-- The d=2 row-expansion lower bound is 2(1-q^2).
theorem row_two (a b : Int) (h : 2*a*a ≤ b*b) :
    b*b ≤ 2*(b-a)*(b+a) := by grind

-- d=3 numerator = 3(b^3-2a^2 b+a^3).
theorem row_three_identity (a b : Int) :
    3*((b-a)*b*b+a*(b-a)*(b-a)) =
      3*(b*b*b-2*a*a*b+a*a*a) := by grind

-- Monotonicity identity for f(q)=1-2q^2+q^3.
theorem cubic_difference (a c b : Int) :
    (b*b*b-2*a*a*b+a*a*a)-(b*b*b-2*c*c*b+c*c*c) =
      (c-a)*(2*b*(a+c)-(a*a+a*c+c*c)) := by grind

-- For 0<=a<=c<=b the second factor above is nonnegative.
theorem monotone_factor (a c b : Int) (ha : 0 ≤ a) (hac : a ≤ c)
    (hcb : c ≤ b) : 0 ≤ 2*b*(a+c)-(a*a+a*c+c*c) := by
  have h1 : 0 ≤ a*(b-a) := Int.mul_nonneg ha (by omega)
  have h2 : 0 ≤ c*(b-c) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ a*(b-c) := Int.mul_nonneg ha (by omega)
  have h4 : 0 ≤ b*c := Int.mul_nonneg (by omega) (by omega)
  grind

-- q0^2=1/2 implies 3 q0^3 >1 (since 9>8), and q0<3/4.
theorem threshold_constant : (9 : Int) > 8 ∧ (9 : Int) > 2*4 := by decide

#print axioms row_two
#print axioms row_three_identity
#print axioms cubic_difference
#print axioms monotone_factor
#print axioms threshold_constant

end GammaMinorDomination73
