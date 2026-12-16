import Std

namespace RenewalPhi114

-- Integer scalar margins only; neither interval integration nor the
-- asymptotic analysis is claimed to be formalized here.
theorem derivative_bernstein : 0 < (160 : Nat) ∧ 0 < (89 : Nat) ∧ 0 < (29 : Nat) ∧ 0 < (27 : Nat) ∧ 0 < (117 : Nat) := by decide

theorem small_q_discriminant : (438693025 : Nat)*750366720 < 27599*53478447906816 := by decide

theorem characteristic_reserve : (13 : Nat)*500 < 8000 := by decide
theorem series_bound : (170182144 : Nat) < 7000000*25 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
set_option exponentiation.threshold 1000 in
theorem tail_bound : (7000000 : Nat)*125^641*10^9 < 5*132^641 := by decide

theorem final_sum : (630170015 : Nat)+5 = 630170020 := by decide

#print axioms derivative_bernstein
#print axioms small_q_discriminant
#print axioms characteristic_reserve
#print axioms series_bound
#print axioms tail_bound
#print axioms final_sum
end RenewalPhi114
