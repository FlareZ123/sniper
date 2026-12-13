import Lean

namespace ParityLinearLower50

theorem psi_lower : (100 : Nat)*24999^2 >= 98*25000^2 := by decide
theorem first_derivative : (4 : Nat)+50000 < 62500 := by decide
theorem second_derivative : (500 : Nat)+4+50000 < 51000 := by decide
theorem collision_second : (94 : Nat)*100 > 23*400 := by decide
theorem tail_first : (1 : Nat)*50+1 < 2*50 := by decide
theorem tail_second : (3 : Nat)*50^2+6*50+2 < 6*50^2 := by decide
theorem total_margin : (520 : Nat)+30+400+100 < 49*23 := by decide

#print axioms psi_lower
#print axioms first_derivative
#print axioms second_derivative
#print axioms collision_second
#print axioms tail_first
#print axioms tail_second
#print axioms total_margin
end ParityLinearLower50
