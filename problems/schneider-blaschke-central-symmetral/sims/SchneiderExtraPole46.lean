import Std
namespace ExtraPole46
-- Exact scalar identities underlying the extra-pole trace analysis.
theorem triple_null (a b c : Int) : (b-c)+(c-a)+(a-b)=0 := by omega
theorem triple_quad (a b c : Int) : a*(b-c)+b*(c-a)+c*(a-b)=0 := by grind
theorem triple_inverse (a b c : Int) : b*c*(b-c)+a*c*(c-a)+a*b*(a-b) = -(a-b)*(b-c)*(c-a) := by grind
theorem degree_factor (k : Int) : (-2*k)*(-2*k-1)-(1+2*k)=4*k*k-1 := by grind
theorem degree_factor_ne (k : Int) : 4*k*k-1 ≠ 0 := by
  have h : 4*k*k-1 = (2*k-1)*(2*k+1) := by grind
  rw [h]
  intro hz
  rcases Int.mul_eq_zero.mp hz with h1 | h2 <;> omega
-- Integer denominator-cleared form of the two-eigenspace infinity obstruction.
theorem one_side_impossible (a b k : Int) (ha : 0 < a) (hab : a < b) (hk : 0 <= k) :
  4*k*a < (2*k+1)*(a+b) := by
  have h := Int.mul_lt_mul_of_pos_left hab (show 0 < 2*k+1 by omega)
  grind
-- Same-axis simple zero of p gives the nonzero next-order coefficient.
theorem same_axis_coeff (k c G d : Int) :
  G*d*k*k*c*c+2*(-c*G)*k*k*(k+1)*c*d = -(2*k+1)*d*G*k*k*c*c := by grind
-- Real split factor near a characteristic latitude pole: negative coefficient.
theorem real_split_negative (k r : Int) (hk : 0 < k) (hr : 0 < r) :
  -4*k*k-4*k*(1+r*r) < 0 := by
  have h1 := Int.mul_pos hk hk
  have h2 := Int.mul_pos hr hr
  have h3 := Int.mul_pos hk (show 0 < 1+r*r by omega)
  grind
theorem general_same_axis_coeff (m k : Int) (hm : 3 <= m) (hk : 0 < k) :
  1-(m-1)*(k+1) < 0 := by
  have h := Int.mul_le_mul_of_nonneg_left (show 2 <= k+1 by omega) (show 0 <= m-1 by omega)
  omega
theorem general_split_coeff (m k r : Int) (hm : 2 <= m) (hk : 0 < k) (hr : 0 < r) :
  -2*k*(2*k-m+2)-2*k*m*(1+r*r) = -2*k*(2*k+2+m*r*r) := by grind
theorem general_split_negative (m k r : Int) (hm : 2 <= m) (hk : 0 < k) (hr : 0 < r) :
  -2*k*(2*k+2+m*r*r) < 0 := by
  have h1 := Int.mul_pos (Int.mul_pos (show 0 < m by omega) hr) hr
  have h2 := Int.mul_pos (show 0 < 2*k by omega) (show 0 < 2*k+2+m*r*r by omega)
  grind
#print axioms general_same_axis_coeff
#print axioms general_split_coeff
#print axioms general_split_negative
#print axioms triple_null
#print axioms triple_quad
#print axioms triple_inverse
#print axioms degree_factor
#print axioms degree_factor_ne
#print axioms one_side_impossible
#print axioms same_axis_coeff
#print axioms real_split_negative
end ExtraPole46
