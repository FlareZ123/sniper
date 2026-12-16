import Std
namespace StrongES54

def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => choose n k * (n-k) / (k+1)

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

def batchSize (n l k : Nat) : Nat := (choose n k + choose l k - 1) / choose l k

-- Exactly the numerical witness used in the proof (no floating-point arithmetic).
theorem exactWitness : 10 * (332697 * batchSize 11882 110 88) < 9 * choose 7570 88 := by decide

theorem threshold : (110-1)^2+1 = 11882 := by decide

theorem originalThreshold : (88-1)^2+1 = 7570 := by decide

theorem enoughBatches : 332697 = 2*11882*14+1 := by decide

theorem enoughBits : 11882 ≤ 2^14 := by decide

#print axioms exactWitness
#print axioms threshold
#print axioms originalThreshold
#print axioms enoughBatches
#print axioms enoughBits
end StrongES54
