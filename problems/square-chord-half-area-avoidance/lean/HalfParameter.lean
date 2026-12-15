import Lean

namespace SquareChordHalfArea

/-- The numerator in the half-parameter hyperbolic expression factors
    exactly as the product of the two corner deficits. -/
theorem half_parameter_numerator (t r : Int) :
    (1 + t * r) - (t + r) = (1 - t) * (1 - r) := by
  calc
    (1 + t * r) - (t + r) = (1 - t) - (r - t * r) := by omega
    _ = (1 - t) * (1 - r) := by
      simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one]

/-- On the unit square, the factored numerator is nonnegative. -/
theorem half_parameter_numerator_nonneg
    (t r : Int) (ht0 : 0 <= t) (ht1 : t <= 1)
    (hr0 : 0 <= r) (hr1 : r <= 1) :
    0 <= (1 - t) * (1 - r) := by
  exact mul_nonneg (by omega) (by omega)

/-- The denominator in the half-parameter formula is positive on the unit square. -/
theorem half_parameter_denominator_pos
    (t r : Int) (ht0 : 0 <= t) (ht1 : t < 1)
    (hr0 : 0 <= r) (hr1 : r <= 1) :
    0 < 1 - t * r := by
  have htr : t * r <= t := by
    simpa using mul_le_mul_of_nonneg_left hr1 ht0
  omega

/-- The half-parameter numerator is bounded by either corner deficit
    after multiplication by the positive denominator. -/
theorem half_parameter_numerator_le_left
    (t r : Int) (ht0 : 0 <= t) (ht1 : t <= 1)
    (hr0 : 0 <= r) (hr1 : r <= 1) :
    (1 - t) * (1 - r) <= (1 - t * r) * (1 - t) := by
  have htr : t * r <= r := mul_le_mul_of_nonneg_right ht1 hr0
  have hden : 1 - r <= 1 - t * r := by omega
  exact mul_le_mul_of_nonneg_left hden (by omega)

/-- Symmetric version of the preceding bound. -/
theorem half_parameter_numerator_le_right
    (t r : Int) (ht0 : 0 <= t) (ht1 : t <= 1)
    (hr0 : 0 <= r) (hr1 : r <= 1) :
    (1 - t) * (1 - r) <= (1 - t * r) * (1 - r) := by
  have htr : t * r <= t := mul_le_mul_of_nonneg_left hr1 ht0
  have hden : 1 - t <= 1 - t * r := by omega
  calc
    (1 - t) * (1 - r) = (1 - r) * (1 - t) := by omega
    _ <= (1 - r) * (1 - t * r) :=
      mul_le_mul_of_nonneg_left hden (by omega)
    _ = (1 - t * r) * (1 - r) := by omega

end SquareChordHalfArea
