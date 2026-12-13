import Lean

theorem dual_exponents : (10 : Rat) / 11 = (6-1)*2/(6*2-1) := by decide +kernel
theorem dual_variety_exponent : (6 : Rat) / 11 = 6*(2-1)/(6*2-1) := by decide +kernel
theorem sampling_loss : (1 : Rat) - 6/11 = 5/11 := by decide +kernel
theorem line_band : (2 : Rat)*10/11+6/11=26/11 ∧ (2 : Rat)-3*10/11= -8/11 := by decide +kernel
theorem critical_occupancy : (26 : Rat)/11+(5/11)*(4/17)=42/17 := by decide +kernel
theorem linear_error : (2 : Rat)+4/17 < 42/17 := by decide +kernel
theorem stability_curve_count : (42 : Rat)/17-2=8/17 := by decide +kernel
theorem stability_mass : (42 : Rat)/17-3/2=33/34 := by decide +kernel
theorem unit_sampling : (1 : Rat)-3/5=2/5 ∧ (4 : Rat)/5+3/5=7/5 := by decide +kernel
theorem unit_critical : (12 : Rat)/5+(2/5)*(3/17)=42/17 := by decide +kernel
theorem unit_global_critical : (12 : Rat)/5+(2/5)*(48/197)=492/197 := by decide +kernel
theorem aligned_cutoff : (4 : Rat)/15-(3/17)/15=13/51 ∧ (7 : Rat)/3+13/51-2/17=42/17 := by decide +kernel
theorem planar_partition_exponent : (2 : Rat)* (1-3/4)-2+3/4 = -3/4 := by decide +kernel
theorem planar_rich_exponent : (4 : Rat)*(1+3/4)=7 := by decide +kernel

#print axioms dual_exponents
#print axioms dual_variety_exponent
#print axioms sampling_loss
#print axioms line_band
#print axioms critical_occupancy
#print axioms linear_error
#print axioms stability_curve_count
#print axioms stability_mass
#print axioms unit_sampling
#print axioms unit_critical
#print axioms unit_global_critical
#print axioms aligned_cutoff
#print axioms planar_partition_exponent
#print axioms planar_rich_exponent
