import Std

namespace RectRibbon16

-- The digit derivative surcharge is < (1 + K/(K-1))*K^(D-1) <= 9/4*K^(D-1).
theorem digit_surcharge (K : Nat) (hK : 5 ≤ K) : 4*(2*K-1) ≤ 9*(K-1) := by omega

-- The two-end payment leaves the degree-D-2 direct-carry budget.
theorem two_end_reserve (D K : Int) :
    (D-1)*(K+1)-(K-1)-2*(D-1)=(D-2)*(K-1) := by
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_one, Int.one_mul]
  omega

-- The derivative ratio in the K>=2m region.
theorem linear_ratio (m : Nat) (hm : 21 ≤ m) : 10*m-8 ≥ 9*m := by omega

-- The derivative ratio in the K<2m region, after a 5/4 product gain.
theorem linear_ratio_near (m : Nat) (hm : 21 ≤ m) : 10*(m-1) ≥ 9*m := by omega

-- The continuous tail lower bound (7/4)*(m+1) >= (5/3)*m^2/(m-1).
theorem large_region (m : Nat) (hm : 21 ≤ m) : 20*m*m ≤ 21*(m+1)*(m-1) := by
  have h1 : 21 ≤ m*m := Nat.le_trans hm (by
    have hh : 1 ≤ m := by omega
    simpa using Nat.mul_le_mul_right m hh)
  have he : (m+1)*(m-1)=m*m-1 := by
    rw [Nat.mul_sub, Nat.mul_one, Nat.add_mul, Nat.one_mul]
    omega
  rw [Nat.mul_assoc 21, he, Nat.mul_sub, Nat.mul_one, Nat.mul_assoc 20]
  omega

-- Base comparisons for the exponential bounds; all are exact integer inequalities.
theorem base_near_21 : 9*19^22 ≥ 25*21^4*10^22 := by decide
theorem base_mid_21 : 9*20^2*3^22 ≥ 25*21^4*2^22 := by decide
theorem base_mid2_21 : 36*20^2*4^22 ≥ 25*21^4*3^22 := by decide
theorem base_mid3_21 : 144*20^2*5^22 ≥ 25*21^4*4^22 := by decide
theorem base_equal_22 : 9*2^22 ≥ 25*22^4 := by decide

end RectRibbon16
#print axioms RectRibbon16.digit_surcharge
#print axioms RectRibbon16.two_end_reserve
#print axioms RectRibbon16.linear_ratio
#print axioms RectRibbon16.linear_ratio_near
#print axioms RectRibbon16.large_region
#print axioms RectRibbon16.base_near_21
#print axioms RectRibbon16.base_mid_21
#print axioms RectRibbon16.base_mid2_21
#print axioms RectRibbon16.base_mid3_21
#print axioms RectRibbon16.base_equal_22
