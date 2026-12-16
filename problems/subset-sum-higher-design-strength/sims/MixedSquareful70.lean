import Std
namespace MixedSquareful70

def C (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => C n k * (n-k)/(k+1)

-- Exact second-scale bound at L=7, p=5, d=3, after retaining C(15,5).
theorem boundary_seven : 5^3 * 7^2 * 20 + 7 * (4 * C 15 5) < 20 * (4 * C 15 5) := by decide
-- For all odd L >= 9, use p^3 L^2 < L^5 and C(3c-1,c), c=L-1-floor(L/5).
theorem base_nine : 9^5 * 20 + 7 * (4 * C 20 7) < 20 * (4 * C 20 7) := by decide
theorem growth_nine : 11^5 < 3 * 9^5 := by decide
-- Original first-scale L>=25 base, retained for the mixed extension.
theorem base_twentyfive : 25^5*(4*4^12)+7*75^3*(4*3^17) < (4*3^17)*(4*4^12) := by decide
#print axioms boundary_seven
#print axioms base_nine
#print axioms growth_nine
#print axioms base_twentyfive
end MixedSquareful70
