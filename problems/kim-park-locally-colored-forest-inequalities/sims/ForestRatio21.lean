import Std

/- Arithmetic cores for the sharp uniform Kim--Park ratio theorem.
   The generating-function and combinatorial inequalities are established
   in the accompanying manuscript, not assumed as axioms here. -/

theorem derivativeCutoff (n : Nat) (hn : 56 ≤ n) :
    437 * n + 288 < 8 * n * n := by
  have h : 448 * n ≤ (8 * n) * n :=
    Nat.mul_le_mul_right n (by omega)
  omega

theorem endpointConvolutionConstant :
    2 * (1296 + 216 + 72 + 30 + 14) > 5 * 648 := by decide

theorem sharpRatioTail (N : Nat) (hN : 127 ≤ N) :
    136621675 * (N - 1) + 88420320 <
      (1082936 * N) * (N - 1) := by
  have h1 : 137532872 ≤ 1082936 * N := by omega
  have h2 := Nat.mul_le_mul_right (N-1) h1
  have h3 : 88420320 < 911197 * (N - 1) := by omega
  omega

theorem sharpRatioConstants :
    8 * (5 * 61403 - 1192 * 144) = 1082936 ∧
    5 * 61403 * 445 = 136621675 ∧
    5 * 61403 * 288 = 88420320 := by decide

theorem attainedRatio : 123998 - 2 * 61403 = 1192 := by decide

#print axioms derivativeCutoff
#print axioms endpointConvolutionConstant
#print axioms sharpRatioTail
#print axioms sharpRatioConstants
#print axioms attainedRatio
