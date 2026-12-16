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

#print axioms r11_line_multiplicities
#print axioms r11_aggregate_weights
#print axioms double_normal_bound_table

end ZeroPencilAggregateWeights14
