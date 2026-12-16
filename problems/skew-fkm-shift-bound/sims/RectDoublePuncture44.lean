import Std

set_option warningAsError true

namespace RectDoublePuncture44

-- The exact reduced second-difference identity after removing the
-- common rectangle of b-2 columns.
theorem double_difference (h l x y a : Int) :
    h*(h+a*x)-2*h*l+l*(l-a*y) = (h-l)*(h-l)+a*(h*x-l*y) := by
  grind

theorem square_diff (t h l : Int) :
    (t+h)*(t+h)-(t+l)*(t+l) = (h-l)*((t+h)+(t+l)) := by
  grind

theorem low_square_repair (t b : Int) :
    (t+b-1)*(t+b-1)-(t-1)*(t-1) = b*(t+(t+b-2)) := by
  grind

theorem high_square_repair (t a b : Int) :
    (t+a+b-3)*(t+a+b-3)-(t+a-3)*(t+a-3) =
      b*((t+a+b-4)+(t+a-2)) := by
  grind

theorem singleton_nonneg (a b : Int) (h : a <= b) : 0 <= b-a := by omega

theorem interior_bounds (a b : Int) (ha : 3 <= a) (hb : a <= b) :
    1 <= b-2 ∧ b-2 <= a+b-5 ∧ 1 <= a-2 ∧ a-2 <= a+b-5 := by omega

-- A104 radix carry. Multiplying by the unchanged factors gives the
-- degree-preserving three-shift carry used in A60's conductor.
theorem radix_carry (t k : Int) :
    k*(t+1) = (k-1)*t + (t+k) := by grind

-- For two rows the reduced polynomial has endpoint coefficients
-- bounded below by e/5; these are the denominator-cleared inequalities.
theorem row2_constant_bound (k : Int) (hk : 1 <= k) :
    k*(2*k+3) <= 2*(k+1)*(k+1) := by
  have h : 0 <= k+2 := by omega
  grind

theorem row2_middle_bound (k : Int) (hk : 1 <= k) :
    k*(2*k+3) <= 5*(k*k+k-1) := by
  have h : 0 <= (k-1)*(3*k+5) := Int.mul_nonneg (by omega) (by omega)
  grind

end RectDoublePuncture44

#print axioms RectDoublePuncture44.double_difference
#print axioms RectDoublePuncture44.square_diff
#print axioms RectDoublePuncture44.low_square_repair
#print axioms RectDoublePuncture44.high_square_repair
#print axioms RectDoublePuncture44.singleton_nonneg
#print axioms RectDoublePuncture44.interior_bounds
#print axioms RectDoublePuncture44.radix_carry
#print axioms RectDoublePuncture44.row2_constant_bound
#print axioms RectDoublePuncture44.row2_middle_bound
