import Lean
namespace WeightedSelector24
def weight9 (i : Nat) : Nat := (25 - i)^9
def weight10 (i : Nat) : Nat := (25 - i)^10
def topSum24_9 : Nat := (List.range 24).foldl (fun s i => s + weight9 i) 0
def topSum24_10 : Nat := (List.range 24).foldl (fun s i => s + weight10 i) 0
def smallTail7_10 : Nat := (List.range 7).foldl (fun s i => s + (i+1)^10) 0
def minStarScore10 : Nat := 25^10 + smallTail7_10
def threshold9 : Nat := topSum24_9 / 3 + 1
def threshold10 : Nat := topSum24_10 / 3 + 1
theorem top24_sum9 : topSum24_9 = 11558362011624 := by decide
theorem top24_sum10 : topSum24_10 = 267600699270124 := by decide
theorem triple_threshold9 : 3 * threshold9 > topSum24_9 := by
 unfold threshold9
 rw [top24_sum9]
 decide
theorem triple_threshold10 : 3 * threshold10 > topSum24_10 := by
 unfold threshold10
 rw [top24_sum10]
 decide
theorem min_star_score10 : minStarScore10 = 95367785456325 := by decide
theorem star_subset_weighted_family10 : minStarScore10 > threshold10 := by decide
theorem weights9_antitone (i j : Nat) (hij : i <= j) (hj : j <= 25) :
    weight9 j <= weight9 i := by
 unfold weight9
 have hbase : 25-j <= 25-i := by omega
 exact Nat.pow_le_pow_left hbase 9
theorem weights10_antitone (i j : Nat) (hij : i <= j) (hj : j <= 25) :
    weight10 j <= weight10 i := by
 unfold weight10
 have hbase : 25-j <= 25-i := by omega
 exact Nat.pow_le_pow_left hbase 10
#print axioms top24_sum9
#print axioms top24_sum10
#print axioms triple_threshold9
#print axioms triple_threshold10
#print axioms min_star_score10
#print axioms star_subset_weighted_family10
#print axioms weights9_antitone
#print axioms weights10_antitone
end WeightedSelector24
