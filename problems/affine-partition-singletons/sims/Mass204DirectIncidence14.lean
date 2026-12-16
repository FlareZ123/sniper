import Std

namespace Mass204DirectIncidence14

def quotientDirectionClasses : List (List Nat) :=
  [[1, 1, 1, 1, 2], [1, 1], [1, 1], [1, 1]]

def quotientLineMultiplicities : List Nat := quotientDirectionClasses.flatten

def aggregateNormalWeights : List Nat := quotientDirectionClasses.map List.sum

theorem r11_line_count : quotientLineMultiplicities.length = 11 := by decide

theorem r11_multiplicity_profile :
    quotientLineMultiplicities.count 1 = 10 ∧
    quotientLineMultiplicities.count 2 = 1 ∧
    quotientLineMultiplicities.sum = 12 := by decide

theorem r11_class_cap : quotientDirectionClasses.map List.length = [5, 2, 2, 2] := by
  decide

theorem aggregate_weights_not_in_unit_double_set :
    aggregateNormalWeights = [6, 2, 2, 2] := by decide

theorem three_directions_have_aggregate_weight_two :
    (aggregateNormalWeights.filter (fun w => w == 2)).length = 3 := by decide

theorem e9_scalar_bounds :
    150 * 19 <= 2958 ∧ 2958 < 150 * 20 ∧
    27 * 18 < 497 ∧ 497 <= 27 * 19 ∧
    19 * 18 - (19 * 18 / 2) = 171 ∧
    3 * 2 < 58 := by decide

theorem e6_unique (x : Int) (lo : x >= -513) (hi : x <= -497)
    (h : Exists fun k : Int => x = -735 + 34 * k) : x = -497 := by
  rcases h with ⟨k, hk⟩
  omega

#print axioms r11_multiplicity_profile
#print axioms aggregate_weights_not_in_unit_double_set
#print axioms e9_scalar_bounds
#print axioms e6_unique

end Mass204DirectIncidence14
