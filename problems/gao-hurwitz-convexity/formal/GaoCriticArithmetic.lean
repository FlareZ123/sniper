import Std

-- Integer-cleared exact rational identities, not the analytic theorem.
-- 3/8 - 27/128 - 11/96 = 19/384.
theorem gao_third_margin : (144 : Int) - 81 - 44 = 19 := by decide
-- (1/2 + 3/4 + 1/2 + 1/12)/16 = 11/96 (common denominator 192).
theorem gao_remainder_bound : (6 : Int) + 9 + 6 + 1 = 2 * 11 := by decide
-- 1/4 - 1/8 - 1/24 = 1/12 (common denominator 24).
theorem gao_boundary_positive : (6 : Int) - 3 - 1 = 2 := by decide
-- 1/4 + 1/48 + 1/384 = 35/128 (common denominator 384).
theorem gao_stieltjes_linear : (96 : Int) + 8 + 1 = 3 * 35 := by decide
-- (-1/3+35/128)*(2/3)+13/2304 = -79/2304.
theorem gao_stieltjes_margin : ((-128 : Int) + 105) * 4 + 13 = -79 := by decide
-- 103/216 - (56/81)^2 = -59/52488.
theorem gao_order_three_margin : (103 : Int) * 243 - 56 * 56 * 8 = -59 := by decide
-- 19/2 - 269/27 = -25/54.
theorem gao_order_sixteen_margin : (19 : Int) * 27 - 269 * 2 = -25 := by decide
-- Signs of the strict margins.
theorem gao_margin_signs : (0 : Int) < 19 /\ 0 < (2 : Int) /\ (-79 : Int) < 0 /\ (-59 : Int) < 0 /\ (-25 : Int) < 0 := by decide

#print axioms gao_third_margin
#print axioms gao_remainder_bound
#print axioms gao_boundary_positive
#print axioms gao_stieltjes_linear
#print axioms gao_stieltjes_margin
#print axioms gao_order_three_margin
#print axioms gao_order_sixteen_margin
#print axioms gao_margin_signs
