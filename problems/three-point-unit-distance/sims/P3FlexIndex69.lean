import Std.Tactic

/-! Arithmetic certificate for the bounded-index p=3 flex-field reduction.
    The geometric and Galois hypotheses are stated in the accompanying note. -/

theorem agl2_three_order_factorization : 432 = 16 * 27 := by decide

theorem flex_field_three_part_bound : 27 = 3 ^ 3 := by decide

theorem center_plus_flex_codimension (d : Nat) (hd : d ≤ 4) : d + 3 ≤ 7 := by
  exact Nat.le_trans (Nat.add_le_add_right hd 3) (by decide)

theorem p3_label_fiber_bound : 3 ^ 7 = 2187 := by decide

theorem p3_zero_label_bound : (3 ^ 7 - 1) / 2 = 1093 := by decide

theorem p3_energy_exponent : (48 * 1 + 9 : Nat) = 57 := by decide

theorem p3_energy_saving_positive : 3 * 57 < 2 * (2 * 57 - 2) := by decide

theorem p3_flex_kernel_index : 3 ^ 3 = 27 := by decide
