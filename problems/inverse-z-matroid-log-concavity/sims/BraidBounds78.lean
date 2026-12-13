import Std.Tactic

-- Exact denominator-cleared comparisons used in the large-order character bound.
theorem exp_tail_bound :
    4 * (15*15*2*(45-8) + 8*(15*2*(45-8)) + 8*8*45)
      < 7 * (15*15*2*(45-8)) := by decide
theorem e_bound : 49 * 4 < 11 * 18 := by decide
theorem e_two_tail_bound : 121 * 9 < 10 * 16 * 7 := by decide
theorem exceptional_fixed_bound : 140 * 50 < 8192 := by decide
theorem involution_bound : 112 * 30 < 3432 := by decide
theorem higher_divisor_bound : 144 * 24 * 35 = 3 * 40320 := by decide
theorem total_bound : 3 * (50*30*35) + 4*(30*35) + 4*(50*35) + 12*(50*30)
    < 4*50*30*35 := by decide

#print axioms exp_tail_bound
#print axioms e_bound
#print axioms e_two_tail_bound
#print axioms exceptional_fixed_bound
#print axioms involution_bound
#print axioms higher_divisor_bound
#print axioms total_bound
