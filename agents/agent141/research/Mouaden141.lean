import Std

-- Exact scalar coefficient checks; not a formalization of the analytic asymptotics.
namespace Mouaden141

def firstMass : Rat := 1 - 4 + 7 - 43/3 + 13/12 + 37/6

def firstMoment : Rat := 4 - 12 + 14 - 43/3 + 13/12 + 37/12

theorem mass_constant : firstMass = -37/12 := by unfold firstMass; grind

theorem moment_constant : firstMoment = -25/6 := by unfold firstMoment; grind

theorem tail_square_constant : (225 : Rat)/24 - 13 = -29/8 := by grind

theorem large_degree_constant : (35 : Rat)/2 + 3*(29/8) - 2 = 211/8 := by grind

theorem large_time_constant : (5 : Rat)/2 - 3*(29/8) = -67/8 := by grind

theorem small_degree_constant : (4 : Rat) - 16 = -12 := by grind

-- Multiplication of formal truncated series through degree two.
theorem inverse_series (m m2 : Rat) :
  (m - 1)^2 - (m2 - 2*m - 3) = m^2 + 4 - m2 := by grind

-- The coefficient of the order 1/t term in the small-a localization.
theorem small_time_coeff (m : Rat) : 15 + 2*m + (1 - m) = 16 + m := by grind

end Mouaden141

#print axioms Mouaden141.mass_constant
#print axioms Mouaden141.moment_constant
#print axioms Mouaden141.tail_square_constant
#print axioms Mouaden141.large_degree_constant
#print axioms Mouaden141.large_time_constant
#print axioms Mouaden141.small_degree_constant
#print axioms Mouaden141.inverse_series
#print axioms Mouaden141.small_time_coeff
