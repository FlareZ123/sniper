import Std

theorem threshold_margin : (6/5 : Rat)*3/(1+(6/5)*3) > 3/4 := by decide +kernel
theorem entropy_margin : (1-5/6 : Rat)*(3/4) = 1/8 := by decide +kernel
theorem response_margin : (1/8 : Rat)-1/40=1/10 := by decide +kernel
theorem crossing_margin : (9/10 : Rat)/10-1/100>1/20 := by decide +kernel
theorem real_edge_threshold : (5/4 : Rat)*(24/25)=6/5 := by decide +kernel
theorem fractional_curvature_margin : (99/100 : Rat)-4/1000>98/100 := by decide +kernel
theorem fractional_loss_margin : (4/1000 : Rat)<1/100 := by decide +kernel
