import Std

theorem mass_identity (n : Int) :
  5*n*(n+3)+n*(n-1)*(n+9)+n*(n-1)*(n-2) = 2*n*(n+1)*(n+4) := by grind

theorem delta47 : (100000 : Int)*60*46-44667*(4*47*47+76*47-48)-1411*(36*47-72)+4922*24*47*50 = -769140 := by decide

theorem tail_delta (n : Int) :
  20*60*(n-1)-9*(4*n*n+76*n-48)+24*n*(n+3) = -12*(n*n-49*n+64) := by grind

theorem tail_quadratic (k : Int) :
  (k+48)*(k+48)-49*(k+48)+64 = k*k+47*k+16 := by grind

theorem radial_cost (r : Rat) :
  4*r+3*(r+4)-3*r = 4*(r+3) := by grind

theorem factorized_budget_12 : (12 : Nat)*14+4*11 ≤ 16*14 := by decide

#print axioms mass_identity
#print axioms delta47
#print axioms tail_delta
#print axioms tail_quadratic
#print axioms radial_cost
#print axioms factorized_budget_12
