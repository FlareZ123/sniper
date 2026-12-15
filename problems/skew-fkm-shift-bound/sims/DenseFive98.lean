import Std
namespace DenseFive98

def rhoBound : Rat := 100/289 + 3000/94249 + 2*(30/961)*(3100/3099)
def tauBound : Rat := 1000/6647 + 3000/(94249*90)

def loadBudget (rho tau N : Rat) : Rat :=
  2*(rho + tau/N) + (4/3)*(rho^3 + 3*tau*rho^2/N)

theorem rhoBound_lt_441_1000 : rhoBound < 441/1000 := by decide +kernel
theorem tauBound_lt_one_sixth : tauBound < 1/6 := by decide +kernel
theorem expanded_five_row_budget :
    2*(441/1000) + (4/3)*(441/1000)^3 +
      (2*(1/6) + 4*(1/6)*(441/1000)^2)/(2700000 : Rat) < 1 := by
  decide +kernel
theorem path_load_budget : loadBudget (441/1000) (1/6) 2700000 < 1 := by
  decide +kernel

#print axioms rhoBound_lt_441_1000
#print axioms tauBound_lt_one_sixth
#print axioms expanded_five_row_budget
#print axioms path_load_budget
end DenseFive98
