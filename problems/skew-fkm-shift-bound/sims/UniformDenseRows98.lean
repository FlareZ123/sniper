import Std
namespace UniformDenseRows98
def riseBound : Rat := 20661175893424445379/9765625000000000000
def rhoBound : Rat := 100/289 + 3/35
def tauBound : Rat := 1000/6647 + 1/1050
def sinhUpper : Rat := 7/8 + (7/8)^3/(6*(1-(7/8)^2/20))
def coshUpper : Rat := 1 + (7/8)^2/(2*(1-(7/8)^2/12))
theorem riseBound_lt_seventeen_eighths : riseBound < 17/8 := by decide +kernel
theorem boundary_merge_lt_quarter : (17 : Rat)/80 < 1/4 := by decide +kernel
theorem one_sided_ratio_lt_one : (1088 : Rat)/1125 < 1 := by decide +kernel
theorem two_sided_edge_at_30 : (14586 : Rat)/30^4 < 1/35 := by decide +kernel
theorem rounding_lt_one_ninetieth : (3 : Rat)/290 < 1/90 := by decide +kernel
theorem rhoBound_lt_seven_sixteenths : rhoBound < 7/16 := by decide +kernel
theorem tauBound_lt_one_sixth : tauBound < 1/6 := by decide +kernel
theorem sinh_upper_lt_one : sinhUpper < 1 := by decide +kernel
theorem analytic_budget_lt_one : sinhUpper + (1/9000 : Rat)*coshUpper < 1 := by decide +kernel
#print axioms riseBound_lt_seventeen_eighths
#print axioms boundary_merge_lt_quarter
#print axioms one_sided_ratio_lt_one
#print axioms two_sided_edge_at_30
#print axioms rounding_lt_one_ninetieth
#print axioms rhoBound_lt_seven_sixteenths
#print axioms tauBound_lt_one_sixth
#print axioms sinh_upper_lt_one
#print axioms analytic_budget_lt_one
end UniformDenseRows98
