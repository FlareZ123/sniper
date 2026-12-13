import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
def binom (n k : Nat) : Nat :=
  (List.range k).foldl (fun c j => c * (n-j) / (j+1)) 1
def B (m : Nat) : Nat := 2 * binom (m-1) (m/4-1)
def D (m : Nat) : Nat := binom m (m/2)
theorem powerParameters : 100 = 4*5^2 ∧ 500 = 4*5^3 ∧ 500 = 5*100 := by decide
theorem ambientDimension : 500 * (500-1) / 2 = 124750 := by decide
theorem binomialDensity : 252941 * B 100 * (D 500 + B 500 * D 100) < D 100 * D 500 := by decide
theorem coverExceedsDimension : 124750+1 < 252942 := by decide
theorem entropyScalar : (2:Nat)^19 < 3^12 := by decide
theorem tetraRadiusSquared : 9*(9-1) = 8*9 := by decide
#print axioms powerParameters
#print axioms ambientDimension
#print axioms binomialDensity
#print axioms coverExceedsDimension
#print axioms entropyScalar
#print axioms tetraRadiusSquared
