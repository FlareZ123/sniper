import Lean
namespace ScherbakLinear200_94
set_option maxHeartbeats 0

-- Generic integer inequalities used by the block-loss argument.
theorem quarter_floor (m : Nat) (hm : 4 ≤ m) : m ≤ 7*(m/4) := by omega

theorem square_power (n : Nat) : (n+5)^2 ≤ 4^(n+3) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h : n+6 ≤ 2*(n+5) := by omega
    have hs : (n+6)^2 ≤ (2*(n+5))^2 := Nat.pow_le_pow_left h 2
    have he : (2*(n+5))^2 = 4*(n+5)^2 := by grind
    calc
      (n+1+5)^2 = (n+6)^2 := by congr 1 <;> omega
      _ ≤ (2*(n+5))^2 := hs
      _ = 4*(n+5)^2 := he
      _ ≤ 4*4^(n+3) := Nat.mul_le_mul_left 4 ih
      _ = 4^(n+1+3) := by rw [show n+1+3 = n+3+1 by omega, Nat.pow_succ]; exact Nat.mul_comm _ _

-- Exact comparisons after clearing positive denominators.
theorem small_scale_h : (800:Nat)*256 < 377*(800-256) := by decide
theorem small_scale_q : (378:Nat)*379 < 200*796 := by decide
theorem small_tail : (377:Nat)*122*100 < 59*160000 := by decide
theorem tiny_tail : (16:Nat)*34*100 < 59*160000 := by decide
theorem root_ratio : (128:Nat)*40000*20 < 21*127*39999 := by decide
theorem ratio_product : (21:Nat)*200*10 < 11*20*199 := by decide
theorem q_far : (17:Nat)*4 < 199 := by decide
-- Negative cost 11/320 + (220/199)*(425/(16*199)) < 207/1024.
theorem negative_cost : (2305611:Nat)*1024 < 207*12672320 := by decide
theorem negative_cost_identity :
    (11:Nat)*(16*199*199) + 320*220*425 = 2305611*16 := by decide
-- Use the direct common denominator as a second exact check.
theorem negative_cost_direct :
    ((11:Nat)*(16*199*199)+320*220*425)*1024 < 207*(320*16*199*199) := by decide
theorem tail_large : (649:Nat)*100 < 59*1160 := by decide
theorem tail_large_direct :
    ((29:Nat)*100+64*201*25)*100 < 59*(200*29*100) := by decide
theorem tail_sqrt : (35:Nat)^2 < 2*25^2 := by decide
theorem upper_binomial : (55:Nat)*2 < 800 := by decide

#print axioms quarter_floor
#print axioms square_power
#print axioms small_scale_h
#print axioms small_scale_q
#print axioms small_tail
#print axioms tiny_tail
#print axioms root_ratio
#print axioms ratio_product
#print axioms q_far
#print axioms negative_cost
#print axioms negative_cost_identity
#print axioms negative_cost_direct
#print axioms tail_large
#print axioms tail_large_direct
#print axioms tail_sqrt
#print axioms upper_binomial
end ScherbakLinear200_94
