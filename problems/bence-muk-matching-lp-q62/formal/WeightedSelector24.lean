import Lean
namespace WeightedSelector24
def weight (i : Nat) : Nat := 25 - i
def topSum (m : Nat) : Nat := (List.range m).foldl (fun s i => s + weight i) 0
theorem top16_sum : topSum 16 = 280 := by decide
theorem top24_sum : topSum 24 = 324 := by decide
theorem two_family_threshold : 2 * 141 > topSum 16 := by decide
theorem three_family_threshold : 3 * 109 > topSum 24 := by decide
theorem nested_thresholds : 109 < 141 := by decide
theorem weights_antitone (i j : Nat) (hij : i <= j) (hj : j <= 25) : weight j <= weight i := by
 unfold weight
 omega
#print axioms top16_sum
#print axioms top24_sum
#print axioms two_family_threshold
#print axioms three_family_threshold
#print axioms weights_antitone
end WeightedSelector24
