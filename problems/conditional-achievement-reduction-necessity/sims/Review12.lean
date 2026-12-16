import Std

namespace ReductionReview12

/-- For the analytic geometric-series majorants at level K=6,
    the resulting horizontal budget is strictly below 1/4. -/
theorem explicit_tail_bound :
    (8/3 : Rat) / 4^6 + (65/16 : Rat) / 2^5 < 1/4 := by grind

/-- For each nonnegative integer k, k^2+k >= 2k. -/
theorem exponent_bound (k : Nat) : 2*k <= k*k+k := by
  cases k with
  | zero => simp
  | succ k =>
    have h : k+1 <= (k+1)*(k+1) := Nat.le_mul_of_pos_right (k+1) (Nat.succ_pos k)
    omega

#print axioms explicit_tail_bound
#print axioms exponent_bound

end ReductionReview12
