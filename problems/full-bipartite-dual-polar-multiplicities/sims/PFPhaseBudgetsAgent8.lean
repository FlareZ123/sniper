import Lean

namespace Agent8Phase
set_option maxRecDepth 10000
set_option exponentiation.threshold 1024
set_option maxHeartbeats 0

-- All numbers here are exact cleared-denominator inequalities on Nat.
-- Analytic/confluent identities and interval-cover correctness are separate proofs.
-- n = R+1-4 >= 509. f' <= 20/n^3, f'' <= 60/n^4.

theorem tail_cauchy_error : 2 * 10^72 * 2^512 < (3^512 : Nat) := by decide

theorem invariant_t_interval : 10 * 1000 < (509^2 : Nat) := by decide

theorem contraction512 : 2*20*21 < (509^3 : Nat) := by decide

theorem contraction_den512 : 10000*(509^3-20*21) > (9999*509^3 : Nat) := by decide

theorem first_t_bound512 : 300000*20*21 < (509^3-20*21 : Nat) := by decide

-- With u=1/300000, bound the second implicit derivative by 1/30000.
-- Clear denominators in
-- [60/n^4*21^2*(1+u)^2+20/n^3*201*(1+u)^2]/(1-420/n^3).
theorem second_t_bound512 :
  30000 * (300001^2) * (60*21^2+20*201*509) <
      (300000^2 * 509 * (509^3-420) : Nat) := by decide

theorem first_margin512 : 8*25 < (300000 : Nat) := by decide

-- 400/300000 + 200/300000^2 + 8/30000 < 1/2.
theorem curvature_margin512 :
  2*(400*300000+200+8*3000000) < (300000^2 : Nat) := by decide

theorem cf_tail_rounding :
    15 * 2^48 < (20^14 : Nat) ∧
    15000 * 2^48 < (4*20^14 : Nat) ∧
    30000000 * 2^48 < (6000*20^14 : Nat) := by decide

#print axioms tail_cauchy_error
#print axioms invariant_t_interval
#print axioms contraction512
#print axioms contraction_den512
#print axioms first_t_bound512
#print axioms second_t_bound512
#print axioms first_margin512
#print axioms curvature_margin512
#print axioms cf_tail_rounding
end Agent8Phase
