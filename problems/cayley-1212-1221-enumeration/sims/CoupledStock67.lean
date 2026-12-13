import Std

namespace CoupledStock67

-- Both remaining tag portions are disjoint, and the denominator's
-- packet is disjoint from the same-edge source-side remaining stock.
theorem disjoint_stock (a x d Y : Nat) (h : d+Y+x <= a) : d+Y <= a-x := by omega

-- The quadratic bound for scaled nonnegative masses.
theorem coupled_product (E L x y : Int) (hE : 0 <= E) (hx : 0 <= x) (hy : 0 <= y)
    (hT : 40*(x+y)+18*L <= 43*E) (hS : 10*x <= 17*L) :
    3200*x*y <= 731*E*E := by
  have h : 860*x+680*y <= 731*E := by omega
  have hnon : 0 <= 860*x+680*y := by omega
  have hsquare : (860*x+680*y)*(860*x+680*y) <= (731*E)*(731*E) := by
    exact Int.mul_le_mul h h (by omega) (by omega)
  have hgap : 0 <= (860*x-680*y)*(860*x-680*y) := by
    by_cases hz : 0 <= 860*x-680*y
    · exact Int.mul_nonneg hz hz
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind

-- 27 * (68/25)^2 * 731/3200 < 46, exact rational inequality.
theorem upper_46 : 27 * 68^2 * 731 < 46 * 25^2 * 3200 := by decide

#print axioms disjoint_stock
#print axioms coupled_product
#print axioms upper_46
end CoupledStock67
