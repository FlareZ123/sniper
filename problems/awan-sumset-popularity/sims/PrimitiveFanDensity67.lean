import Lean

namespace AwanPrimitiveFan67

theorem coefficient_weight_bound
    (a b s t : Nat) (hst : s <= t) :
    a * s + b * t <= (a + b) * t := by
  calc
    a * s + b * t <= a * t + b * t :=
      Nat.add_le_add_right (Nat.mul_le_mul_left a hst) (b * t)
    _ = (a + b) * t := by rw [Nat.add_mul]

theorem coefficient_rectangle_is_active
    (a b s t A B h : Nat)
    (ha : a <= A) (hb : b <= B)
    (hAs : 2 * (A * s) <= h)
    (hBt : 2 * (B * t) <= h) :
    a * s + b * t <= h := by
  have ha' : 2 * (a * s) <= 2 * (A * s) := by
    exact Nat.mul_le_mul_left 2 (Nat.mul_le_mul_right s ha)
  have hb' : 2 * (b * t) <= 2 * (B * t) := by
    exact Nat.mul_le_mul_left 2 (Nat.mul_le_mul_right t hb)
  have hdouble : 2 * (a * s + b * t) <= 2 * h := by
    calc
      2 * (a * s + b * t) = 2 * (a * s) + 2 * (b * t) := by rw [Nat.mul_add]
      _ <= 2 * (A * s) + 2 * (B * t) := Nat.add_le_add ha' hb'
      _ <= h + h := Nat.add_le_add hAs hBt
      _ = 2 * h := by omega
  omega

end AwanPrimitiveFan67
