import Std

/- Exact integer cross-products for the incidence exponent arithmetic.
   These are not a formalization of the geometric or incidence arguments. -/
namespace AxisColour102

theorem fps_exponents : 6 * (3 - 1) = (12 : Nat) ∧
    3 * (6 - 1) = 15 ∧ 3 * 6 - 1 = 17 ∧ 12 + 2 * 15 = 42 := by decide

theorem colour_decay : (2 : Int) * 17 - 3 * 15 = -11 := by decide

theorem strict_global_improvements : (42 : Nat) * 31 < 77 * 17 ∧
    42 * 775 < 1924 * 17 ∧ 42 * 83 < 206 * 17 ∧
    42 * 79 < 196 * 17 ∧ 12 * 17 < 42 * 5 := by decide

theorem support_exponents : (2 : Nat) * 4 * 2 = 5 * 4 - 4 ∧
    (5 * 4 - 6) * 8 = 7 * (5 * 4 - 4) ∧
    4 + 2 * 7 = 9 * 2 ∧ 4 + 2 * (8 - 7) = 3 * 2 := by decide

theorem mixed_exponents : (2 : Nat) * 6 * 13 = 6 * (5 * 6 - 4) ∧
    (5 * 6 - 6) * 13 = 12 * (5 * 6 - 4) ∧ 6 + 2 * 12 = 30 ∧
    30 * 5 < 12 * 13 := by decide

theorem right_angle_exponents : (6 : Nat) * 3 + 5 * 9 = 21 * 3 ∧
    21 < 2 * 11 ∧ 2 * 3 + 5 * 2 = 16 ∧ 16 < 2 * 9 := by decide

theorem one_outlier_family : (5 : Nat) * 5 - 4 = 21 ∧
    2 * 5 = 10 ∧ 5 * 5 - 6 = 19 ∧ 10 + 19 = 29 ∧
    (21 - 10) + (21 - 19) = 13 := by decide

theorem outlier_exponents : (51 : Nat) * 42 * 4 = 56 * 17 * 9 ∧
    4 * (29 * 56 + 19 * 51) < 9 * 21 * 56 ∧
    4 * (6 * 56 + 24 * 51) < 9 * 13 * 56 ∧
    17 * 42 * 3 = 18 * 17 * 7 := by decide

#print axioms fps_exponents
#print axioms colour_decay
#print axioms strict_global_improvements
#print axioms support_exponents
#print axioms mixed_exponents
#print axioms right_angle_exponents
#print axioms one_outlier_family
#print axioms outlier_exponents
end AxisColour102
