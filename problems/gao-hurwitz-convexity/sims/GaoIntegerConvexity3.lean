import Init
set_option autoImplicit false
set_option maxRecDepth 8192

/-! Exact rational scalar certificates for Agent 3's all-positive-integer
convexity classification of Gao's Hurwitz-zeta extension.
The analytic Bernoulli/polygamma and continuation steps remain the explicitly
written nonformal proof. -/

theorem gao_uniform_B3_integral_majorant :
  ((1:Rat)/96) * ((62:Rat)/9) = (31:Rat)/432 := by
  decide +kernel

theorem gao_uniform_positive_margin :
  ((1:Rat)/4) - ((31:Rat)/432) = (77:Rat)/432 := by
  decide +kernel

theorem gao_uniform_positive_margin_strict :
  (0:Rat) < ((1:Rat)/4) - ((31:Rat)/432) := by
  decide +kernel

theorem gao_two_row_margin :
  ((35:Rat)/108) - ((31:Rat)/432) = (109:Rat)/432 := by
  decide +kernel

theorem gao_translate_uniform_margin :
  ((109:Rat)/432) - ((1:Rat)/4) = (1:Rat)/432 := by
  decide +kernel

theorem gao_translate_uniform_margin_strict :
  (0:Rat) < ((109:Rat)/432) - ((1:Rat)/4) := by
  decide +kernel

theorem gao_boundary_q3_margin :
  (103:Rat)/216 - ((56:Rat)/81)^2 = -(59:Rat)/52488 := by
  decide +kernel

#print axioms gao_uniform_B3_integral_majorant
#print axioms gao_uniform_positive_margin
#print axioms gao_uniform_positive_margin_strict
#print axioms gao_two_row_margin
#print axioms gao_translate_uniform_margin
#print axioms gao_translate_uniform_margin_strict
#print axioms gao_boundary_q3_margin
