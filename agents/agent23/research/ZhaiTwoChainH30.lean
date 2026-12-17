import Lean

/-!
Small integer consequences used in the h >= 30 two-chain extension.
The real-variable inequalities are reduced to these after clearing
positive denominators and introducing x = floor(h)*d and
y = floor((j-1)/2)*d.
-/

set_option autoImplicit false

theorem h30_product_lower (h d w : Nat)
    (hh : 30 <= h) (hw : w = h * d) : 30 * d <= w := by
  rw [hw]
  exact Nat.mul_le_mul_right d hh

theorem h30_delta_lt_eighth (m d w : Nat)
    (hd : 1 <= d) (hwd : 30 * d <= w)
    (hy : 5 * w <= 7 * m) : 8 * d < m := by
  omega

theorem h30_gap_endpoint_lower (d x y m : Nat)
    (hx : 30 * d <= x)
    (hxy : x <= 2 * y + d)
    (hmy : 3 * m < 5 * x + 5 * d) : 25 * y >= 7 * m := by
  omega


theorem h30_gap_endpoint_upper (d x y m : Nat)
    (hx : 30 * d <= x) (hxy : 2 * y <= x + d)
    (hmy : 5 * x <= 7 * m) : 300 * y <= 217 * m := by
  omega
