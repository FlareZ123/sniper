import Std

-- The two radial facet identities and rational angular relaxation constants.
theorem radial_opposite (a b c d : Int) :
  a*a+b*b+c*c+d*d-2*(a*c+b*d) = (a-c)^2+(b-d)^2 := by grind

theorem radial_adjacent (a b c d : Int) :
  a*a+b*b+c*c+d*d+2*(a*c+b*d)-2*((a+c)*(b+d)) = (a+c-b-d)^2 := by grind

theorem angular_sum_square (c d : Int) :
  2*(c*c+d*d)-(c+d)^2 = (c-d)^2 := by grind

theorem spectral_relaxation : (2:Int)*3^2 > 4^2 := by decide

#print axioms radial_opposite
#print axioms radial_adjacent
#print axioms angular_sum_square
#print axioms spectral_relaxation
