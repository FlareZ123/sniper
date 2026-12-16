-- Exact rational-constant certificate. Analytic reductions are in the manuscript.
theorem theta_bound : (58594 : Nat)*1000000 < 250002*234375 := by decide
theorem theta_sqrt : (58594 : Nat)*1000000 < 501^2*234375 := by decide
theorem root_bounds : 86^2 < 7500 ∧ 122^2 < 2*7500 ∧ 2*200^2 < 283^2 := by decide
theorem sine_constant : (22 : Nat)^3*5 < 31*6*7^3 := by decide
theorem large_cutoff : (41917547303 : Nat)*200 < 33*254103125000 := by decide
theorem small_cutoff : (9263708679 : Nat)*27 < 4*65575000000 := by decide
theorem energy_bound : (1521337169 : Nat)*200 < 71*4300000000 := by decide
theorem repair_bound : (696 : Nat)*5 < 28*125 := by decide
#print axioms theta_bound
#print axioms theta_sqrt
#print axioms root_bounds
#print axioms sine_constant
#print axioms large_cutoff
#print axioms small_cutoff
#print axioms energy_bound
#print axioms repair_bound
