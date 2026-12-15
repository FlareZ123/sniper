import Std
namespace DenseFive98

def rhoBound : Rat := 100/289 + 90/1999
def tauBound : Rat := 1000/6647

def loadBudget (rho tau N : Rat) : Rat :=
  2*(rho + tau/N) + (4/3)*(rho^3 + 3*tau*rho^2/N)

theorem rhoBound_lt_two_fifths : rhoBound < 2/5 := by decide +kernel
theorem tauBound_lt_one_sixth : tauBound < 1/6 := by decide +kernel
theorem expanded_five_row_budget :
    2*(2/5) + (4/3)*(2/5)^3 +
      (2*(1/6) + 4*(1/6)*(2/5)^2)/(800000000000 : Rat) < 1 := by
  decide +kernel
theorem path_load_budget :
    loadBudget rhoBound tauBound 800000000000 < 1 := by
  decide +kernel

#print axioms rhoBound_lt_two_fifths
#print axioms tauBound_lt_one_sixth
#print axioms expanded_five_row_budget
#print axioms path_load_budget
end DenseFive98
