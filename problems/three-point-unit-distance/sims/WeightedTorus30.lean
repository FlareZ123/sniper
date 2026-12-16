import Lean

theorem sz_six : (2 : Rat)*6/(5*6-4)=6/13 ∧ (5*6-6 : Rat)/(5*6-4)=12/13 := by decide +kernel
theorem rich_tail_six : (6 : Rat)-12*(2/5)=6/5 ∧ (2 : Rat)-2*(2/5)=6/5 := by decide +kernel
theorem rich_tail_four : (4 : Rat)-7*(2/5)=6/5 := by decide +kernel
theorem rich_threshold : (2 : Rat)/5-2= -8/5 := by decide +kernel
theorem incidence_tail_six : (5 : Rat)*(-8/5)+1/5= -39/5 := by decide +kernel
theorem unbalanced_six : (6 : Rat)/(1+39/5)=15/22 ∧ (39/5 : Rat)/(1+39/5)=39/44 := by decide +kernel
theorem global_bound : (15 : Rat)/22+2*(39/44)=27/11 := by decide +kernel
theorem rich_axis_sum : (2 : Rat)-3*(39/44)= -29/44 := by decide +kernel
theorem high_degree_slack : (6 : Rat)/5+1<27/11 := by decide +kernel
theorem global_saving : (42 : Rat)/17-27/11=3/187 := by decide +kernel
theorem mixed_dim4_tail : (3 : Rat)*(-8/5)+1/5= -23/5 := by decide +kernel
theorem unbalanced_four : (4 : Rat)/(1+23/5)=5/7 ∧ (23/5 : Rat)/(1+23/5)=23/28 := by decide +kernel
theorem mixed_mass_bound : (5 : Rat)/7+23/28+5/28=12/7 ∧ (23 : Rat)/28-5/28=9/14 := by decide +kernel
theorem mixed_cover_threshold : (12 : Rat)/7+9/14+(5/28)*(6/11)=27/11 := by decide +kernel
theorem mixed_high_richness : (1 : Rat)-6/11=5/11 := by decide +kernel
theorem circle_cap_threshold : (12 : Rat)/5+(2/5)*(3/22)=27/11 := by decide +kernel
theorem shared_curve_threshold : (26 : Rat)/11+(5/11)*(1/5)=27/11 := by decide +kernel
theorem concentration_count : (21 : Rat)/11+(10/11)*(3/5)=27/11 := by decide +kernel

#print axioms sz_six
#print axioms rich_tail_six
#print axioms rich_tail_four
#print axioms rich_threshold
#print axioms incidence_tail_six
#print axioms unbalanced_six
#print axioms global_bound
#print axioms rich_axis_sum
#print axioms high_degree_slack
#print axioms global_saving
#print axioms mixed_dim4_tail
#print axioms unbalanced_four
#print axioms mixed_mass_bound
#print axioms mixed_cover_threshold
#print axioms mixed_high_richness
#print axioms circle_cap_threshold
#print axioms shared_curve_threshold
#print axioms concentration_count
