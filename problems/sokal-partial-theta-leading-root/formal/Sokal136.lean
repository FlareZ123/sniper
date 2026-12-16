import Std

namespace Sokal136

set_option maxRecDepth 100000
set_option maxHeartbeats 2000000

-- Exact positive-denominator cross-multiplications of the rational bounds.
-- separation: 1066134183867815912668/15087425708770751953125 > 8/217
theorem separation_margin : (1066134183867815912668 : Nat)*217 > 8*15087425708770751953125 := by decide
theorem negative_tail_positive : (8 : Nat) > 0 := by decide
-- C*U=1489649/1029571439325764544; B=16480/14467; E=173329/2472
theorem cutoff_242 : (1489649 : Nat)*16480^242*2472 > 173329*1029571439325764544*14467^242 := by decide
theorem exponential_growth : (16480 : Nat) > 14467 := by decide
-- mass upper bound = 85/309
theorem mass_lt_one : (85 : Nat) < 309 := by decide

theorem correction_even (j : Nat) : 16*(2*j+19) < 2^(10+j) := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [show 10+(j+1) = (10+j)+1 by omega, Nat.pow_succ]
    omega

theorem correction_odd (j : Nat) : 16*(2*j+20) < 2^(11+j) := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [show 11+(j+1) = (11+j)+1 by omega, Nat.pow_succ]
    omega

#print axioms separation_margin
#print axioms negative_tail_positive
#print axioms cutoff_242
#print axioms exponential_growth
#print axioms mass_lt_one
#print axioms correction_even
#print axioms correction_odd

end Sokal136
