import Std.Tactic

namespace MotifCavity32

-- A linear d-regular motif has at most k(d-1) competitors to one edge.
theorem linear_competitor_budget (k d n : Nat) (hd : 1 <= d)
    (h : n <= k * (d - 1)) : n + k <= k*d := by
  have h1 : d - 1 + 1 = d := by omega
  calc
    n + k <= k*(d-1)+k := Nat.add_le_add_right h k
    _ = k*d := by rw [<- Nat.mul_succ, Nat.succ_eq_add_one, h1]

-- Monotonicity of the positive product in the envelope recursion.
theorem positive_product_monotone (a b c d : Rat)
    (ha : 0 <= a) (hab : a <= b) (hc : 0 <= c) (hcd : c <= d) :
    a*c <= b*d := by
  have hb : 0 <= b := Rat.le_trans ha hab
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hab hc) (Rat.mul_le_mul_of_nonneg_left hcd hb)

-- Cross-multiplied numerical slack for kappa <= k, using e < 3.
theorem gap_bootstrap_count (k : Nat) : 16*12*k <= 256*(1+k) := by omega

-- Two Picard integrations give a factor below one half (kappa/m<=1).
theorem picard_two_step_constant : (3:Nat)*(1+1)*2 < 64 := by decide

-- Root-to-cavity exponent ratio is at most 2 for M>=2 and k>=2.
theorem root_exponent_budget (M k m : Nat) (hM : 2 <= M) (hk : 2 <= k)
    (hm : m = (M-1)*(k-1)) : M <= 2*m := by
  have h1 : 1 <= k-1 := by omega
  have h2 : M-1 <= (M-1)*(k-1) := by
    simpa using Nat.mul_le_mul_left (M-1) h1
  omega

#print axioms linear_competitor_budget
#print axioms positive_product_monotone
#print axioms gap_bootstrap_count
#print axioms picard_two_step_constant
#print axioms root_exponent_budget

end MotifCavity32
