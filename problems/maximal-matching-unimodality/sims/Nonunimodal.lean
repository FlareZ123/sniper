import Std

/-! Arithmetic certificate for the join of an independent 246-set
and 124 disjoint edges. The combinatorial coefficient formulas are
proved in the accompanying manuscript; this file checks the exact
integer-scaled coefficients for sizes 244, 245 and 246. -/

def binom (n k : Nat) : Nat :=
  match k with
  | 0 => 1
  | k+1 => binom n k * (n-k) / (k+1)

def scaledHigh (b : Nat) : Nat := 3240 * binom b 2
def scaledValley (b : Nat) : Nat := 30 * binom b 3
def scaledLow (b : Nat) : Nat := binom b 4

theorem exactWitness :
  scaledLow 124 = 9381251 ∧ scaledValley 124 = 9303720 ∧
  scaledHigh 124 = 24708240 := by decide

theorem strictValley :
  scaledValley 124 < scaledLow 124 ∧
  scaledValley 124 < scaledHigh 124 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem fullInterval :
  (List.range 202).all (fun i =>
    scaledValley (124+i) < scaledLow (124+i) &&
    scaledValley (124+i) < scaledHigh (124+i)) = true := by decide

#print axioms exactWitness
#print axioms strictValley
#print axioms fullInterval
