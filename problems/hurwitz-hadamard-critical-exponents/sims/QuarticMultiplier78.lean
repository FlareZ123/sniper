import Std
set_option exponentiation.threshold 512

theorem exponent_lower : 16^200 > 9^200 * 4^83 := by decide
theorem exponent_upper : 16^12 < 9^12 * 4^5 := by decide
theorem outer_ratio : 3^283 * 4^200 < 8^283 := by decide
theorem middle_ratio : 4^7 * 3^5 < 9^7 := by decide
theorem endpoint_sum : 3^17 * 1000^12 > 8^17 * 249^12 := by decide
theorem endpoint_z : 25^5 * 1000^24 < 18^5 * 1071^24 := by decide
theorem endpoint_f : 284000 * 1000 < 249 * 1147041 := by decide
theorem slope_bound : 28 * 125 < 83 * 45 := by decide
#print axioms exponent_lower
#print axioms exponent_upper
#print axioms outer_ratio
#print axioms middle_ratio
#print axioms endpoint_sum
#print axioms endpoint_z
#print axioms endpoint_f
#print axioms slope_bound
