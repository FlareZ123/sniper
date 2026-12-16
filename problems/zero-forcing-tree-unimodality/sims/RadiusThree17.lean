import Std.Tactic
set_option warningAsError true

-- (p-c)^2 H >= p^2 (H-d) in expanded natural arithmetic.
theorem topCorrection (H d p c : Nat)
    (hd : 2 ≤ d) (hp : c * H ≤ p) :
    p * p * d + c * c * H ≥ 2 * p * c * H := by
  have hcp : c * H ≤ p := hp
  have hmul : 2 * p * (c * H) ≤ 2 * p * p := Nat.mul_le_mul_left (2 * p) hcp
  have hmul2 : 2 * p * p ≤ d * p * p := Nat.mul_le_mul_right p (Nat.mul_le_mul_right p hd)
  calc
    2 * p * c * H = 2 * p * (c * H) := by ac_rfl
    _ ≤ 2 * p * p := hmul
    _ ≤ d * p * p := hmul2
    _ = p * p * d := by ac_rfl
    _ ≤ p * p * d + c * c * H := Nat.le_add_right ..

theorem loweringNeighbor (a b b' c w v : Nat)
    (h : b' ≤ b) (hLC : a * a * w ≥ b * c * v) :
    a * a * w ≥ b' * c * v := by
  exact Nat.le_trans (Nat.mul_le_mul_right v (Nat.mul_le_mul_right c h)) hLC

#print axioms topCorrection
#print axioms loweringNeighbor
