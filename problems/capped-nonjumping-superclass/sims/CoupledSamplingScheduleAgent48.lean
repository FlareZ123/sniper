import Std

namespace CoupledSamplingScheduleAgent48

def capped (q x : Nat) : Nat := min q x

/-- Cross-multiplied form of the conditional retention lower bound 1/3
for successive rates min(1, w), min(1, 2w), min(1, 4w). -/
theorem oneStepRetentionLower (q w : Nat) :
    3 * (capped q (2*w) - capped q w) >= capped q (4*w) - capped q w := by
  unfold capped
  by_cases h0 : q <= w
  · have h1 : q <= 2*w := by omega
    have h2 : q <= 4*w := by omega
    rw [Nat.min_eq_left h0, Nat.min_eq_left h1, Nat.min_eq_left h2]
    omega
  · by_cases h1 : q <= 2*w
    · have h2 : q <= 4*w := by omega
      rw [Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h0)), Nat.min_eq_left h1, Nat.min_eq_left h2]
      omega
    · by_cases h2 : q <= 4*w
      · have hw0 : min q w = w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h0))
        have hw1 : min q (2*w) = 2*w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h1))
        have hw2 : min q (4*w) = q := Nat.min_eq_left h2
        rw [hw0, hw1, hw2]
        omega
      · have hw0 : min q w = w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h0))
        have hw1 : min q (2*w) = 2*w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h1))
        have hw2 : min q (4*w) = 4*w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h2))
        rw [hw0, hw1, hw2]
        omega

/-- Cross-multiplied form of the conditional retention lower bound 1/9
for rates multiplied by 1, 8, and 64 (the local dual hierarchy). -/
theorem threefoldRetentionLower (q w : Nat) :
    9 * (capped q (8*w) - capped q w) >= capped q (64*w) - capped q w := by
  unfold capped
  by_cases h0 : q <= w
  · have h1 : q <= 8*w := by omega
    have h2 : q <= 64*w := by omega
    rw [Nat.min_eq_left h0, Nat.min_eq_left h1, Nat.min_eq_left h2]
    omega
  · by_cases h1 : q <= 8*w
    · have h2 : q <= 64*w := by omega
      rw [Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h0)), Nat.min_eq_left h1, Nat.min_eq_left h2]
      omega
    · by_cases h2 : q <= 64*w
      · have hw0 : min q w = w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h0))
        have hw1 : min q (8*w) = 8*w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h1))
        have hw2 : min q (64*w) = q := Nat.min_eq_left h2
        rw [hw0, hw1, hw2]
        omega
      · have hw0 : min q w = w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h0))
        have hw1 : min q (8*w) = 8*w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h1))
        have hw2 : min q (64*w) = 64*w := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h2))
        rw [hw0, hw1, hw2]
        omega

/-- Numerator of sum_{j=1}^n (2/3)^j, with common denominator 3^n. -/
def failureTailNumerator : Nat -> Nat
| 0 => 0
| n+1 => 3 * failureTailNumerator n + 2^(n+1)

theorem failureTailIdentity (n : Nat) :
    failureTailNumerator n + 2^(n+1) = 2 * 3^n := by
  induction n with
  | zero => simp [failureTailNumerator]
  | succ n ih =>
      simp [failureTailNumerator, Nat.pow_succ]
      omega

theorem finiteFailureTailAtMostTwo (n : Nat) :
    failureTailNumerator n <= 2 * 3^n := by
  have h := failureTailIdentity n
  have hle : failureTailNumerator n + 2^(n+1) <= 2 * 3^n := by
    rw [h]
    exact Nat.le_refl _
  exact Nat.le_of_add_right_le hle

end CoupledSamplingScheduleAgent48
