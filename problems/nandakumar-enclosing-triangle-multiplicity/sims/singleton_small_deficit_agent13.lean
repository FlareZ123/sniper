namespace NandakumarSmallDeficitAgent13

-- f(1/8) = 23/72 < 47/128.
theorem f_one_eighth_below_cutoff : 23 * 128 < 47 * 72 := by decide

-- f(3/20) = 171/460 > 47/128, with exact cross-difference 268.
theorem f_three_twentieth_above_cutoff : 171 * 128 > 47 * 460 := by decide
theorem f_three_twentieth_difference : 171 * 128 - 47 * 460 = 67 * 4 := by decide

-- The endpoint root satisfies sqrt(89505) < 305, hence
-- (337 - sqrt(89505))/256 > 1/8.
theorem endpoint_radical_square_bound : 89505 < 305 * 305 := by decide
theorem endpoint_root_numerator_gap : 337 - 305 = 32 := by decide

-- The corrected lower-envelope coefficient strictly exceeds 10/29.
theorem lower_coefficient_cross_product : 2595575 * 29 > 10 * 7312896 := by decide
theorem lower_coefficient_difference_numerator :
    2595575 * 29 - 10 * 7312896 = 2142715 := by decide
theorem lower_coefficient_difference_denominator :
    7312896 * 29 = 212073984 := by decide

-- For 0 < m <= 1/4, (40/29)m^4 <= (10/29)m^3 reduces to 40m <= 10.
theorem boundary_power_reduction_at_endpoint : 40 * 1 <= 10 * 4 := by decide

end NandakumarSmallDeficitAgent13
