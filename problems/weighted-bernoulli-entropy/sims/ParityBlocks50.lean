import Lean

namespace ParityBlocks50

theorem cubic_squares (z : Int) :
  40 * (144 - 60*z + 4*z^2 + z^3) =
  40*z*(z-3)^2 + (20*(z-3)-9)^2 + 999 := by
  grind only

theorem quadratic_squares (z : Int) :
  4*(12-3*z+z^2) = (2*z-3)^2+39 := by
  grind only

theorem coefficient_two (m : Int) :
  (m-1)*(m+1)-(m-1)^2 = 2*(m-1) := by
  grind only
theorem coefficient_three (m : Int) :
  (m-1)*(m-2)*(m+1)-(m-1)^3 = (m-1)*(m-3) := by
  grind only

theorem radical_bound : (101 : Nat) < 11^2 := by decide
theorem second_derivative_bound : (4 : Nat)*(11+101)*20 < 10000 := by decide
theorem block_first_bound : (10000 : Nat) < 51*2*99 := by decide
theorem block_second_bound : -(985 : Int)*10 + 51^2 < -7000 := by decide
theorem final_negative : (500 : Int) + 2*51*33 - 7000 < 0 := by decide

#print axioms cubic_squares
#print axioms quadratic_squares
#print axioms coefficient_two
#print axioms coefficient_three
#print axioms radical_bound
#print axioms second_derivative_bound
#print axioms block_first_bound
#print axioms block_second_bound
#print axioms final_negative
end ParityBlocks50
