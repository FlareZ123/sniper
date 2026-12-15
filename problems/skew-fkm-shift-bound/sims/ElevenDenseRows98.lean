import Std
namespace ElevenDenseRows98
def riseBound : Rat := 2417359996890657/1562500000000000
def rhoBound : Rat := 100/289 + 9*(10000/1014049)
def tauBound : Rat := 1000/6647 + 9*(10000/(1014049*90))
def sinhUpper : Rat := 7/8 + (7/8)^3/(6*(1-(7/8)^2/20))
def coshUpper : Rat := 1 + (7/8)^2/(2*(1-(7/8)^2/12))
theorem riseBound_lt_eight_fifths : riseBound < 8/5 := by decide +kernel
theorem boundary_merge_lt_one_fifth : (16 : Rat)/100 < 1/5 := by decide +kernel
theorem singleton_case_edge_bound : (64 : Rat)/10000 < 100/10404 := by decide +kernel
theorem one_sided_edge_bound : (16 : Rat)/10000 < 100/10404 := by decide +kernel
theorem two_sided_edge_bound : (16128 : Rat)/1000000000 < 100/10404 := by decide +kernel
theorem rhoBound_lt_seven_sixteenths : rhoBound < 7/16 := by decide +kernel
theorem tauBound_lt_one_sixth : tauBound < 1/6 := by decide +kernel
theorem sinh_upper_lt_one : sinhUpper < 1 := by decide +kernel
theorem analytic_budget_lt_one :
    sinhUpper + (2*(1/6 : Rat))/(100000000000000000000 : Rat)*coshUpper < 1 := by
  decide +kernel
#print axioms riseBound_lt_eight_fifths
#print axioms boundary_merge_lt_one_fifth
#print axioms singleton_case_edge_bound
#print axioms one_sided_edge_bound
#print axioms two_sided_edge_bound
#print axioms rhoBound_lt_seven_sixteenths
#print axioms tauBound_lt_one_sixth
#print axioms sinh_upper_lt_one
#print axioms analytic_budget_lt_one
end ElevenDenseRows98
