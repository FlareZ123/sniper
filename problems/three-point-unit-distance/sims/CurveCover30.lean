import Lean

theorem mixed_dim4_exponents : (4 : Rat)*2/(3*4-1)=8/11 ∧ (3 : Rat)*(4-1)/(3*4-1)=9/11 := by decide +kernel
theorem mixed_line_exponents : (8 : Rat)/11+2*9/11=26/11 ∧ (2 : Rat)/11-9/11= -7/11 := by decide +kernel
theorem mixed_cover_threshold : (26 : Rat)/11+(2/11)*(10/17)=42/17 := by decide +kernel
theorem mixed_mass_bound : (8 : Rat)/11+2/11+9/11=19/11 ∧ (9 : Rat)/11-2/11=7/11 := by decide +kernel
theorem mixed_linear_slack : (3 : Rat)/2+10/17<42/17 := by decide +kernel
theorem dual_plane_exponents : (6 : Rat)/11=(2*3)/(5*3-4) ∧ (9 : Rat)/11=(5*3-6)/(5*3-4) := by decide +kernel
theorem cover_leading : (9 : Rat)/11+2*6/11=21/11 ∧ 2*((1 : Rat)-6/11)=10/11 := by decide +kernel
theorem cover_threshold : (21 : Rat)/11+(10/11)*(21/34)=42/17 := by decide +kernel
theorem cover_other_terms : (2 : Rat)+(2/3)*(21/34)<42/17 ∧ (1 : Rat)+2*(21/34)<42/17 := by decide +kernel
theorem high_richness_threshold : (1 : Rat)-7/17=10/17 := by decide +kernel
theorem pair_richness_threshold : (31 : Rat)/11-(5/11)*(13/17)=42/17 := by decide +kernel

#print axioms mixed_dim4_exponents
#print axioms mixed_line_exponents
#print axioms mixed_cover_threshold
#print axioms mixed_mass_bound
#print axioms mixed_linear_slack
#print axioms dual_plane_exponents
#print axioms cover_leading
#print axioms cover_threshold
#print axioms cover_other_terms
#print axioms high_richness_threshold
#print axioms pair_richness_threshold
