import Std

/- Exact scalar guards for the uniform-in-gcd analytic proof. No claims
   about differential equations or Jacobi zeros are formalized here. -/
-- Positive rational denominators cleared explicitly.
theorem initialAmplitudeLower : (9*(166^2+197^2) : Nat) > 16*192^2 := by decide
theorem initialAmplitudeUpper : (13*36 : Nat) < 121*4 := by decide
theorem cutoffTail : (36 : Nat) > 35 := by decide
theorem cutoffPotential : (8 : Nat)^6 > 16*5^6 := by decide
theorem tangentNorm : (9 : Nat)^2 > 5*4^2 := by decide
theorem globalConstant : (22*8*9 : Nat) < 27*3*5*4 := by decide
theorem tensorBoundConstant : (27 : Nat)^2 < 8*10^2 := by decide
theorem sampleIntegral : (27+8 : Nat) < 36 := by decide
theorem samplePhase : (40 : Nat) < 9*3^2 := by decide
theorem sampleSin : (2*7^2 : Nat) < 10^2 := by decide
theorem largestPartConstant : (11*25*3 : Nat) < 5*6*14*2 := by decide
theorem cubicMajorant : (2*5^2 : Nat) > 7^2 := by decide

theorem successiveMajorant (l : Nat) (hl : 2 ≤ l) : 8*(l+1)^2 ≤ 9*l^3 := by
  have h : 2*(l+1) ≤ 3*l := by omega
  have hs : (2*(l+1))*(2*(l+1)) ≤ (3*l)*(3*l) := Nat.mul_le_mul h h
  have hss : 4*(l+1)^2 ≤ 9*l^2 := by
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hs
  have hh : 2*(9*l^2) ≤ l*(9*l^2) := Nat.mul_le_mul_right _ hl
  calc
    8*(l+1)^2 = 2*(4*(l+1)^2) := by omega
    _ ≤ 2*(9*l^2) := Nat.mul_le_mul_left _ hss
    _ ≤ l*(9*l^2) := hh
    _ = 9*l^3 := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm]

theorem geometricMajorant : (405*1280 : Nat) < 448*1199 := by decide
theorem primitiveProductThreshold : (11*20 : Nat) = 220 := by decide
theorem betaProductThreshold : (108*20 : Nat)^2 = 8*583200 := by decide

#print axioms initialAmplitudeLower
#print axioms successiveMajorant
#print axioms geometricMajorant
