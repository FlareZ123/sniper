import Std

theorem factorial_correction : (14/10 + 42/10 + 225/100 : Rat)/64 < 123/1000 := by decide +kernel
theorem binomial_correction : (120 : Rat)*(94/10)/64^4 < 1/1000 := by decide +kernel
theorem peak_decay : (-1 + 123/1000 + 1/1000 : Rat) < -(7/8) := by decide +kernel
theorem exp_transfer_margin : (1 + 7/8 + (7/8)^2/2 + (7/8)^3/6 + (7/8)^4/24 : Rat) > 26/11 := by decide +kernel
theorem fractional_loglinear_threshold : (1000/12 : Rat)>80 := by decide +kernel
theorem fractional_loss : (4/80 : Rat)=5/100 := by decide +kernel
theorem fractional_margin : (99/100 : Rat)*64-5/100>(98/100)*64 := by decide +kernel
theorem amplitude_margin : (20 : Rat)*64^3 < (5/1000)*2^64 := by decide +kernel
theorem curvature_margin : (2^64 : Rat)/(4*64)>100*64 := by decide +kernel
