import Lean

/-!
Exact moment identities for the one-flip dependent rounding used in
Zhao--Li, arXiv:2611.40315, Lemma 1.2. The probabilities are represented
with common denominator 4: no flip has weight 4 - T, and flipping
coordinate i has weight t_i, where T is the total deficit.
-/

theorem dependentRound_diagMoment (a T : Int) :
    (4 - T) * a * a + a * (a - 2) * (a - 2) + (T - a) * a * a = 4 * a := by
  have h1 : (4 - T) * a * a = 4 * (a * a) - T * a * a := by
    simp [Int.mul_sub, Int.mul_assoc, Int.mul_comm]
  have h2 : a * (a - 2) * (a - 2) = a * a * a - 4 * (a * a) + 4 * a := by
    have hi : a * (a - 2) = a * a - a * 2 := Int.mul_sub a a 2
    calc
      a * (a - 2) * (a - 2) = (a * a - a * 2) * (a - 2) := by rw [hi]
      _ = (a * a) * (a - 2) - (a * 2) * (a - 2) := Int.sub_mul _ _ _
      _ = a * a * a - 2 * (a * a) - (2 * (a * a) - 4 * a) := by
        simp [Int.mul_sub, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
      _ = a * a * a - 4 * (a * a) + 4 * a := by omega
  have h3 : (T - a) * a * a = T * a * a - a * a * a := by
    calc
      (T - a) * a * a = (T * a - a * a) * a := by rw [Int.sub_mul]
      _ = T * a * a - a * a * a := Int.sub_mul _ _ _
  rw [h1, h2, h3]
  omega

theorem dependentRound_offMoment (a b T : Int) :
    (4 - T) * a * b + a * (a - 2) * b + b * a * (b - 2) +
      (T - a - b) * a * b = 0 := by
  have h1 : (4 - T) * a * b = 4 * (a * b) - T * a * b := by
    simp [Int.mul_sub, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have h2 : a * (a - 2) * b = a * a * b - 2 * (a * b) := by
    calc
      a * (a - 2) * b = (a * a - a * 2) * b := by rw [Int.mul_sub]
      _ = a * a * b - (a * 2) * b := Int.sub_mul _ _ _
      _ = a * a * b - 2 * (a * b) := by
        simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have h3 : b * a * (b - 2) = a * b * b - 2 * (a * b) := by
    have hi : b * a = a * b := Int.mul_comm _ _
    rw [hi]
    calc
      a * b * (b - 2) = (a * b) * b - (a * b) * 2 := Int.mul_sub _ _ _
      _ = a * b * b - 2 * (a * b) := by
        simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have h4 : (T - a - b) * a * b = T * a * b - a * a * b - a * b * b := by
    simp [Int.mul_sub, Int.mul_comm, Int.mul_left_comm]
  rw [h1, h2, h3, h4]
  omega

theorem dependentRound_weights_sum (a b c : Int) :
    (4 - a - b - c) + a + b + c = 4 := by omega

theorem dependentRound_weights_nonneg (a b c : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hT : a + b + c ≤ 4) :
    0 ≤ 4 - a - b - c ∧ 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c := by omega

theorem dependentRound_totalWeight (T : Int) : (4 - T) + T = 4 := by omega

theorem dependentRound_pairWeights_nonneg (a b T : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hT : T ≤ 4) (hab : a + b ≤ T) :
    0 ≤ 4 - T ∧ 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ T - a - b := by omega

/-- Exact rational comparisons for the two LP stress-test examples. -/
theorem lpStress_d3_L2_lt_9 : 90201 < 9 * 10201 := by decide

theorem lpStress_d4_L2_lt_16 : 159604 < 16 * 10201 := by decide
