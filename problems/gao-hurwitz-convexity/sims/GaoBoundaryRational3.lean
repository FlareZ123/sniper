import Init
set_option autoImplicit false
set_option maxRecDepth 8192

/-! Rational endpoint margin for Agent 3's independent strengthened
q=3 disproof. Analytic reductions from zeta and polygamma are not
formalized in this file. Kernel-checked with Lean 4.36.0-rc2,
--trust=0 -DwarningAsError=true. -/

theorem gao_boundary_rational_margin :
  (103:Rat)/216 - ((56:Rat)/81)^2 = -(59:Rat)/52488 := by
  decide +kernel

theorem gao_boundary_rational_negative :
  (103:Rat)/216 - ((56:Rat)/81)^2 < 0 := by
  decide +kernel

theorem gao_direct_strict_comparison :
  (103:Rat)/216 < ((56:Rat)/81)^2 := by
  decide +kernel

#print axioms gao_boundary_rational_margin
#print axioms gao_boundary_rational_negative
#print axioms gao_direct_strict_comparison
