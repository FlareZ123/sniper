import Std
namespace RankPairES54

def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => choose n k * (n-k) / (k+1)

def rankSum : Nat → Nat
  | 0 => 0
  | i+1 => rankSum i + (4952-(57+i)^2) * choose (56+i) 56

def logBudget : Nat → Nat
  | 0 => 0
  | j+1 => logBudget j + (j+1)*2^j

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

theorem exactRankSum : rankSum 14 = 3942702009992200 := by decide
theorem rangeCheck : 70^2 < 4952 ∧ 4952 ≤ 71^2 := by decide
theorem exactBudget : 2*(logBudget 12 + 13*(4952-4096)) = 112370 := by decide
theorem originalThreshold : (58-1)^2+1 = 3250 := by decide
theorem strictWitness : 100*((7*112370*choose 4952 58 + 10*rankSum 14 - 1)/(10*rankSum 14)) < 97*choose 3250 58 := by decide

#print axioms exactRankSum
#print axioms rangeCheck
#print axioms exactBudget
#print axioms originalThreshold
#print axioms strictWitness
end RankPairES54
