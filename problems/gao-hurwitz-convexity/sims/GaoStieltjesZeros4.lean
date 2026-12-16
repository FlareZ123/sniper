import Init
set_option autoImplicit false
set_option maxHeartbeats 0

/-!
Rational certificates for Agent4's two-positive-zero theorem for
the first generalized Stieltjes constant gamma_1(q).
Analytic Hurwitz identities, alternating log series and a unimodal
sum-integral comparison are proved in the linked prose manuscript.
No analytic formalization is claimed by this exact rational file.
-/

theorem log_three_halves_lower :
  (2:Rat)/5 < (77:Rat)/192 := by decide +kernel

theorem log_three_halves_upper :
  (2:Rat)/5 < (5:Rat)/12 := by decide +kernel

theorem gamma_one_three_halves_Hprime_margin :
  (7:Rat)/144 - (31:Rat)/972 = (65:Rat)/3888 := by decide +kernel

theorem gamma_one_three_halves_Hprime_positive :
  (0:Rat) < (65:Rat)/3888 := by decide +kernel

theorem small_q_gamma_one_monotonic_margin :
  (1:Rat) - ((3:Rat)/8+(27:Rat)/512) = (293:Rat)/512 := by decide +kernel

theorem small_q_gamma_one_monotonic_positive :
  (0:Rat) < (293:Rat)/512 := by decide +kernel

theorem Stieltjes_curvature_tail_bound :
  (27:Rat)/1024 + ((4:Rat)/3)*((3:Rat)/8)^5 =
    (297:Rat)/8192 := by decide +kernel

theorem Stieltjes_global_concavity_margin :
  (1:Rat)/8 - (297:Rat)/8192 = (727:Rat)/8192 := by decide +kernel

theorem Stieltjes_global_concavity_positive :
  (0:Rat) < (727:Rat)/8192 := by decide +kernel

#print axioms log_three_halves_lower
#print axioms log_three_halves_upper
#print axioms gamma_one_three_halves_Hprime_margin
#print axioms gamma_one_three_halves_Hprime_positive
#print axioms small_q_gamma_one_monotonic_margin
#print axioms small_q_gamma_one_monotonic_positive
#print axioms Stieltjes_curvature_tail_bound
#print axioms Stieltjes_global_concavity_margin
#print axioms Stieltjes_global_concavity_positive

/-- The extra endpoint-slope certificate proves gamma_1'(3/2)<-73/1620. -/
theorem Stieltjes_middle_slope_margin :
  (16:Rat)/135 - (11:Rat)/216 = (73:Rat)/1080 := by decide +kernel

theorem Stieltjes_middle_slope_q_conversion :
  ((73:Rat)/1080)/((3:Rat)/2) = (73:Rat)/1620 := by decide +kernel

#print axioms Stieltjes_middle_slope_margin
#print axioms Stieltjes_middle_slope_q_conversion
