import Std

namespace RenewalBeta114

-- Exact cross-multiplied scalar guards; real analytic and recurrence
-- arguments, and the large interval certificates, are not formalized here.
-- c = 721/48180, left and right discriminant terms are respectively
-- 2205225/29079798784 and 19467/205568000.
theorem c_pos : (0 : Nat) < 721 := by decide
theorem discriminant_neg : (2205225 : Nat)*205568000 < 19467*29079798784 := by decide
theorem radius_reserve : (3 : Nat)*1248075 < 19943*200 := by decide
theorem truncation_reserve : (143 : Nat)*200 < 3*10000 := by decide
theorem max_z0 : (83 : Nat)*20 < 7*240 := by decide
theorem supersolution_bound : (1580250 : Nat) < 2000000 := by decide
theorem pair_bound : (6*136964699788 : Nat) < 1000000000000 := by decide
-- Integer equivalent of the certified geometric tail.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
set_option exponentiation.threshold 1000 in
theorem tail_bound : (20000000000 : Nat)*80^651 < 83^651 := by decide

#print axioms c_pos
#print axioms discriminant_neg
#print axioms radius_reserve
#print axioms truncation_reserve
#print axioms max_z0
#print axioms supersolution_bound
#print axioms pair_bound
#print axioms tail_bound

end RenewalBeta114
