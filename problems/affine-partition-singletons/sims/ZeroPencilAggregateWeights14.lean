import Std

namespace ZeroPencilAggregateWeights14

def r12Example : List Nat := [4, 4, 4]
def r11Example : List Nat := [6, 2, 2, 2]
def r11LineClasses : List (List Nat) :=
  [[1, 1, 1, 1, 2], [1, 1], [1, 1], [1, 1]]

def p2 (weights : List Nat) : Nat :=
  (weights.filter (fun w => w == 2)).length

theorem r12_profile : r12Example.sum = 12 ∧ r12Example.length = 3 ∧
    r12Example.all (fun w => w <= 5) = true ∧ p2 r12Example = 0 := by decide

theorem r11_profile : r11Example.sum = 12 ∧ r11Example.length = 4 ∧
    r11Example.all (fun w => w <= 6) = true ∧ p2 r11Example = 3 := by decide

theorem r11_line_multiplicities :
    r11LineClasses.flatten.length = 11 ∧
    r11LineClasses.flatten.count 1 = 10 ∧
    r11LineClasses.flatten.count 2 = 1 ∧
    r11LineClasses.map List.length = [5, 2, 2, 2] := by decide

theorem r11_aggregate_weights : r11LineClasses.map List.sum = r11Example := by decide

theorem p2_local_extrema :
    p2 [4, 4, 4] = 0 ∧
    p2 [2, 2, 2, 2, 2, 2] = 6 := by decide

theorem r12_qmax_witness : 5^2 + 5^2 + 2^2 = 54 := by decide
theorem r11_qmax_witness : 6^2 + 5^2 + 1^2 = 62 := by decide
theorem zero_pencil_e6_lower : 72 - 62 = 10 := by decide

def doubleNormalBound (e : Nat) : Nat :=
  min ((295 - 18 * e) / (12 - e)) (53 - 4 * e)

theorem double_normal_bound_table :
    (List.range 9).map doubleNormalBound = [24, 25, 25, 26, 27, 29, 29, 25, 21] := by
  decide

theorem t_one_p2_upper : min (29 / 2) ((108 - 29) / 4) = 14 := by decide
theorem t_two_p2_upper : min (46 / 2) ((108 - 46) / 4) = 15 := by decide
theorem t_three_p2_upper : min (63 / 2) ((108 - 63) / 4) = 11 := by decide
theorem t_four_p2_upper : min (80 / 2) ((108 - 80) / 4) = 7 := by decide
theorem t_five_p2_upper : min (97 / 2) ((108 - 97) / 4) = 2 := by decide

theorem e6_forces_e_le_five_at_e6 : 18 * (1186 - 187 * 6) < 10 * (295 - 18 * 6) := by decide
theorem e6_forces_e_le_five_at_e7 : 18 * (1186 - 187 * 7) < 10 * (295 - 18 * 7) := by decide
theorem e6_forces_e_le_five_at_e8 : 18 * (1186 - 187 * 8) < 10 * (295 - 18 * 8) := by decide
theorem e_bound_integer_cutoff : 1593 * 5 <= 9199 ∧ 9199 < 1593 * 6 := by decide
theorem e5_unconditional_s_cutoff :
    1593 * 5 + 153 * 8 <= 9199 ∧ 9199 < 1593 * 5 + 153 * 10 := by decide

-- These scalar checks are conditional on the separate premise D <= S/2.
theorem conditional_refined_e6_s_bound_e6 : 891 - 169 * 6 < 0 := by decide
theorem conditional_refined_e6_s_bound_e5 : 13 * 2 <= 891 - 169 * 5 ∧
    13 * 4 > 891 - 169 * 5 := by decide

theorem global_extension_union_bound_r12 : 289 * 12^6 < 720 * 17^6 := by decide
theorem global_extension_union_bound_r11 : 170 * 10^4 < 24 * 17^4 := by decide

#print axioms r11_line_multiplicities
#print axioms r11_aggregate_weights
#print axioms double_normal_bound_table
#print axioms zero_pencil_e6_lower
#print axioms e_bound_integer_cutoff
#print axioms e5_unconditional_s_cutoff
#print axioms conditional_refined_e6_s_bound_e5
#print axioms global_extension_union_bound_r12
#print axioms global_extension_union_bound_r11

end ZeroPencilAggregateWeights14
