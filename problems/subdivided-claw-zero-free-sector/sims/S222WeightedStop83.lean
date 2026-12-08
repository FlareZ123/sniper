import Std
namespace S222WeightedStop83
-- Exact cross-multiplied arithmetic with alpha = 37/40.
theorem cone_lower : 37 * 24 * 32 < 40 * 23 * 31 := by decide
theorem small_amgm : 50653 * 65536000000 > 301682161 * 10240000 := by decide
theorem large_amgm : 50653 * 256000000 > 301682161 * 40000 := by decide
theorem singleton_cs4 : 6585 < 5 * 1369 := by decide
theorem singleton_cs2 : 2 * 3385 < 5 * 1369 := by decide
theorem high_charge : 8 * 5094049 > 9 * 4096000 := by decide
theorem first_harmonic : 13 * 1369 > 10 * 1600 := by decide
theorem second_harmonic : 4 * 50653 > 4569 * 40 := by decide
theorem reset_charge : 17 * 37 > 15 * 40 := by decide
theorem corridor_charge : 7 * 37 > 6 * 40 := by decide
theorem low_charge : 4 * 37 > 3 * 40 := by decide
theorem empty_charge : 4 * 37 > 3 * 40 := by decide
theorem gauge_budget : 3 + 5 * 18 < 94 := by decide
theorem induction_cone : 4 * (94 + 3 + 2) < 400 := by decide
theorem root_angle : 2 * (3 * (1 + 2 * (1 + 97))) < 3 * 400 := by decide
#print axioms cone_lower
#print axioms small_amgm
#print axioms large_amgm
#print axioms singleton_cs4
#print axioms singleton_cs2
#print axioms high_charge
#print axioms first_harmonic
#print axioms second_harmonic
#print axioms reset_charge
#print axioms corridor_charge
#print axioms low_charge
#print axioms empty_charge
#print axioms gauge_budget
#print axioms induction_cone
#print axioms root_angle
end S222WeightedStop83
