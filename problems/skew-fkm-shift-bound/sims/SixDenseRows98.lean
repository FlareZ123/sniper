import Std
namespace SixDenseRows98

def rhoBound : Rat := 100/289 + 4*(6000/368449)
def tauBound : Rat := 1000/6647 + 4*(6000/(368449*90))
def sinhUpper : Rat := 5/6 + (5/6)^3/(6*(1-(5/6)^2/20))
def coshUpper : Rat := 1 + (5/6)^2/(2*(1-(5/6)^2/12))

theorem rhoBound_lt_five_twelfths : rhoBound < 5/12 := by decide +kernel
theorem tauBound_lt_one_sixth : tauBound < 1/6 := by decide +kernel
theorem sinh_upper_lt_one : sinhUpper < 1 := by decide +kernel
theorem analytic_budget_lt_one :
    sinhUpper + (2*(1/6 : Rat))/(1296000000 : Rat)*coshUpper < 1 := by
  decide +kernel

#print axioms rhoBound_lt_five_twelfths
#print axioms tauBound_lt_one_sixth
#print axioms sinh_upper_lt_one
#print axioms analytic_budget_lt_one
end SixDenseRows98
