import Std
namespace PhaseCovarianceAutocorrelationAgent9

def phaseRatio (b : Rat) : Rat :=
    (720 / (15 / (b*(b+2)*(b+4)))) /
      ((3+12/b) * (24 / (3 / (b*(b+2)))))

theorem real_ratio : phaseRatio 1 = 2 := by grind [phaseRatio]
theorem complex_ratio : phaseRatio 2 = 4 := by grind [phaseRatio]
theorem quaternion_ratio : phaseRatio 4 = 8 := by grind [phaseRatio]

theorem complex_order21 : (10:Rat)*(1+1/(10/11)) / 21 = 1 := by grind [phaseRatio]

theorem cos_bound_polynomial : (8:Rat)*(10/11)^3-4*(10/11)^2-4*(10/11)+1 = 91/1331 := by grind [phaseRatio]

theorem chebyshev7_factor (t : Rat) :
    64*t^7-112*t^5+56*t^3-7*t+1 = (t+1)*(8*t^3-4*t^2-4*t+1)^2 := by grind

theorem cubic_difference (t s : Rat) :
    (8*t^3-4*t^2-4*t+1)-(8*s^3-4*s^2-4*s+1) =
      (t-s)*(8*(t^2+t*s+s^2)-4*(t+s)-4) := by grind

#print axioms real_ratio
#print axioms complex_ratio
#print axioms quaternion_ratio
#print axioms complex_order21
#print axioms cos_bound_polynomial
#print axioms chebyshev7_factor
#print axioms cubic_difference
end PhaseCovarianceAutocorrelationAgent9
