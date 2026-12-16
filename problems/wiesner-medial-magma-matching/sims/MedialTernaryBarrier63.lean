import Std
open Lean.Grind

theorem ternary_line_crossing : (2 : Rat) * (1/2)^2 = 1 - 1/2 := by decide +kernel
theorem ternary_crossing_above_two_fifths : (2 : Rat) * (2/5)^2 < (7/10) * (1-2/5) := by decide +kernel
theorem ternary_log_derivative_margin : (0 : Rat) < 40/21 - 27/50 - 1 := by decide +kernel
theorem ternary_unrestricted_c_lower : (707 : Rat)^2 * 2 < 1000^2 := by decide +kernel
theorem ternary_unrestricted_crossing_lower : (2 : Rat) * (44351/100000)^2 < (707/1000) * (1-44351/100000) := by decide +kernel
theorem ternary_unrestricted_margin : (23934/10000 : Rat) < 2+2*(44351/100000)^2 := by decide +kernel
theorem ternary_cubic_bound_identity (p : Rat) :
    4/27 - p^2*(1-p) = (p-2/3)^2*(p+1/3) := by grind
theorem ternary_derivative_bound_identity (p : Rat) :
    3*p^2-2*p+1/3 = 3*(p-1/3)^2 := by grind

#print axioms ternary_line_crossing
#print axioms ternary_crossing_above_two_fifths
#print axioms ternary_log_derivative_margin
#print axioms ternary_unrestricted_c_lower
#print axioms ternary_unrestricted_crossing_lower
#print axioms ternary_unrestricted_margin
#print axioms ternary_cubic_bound_identity
#print axioms ternary_derivative_bound_identity
