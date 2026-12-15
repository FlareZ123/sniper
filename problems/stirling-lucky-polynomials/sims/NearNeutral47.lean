import Std
set_option warningAsError true
namespace NearNeutral47

theorem rank_weight_bound : (100 : Rat) / 99 * (25 / 19) < 4 / 3 := by grind
theorem negative_coalescence_margin : (99 : Rat) / 100 * (3 / 4) * (5 / 2) > 3 / 2 := by grind
theorem positive_coalescence_margin : (99 : Rat) / 100 * (5 / 2) > 3 / 2 := by grind
theorem same_max_arithmetic (m : Nat) (hm : 2 ≤ m) :
    10 * (m + 1) ≤ 6 * (2 * m + 1) := by omega
theorem success_probability : (1 : Rat) / 2^20 < (2/3)^2 * (3/1280) * (3/2560) := by grind
theorem fair_density : (1 : Rat) / 2^30 ≤ ((1 : Rat) / 2^20) / 640 := by grind
theorem fair_exponent : (1 : Rat) / 2^32 ≤ ((1 : Rat) / 2^20) / 2560 := by grind
theorem variance_bounds : (1 : Rat) / 16 ≤ 3 * (56/81) - 2 ∧
    3 * ((56/81 : Rat) + 1/540) - 2 ≤ 1/8 := by grind
theorem discrepancy_tail : (3 : Rat) / 4 < (7/8)^2 := by grind

#print axioms rank_weight_bound
#print axioms negative_coalescence_margin
#print axioms positive_coalescence_margin
#print axioms same_max_arithmetic
#print axioms success_probability
#print axioms fair_density
#print axioms fair_exponent
#print axioms variance_bounds
#print axioms discrepancy_tail
end NearNeutral47
