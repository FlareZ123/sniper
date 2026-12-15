import Std

namespace OddSmallT130

theorem tailGap : (255/1000 : Rat)*(1005/1000)/(3/4)<35/100 ∧ (65/100 : Rat)*200*48/249-1>11 := by decide +kernel
theorem tailMonotonic : (65/100 : Rat)*200*201>2000+401+40000/49 ∧ (65/100 : Rat)*2000/12-1>15 ∧ (65/100 : Rat)/12>1/2001 := by decide +kernel
theorem prefixGap : (18/625 : Rat)*200/201>1/35 ∧ (48/249 : Rat)*(200/35-101/100)>9/10 := by decide +kernel
theorem smallEntropy : (200*48/249 : Rat)>38 ∧ (4/(200*48/249) : Rat)<11/100 ∧ ((89/100 : Rat)^2/2)*200^2*48/(201*249)>15 := by decide +kernel
theorem rightGap : (200^2*48 : Rat)/(2*401*449)>5 := by decide +kernel
theorem bulkLoss : ((1/1000 : Rat)+1/(1000000*50^2))/(1-1/151)<2/1000 := by decide +kernel
end OddSmallT130
