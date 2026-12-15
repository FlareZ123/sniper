import Lean
import Std
namespace OffCenter24
-- Exact scalar thresholds in the half-square cap discretization.
theorem threshold : (1:Rat)/100+1/(2*256)+1/(16*64) = 331/25600 := by grind

theorem count_bound : (135401:Rat)/393216 < 69/200 := by grind

theorem optimum_gap : (69:Rat)/200 < (207519:Rat)/(100000*6) := by grind

-- At least one cap of H has small area. The chosen cap is enlarged by
-- at most the three discretization errors; its complementary cap is irrelevant.
theorem cap_enclosure (a b c d : Rat) (ha : a ≤ 1/100)
    (hb : b ≤ a+1/(4*256)) (hc : c ≤ b+1/(4*256))
    (hd : d ≤ c+1/(16*64)) : d ≤ 331/25600 := by grind

#print axioms threshold
#print axioms count_bound
#print axioms optimum_gap
#print axioms cap_enclosure
end OffCenter24
