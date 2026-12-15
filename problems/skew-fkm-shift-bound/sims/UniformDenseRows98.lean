import Std
namespace UniformDenseRows98
def riseBound : Rat :=
  (101:Rat)/100*(102/100)*(103/100)*(104/100)*(105/100)*(106/100)*
  (107/100)*(108/100)*(109/100)*(110/100)*(111/100)*(112/100)*(113/100)
def rhoBound : Rat := 100/289 + 13/150
def tauBound : Rat := 1000/6647 + 13/13500
def sinhUpper : Rat := 7/8 + (7/8)^3/(6*(1-(7/8)^2/20))
def coshUpper : Rat := 1 + (7/8)^2/(2*(1-(7/8)^2/12))
theorem riseBound_lt_five_halves : riseBound < 5/2 := by decide +kernel
theorem boundary_merge_lt_quarter : (7 : Rat)/30 < 1/4 := by decide +kernel
theorem one_sided_ratio_lt_one : (80864 : Rat)/84375 < 1 := by decide +kernel
theorem two_sided_edge_at_40 : (6300 : Rat)*45 < 40^4 := by decide +kernel
theorem two_sided_edge_at_110 : (240240 : Rat)*115 < 110^4 := by decide +kernel
theorem rounding_lt_one_ninetieth : (3 : Rat)/290 < 1/90 := by decide +kernel
theorem rhoBound_lt_seven_sixteenths : rhoBound < 7/16 := by decide +kernel
theorem tauBound_lt_one_sixth : tauBound < 1/6 := by decide +kernel
theorem sinh_upper_lt_one : sinhUpper < 1 := by decide +kernel
theorem analytic_budget_lt_one : sinhUpper + (1/45000 : Rat)*coshUpper < 1 := by decide +kernel
#print axioms riseBound_lt_five_halves
#print axioms boundary_merge_lt_quarter
#print axioms one_sided_ratio_lt_one
#print axioms two_sided_edge_at_40
#print axioms two_sided_edge_at_110
#print axioms rounding_lt_one_ninetieth
#print axioms rhoBound_lt_seven_sixteenths
#print axioms tauBound_lt_one_sixth
#print axioms sinh_upper_lt_one
#print axioms analytic_budget_lt_one
end UniformDenseRows98
