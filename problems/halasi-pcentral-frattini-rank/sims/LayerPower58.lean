import Std

namespace LayerPower58

set_option exponentiation.threshold 500000 in
set_option maxHeartbeats 0 in
-- Exact cross-multiplied inequality R_0^40 > 8 * M_0^43.
theorem middle_margin :
    673^28939 * 7^13363 * 19^5719 >
      8 * 2^31200 * 5^6240 * 13^34658 * 31^32240 := by decide

set_option exponentiation.threshold 500000 in
set_option maxHeartbeats 0 in
-- Exact cross-multiplied inequality R_0^40 > 8 * H_0^43.
theorem hole_margin :
    2^58240 * 3^69660 * 5^83200 * 11^66220 >
      8 * 7^35700 * 13^89440 * 31^32240 := by decide

set_option exponentiation.threshold 500000 in
set_option maxHeartbeats 0 in
-- The endpoint dimension is smaller too.
theorem endpoint_margin :
    2^326560 * 5^83200 > 8 * 7^101920 * 31^32240 := by decide

-- A binomial mode at integer a: the adjacent mass ratios are on the correct side.
theorem mode_step_up (D a j : Nat) (ha : a ≤ D) (hj : j < a) :
    (D-j)*a ≥ (j+1)*(D-a) := by
  calc
    (j+1)*(D-a) ≤ a*(D-j) := Nat.mul_le_mul (by omega) (by omega)
    _ = (D-j)*a := Nat.mul_comm _ _

theorem mode_step_down (D a j : Nat) (hj : a ≤ j) :
    (D-j)*a ≤ (j+1)*(D-a) := by
  calc
    (D-j)*a ≤ (D-a)*(j+1) := Nat.mul_le_mul (by omega) (by omega)
    _ = (j+1)*(D-a) := Nat.mul_comm _ _

theorem polynomial_budget (s : Nat) (hs : 7 ≤ s) : 83200*s+1 ≤ 8^s := by
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hs
  induction t with
  | zero => decide
  | succ t ih =>
    rw [show 7+(t+1) = (7+t)+1 by omega, Nat.pow_succ]
    omega

#print axioms polynomial_budget
#print axioms middle_margin
#print axioms hole_margin
#print axioms endpoint_margin
#print axioms mode_step_up
#print axioms mode_step_down
end LayerPower58
