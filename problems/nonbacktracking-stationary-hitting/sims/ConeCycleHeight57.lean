import Std

-- Integer cross-multiplications of the exact rational cutoff estimates.
theorem theta_bound : (8437501 : Nat)*1000000 < 250001*33750000 := by decide
theorem theta_rho_bound : (17212503721 : Nat)*1000 < 837*20587500000 := by decide
theorem sqrt_bound : (2 : Nat)*250001 < 708^2 := by decide
theorem log_bound : (19 : Nat)*60 < 163*7 ∧ 19^10*11 > 22500*7^10*10 := by decide
theorem large_q : (17475193 : Nat)*200 < 33*106000000 := by decide
theorem small_q : (14283293 : Nat)*27 < 4*106000000 := by decide
theorem sqrt_integer_bounds : (212 : Nat)^2<45000 ∧ (300 : Nat)^2=2*45000 := by decide
#print axioms theta_bound
#print axioms theta_rho_bound
#print axioms sqrt_bound
#print axioms log_bound
#print axioms large_q
#print axioms small_q
#print axioms sqrt_integer_bounds
