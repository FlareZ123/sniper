import Lean
namespace WeightedSelector24
def weight (i : Nat) : Nat := (25 - i)^10
def topSum24 : Nat := (List.range 24).foldl (fun s i => s + weight i) 0
def smallTail7 : Nat := (List.range 7).foldl (fun s i => s + (i+1)^10) 0
def minStarScore : Nat := 25^10 + smallTail7
def threshold : Nat := topSum24 / 3 + 1
theorem top24_sum : topSum24 = 267600699270124 := by decide
theorem triple_threshold : 3 * threshold > topSum24 := by
 unfold threshold
 omega
theorem min_star_score : minStarScore = 95367785456325 := by decide
theorem star_subset_weighted_family : minStarScore > threshold := by decide
theorem weights_antitone (i j : Nat) (hij : i <= j) (hj : j <= 25) :
    weight j <= weight i := by
 unfold weight
 have : 25-j <= 25-i := by omega
 exact Nat.pow_le_pow_left this
#print axioms top24_sum
#print axioms triple_threshold
#print axioms min_star_score
#print axioms star_subset_weighted_family
#print axioms weights_antitone
end WeightedSelector24
