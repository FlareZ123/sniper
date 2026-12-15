import Lean

namespace AwanPrimitiveFan67

/-- If the two basis weights are ordered, the positive coefficient combination
    is bounded by the coefficient sum times the larger weight. -/
theorem coefficient_weight_bound
    (a b s t : Nat) (hst : s <= t) :
    a * s + b * t <= (a + b) * t := by
  calc
    a * s + b * t <= a * t + b * t :=
      Nat.add_le_add_right (Nat.mul_le_mul_left a hst) (b * t)
    _ = (a + b) * t := by rw [Nat.add_mul]

/-- Every positive coefficient pair in the n-square is active when
    2*n*t <= h. This is the scalar arithmetic core of the fan lemma. -/
theorem coefficient_box_is_active
    (a b s t n h : Nat)
    (hst : s <= t)
    (hab : a + b <= 2 * n)
    (hscale : 2 * n * t <= h) :
    a * s + b * t <= h := by
  calc
    a * s + b * t <= (a + b) * t :=
      coefficient_weight_bound a b s t hst
    _ <= (2 * n) * t := Nat.mul_le_mul_right t hab
    _ = 2 * n * t := by rfl
    _ <= h := hscale

/-- In particular, separate coordinate bounds imply activity. -/
theorem coefficient_square_is_active
    (a b s t n h : Nat)
    (hst : s <= t)
    (ha : a <= n)
    (hb : b <= n)
    (hscale : 2 * n * t <= h) :
    a * s + b * t <= h := by
  apply coefficient_box_is_active a b s t n h hst
  · omega
  · exact hscale

end AwanPrimitiveFan67
