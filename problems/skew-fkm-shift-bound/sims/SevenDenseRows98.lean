import Std
namespace SevenDenseRows98
def rhoBound : Rat := 100/289 + 5*(6000/368449)
def tauBound : Rat := 1000/6647 + 5*(6000/(368449*90))
def sinhUpper : Rat := 6/7 + (6/7)^3/(6*(1-(6/7)^2/20))
def coshUpper : Rat := 1 + (6/7)^2/(2*(1-(6/7)^2/12))
theorem rhoBound_lt_three_sevenths : rhoBound < 3/7 := by decide +kernel
theorem tauBound_lt_one_sixth : tauBound < 1/6 := by decide +kernel
theorem sinh_upper_lt_one : sinhUpper < 1 := by decide +kernel
theorem analytic_budget_lt_one :
    sinhUpper + (2*(1/6 : Rat))/(77760000000 : Rat)*coshUpper < 1 := by
  decide +kernel
#print axioms rhoBound_lt_three_sevenths
#print axioms tauBound_lt_one_sixth
#print axioms sinh_upper_lt_one
#print axioms analytic_budget_lt_one
end SevenDenseRows98
