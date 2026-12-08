import Std

def absZ (x : Int) : Int := if x < 0 then -x else x

theorem strict_toward (t a : Int) (ht : 0 ≤ t) (ha : 0 < a) :
    t < absZ (t - a) ↔ 2 * t < a := by
  unfold absZ
  split <;> omega

theorem strict_away (t a : Int) (ht : 0 ≤ t) (ha : 0 < a) :
    t < absZ (t + a) := by
  unfold absZ
  split <;> omega

theorem strict_below (t a : Int) (ht : 0 ≤ t) (ha : 0 < a) :
    t < absZ (-t + a) ↔ 2 * t < a := by
  unfold absZ
  split <;> omega

theorem strict_below_away (t a : Int) (ht : 0 ≤ t) (ha : 0 < a) :
    t < absZ (-t - a) := by
  unfold absZ
  split <;> omega

-- Multiplying the dyadic telescoping identity by the common denominator.
-- The j-th gap has weight 2^(k-j); rearrange adjacent terms.
theorem gap_step (b c w : Int) :
    (c - b) * w + b * (2 * w) = c * w + b * w := by
  grind

-- Each summand of the correction has a strictly positive lower bound:
-- 4(u²-V) = (2t+U)² - sum of squares; U² >= sum of squares.
theorem positive_correction (t U V4 : Int) (ht : 0 < t)
    (hU : 0 ≤ U) (hV : V4 ≤ U * U) :
    0 < (2 * t + U) * (2 * t + U) - V4 := by
  have h₁ : 0 < t * t := Int.mul_pos ht ht
  have h₂ : 0 ≤ t * U := Int.mul_nonneg (Int.le_of_lt ht) hU
  grind

#print axioms strict_toward
#print axioms strict_below
#print axioms gap_step
#print axioms positive_correction
