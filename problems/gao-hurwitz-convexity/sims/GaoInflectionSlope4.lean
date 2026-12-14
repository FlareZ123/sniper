import Init
set_option autoImplicit false
set_option maxHeartbeats 0

/-! Exact rational certificates for the Agent4 inflection monotonicity theorem.
Analytic identities and inequalities are proved in the accompanying manuscript. -/

theorem H_at_exp_one_lower_rational :
  (0 : Rat) <
      (5:Rat)/2 - (11:Rat)/4 - (1:Rat)/16 +
      2 * ((1:Rat)/8 + (1:Rat)/27 + (1:Rat)/64 + (1:Rat)/125) -
      (1:Rat)/24 := by decide +kernel

theorem H_at_exp_one_margin :
  (5:Rat)/2 - (11:Rat)/4 - (1:Rat)/16 +
      2 * ((1:Rat)/8 + (1:Rat)/27 + (1:Rat)/64 + (1:Rat)/125) -
      (1:Rat)/24 = (1853:Rat)/108000 := by decide +kernel

theorem exp_one_upper_series_bound :
  (65:Rat)/24 + (1:Rat)/100 < (11:Rat)/4 := by decide +kernel
theorem exp_one_lower_series_bound :
  (8:Rat)/3 < (65:Rat)/24 := by decide +kernel

theorem negative_variation_gap :
  (4:Rat) / ((8:Rat)/3)^3 < (1:Rat)/4 := by decide +kernel

#print axioms H_at_exp_one_lower_rational
#print axioms H_at_exp_one_margin
#print axioms exp_one_upper_series_bound
#print axioms exp_one_lower_series_bound
#print axioms negative_variation_gap
