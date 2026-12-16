import Std

set_option warningAsError true

-- Algebraic sign kernel.  The analytic integral/derivative identification
-- is proved in the manuscript, not assumed to be formalized here.
theorem normalized_curvature (c h w j : Rat)
    (hh : 0 < h) (hw : 0 < w) (hj : 0 ≤ j) (hz : c + h = 0) :
    0 < -(w*w)*c + j := by
  have hc : 0 < -c := by grind
  have hp : 0 < (w*w) * (-c) := Rat.mul_pos (Rat.mul_pos hw hw) hc
  rw [Rat.mul_neg] at hp
  rw [Rat.neg_mul]
  grind

-- Exact integer cross-products for every rational numerical comparison.
theorem tail_constant : (1155 : Nat) * 4 > 4232 := by decide
theorem tail_constant_fraction :
    (9 : Nat) * 7 * 22^2 * 5^2 * 4232 =
      1155 * 10 * 22 * 23^2 * 8 * 3 := by decide
theorem exponential_bound : (89641 : Nat) > 20*4480 := by decide
theorem tail_denom : (8 : Nat)^3 > 22^2 := by decide
theorem power_bound : (8 : Nat)^3 * 4^5 < 15^5 := by decide
theorem sqrt_two_bound : (23 : Nat)^2 > 2*16^2 := by decide
#print axioms normalized_curvature
#print axioms tail_constant_fraction

-- Jensen's lower bound for the actual first-order coefficient at alpha=2.
theorem slope_gt_one : (42528905593 : Nat) > 42340500000 := by decide
theorem jensen_fraction :
    ((157 : Nat)*50^3*582^2 + 200*157^3*49^2)*42340500000 =
      42528905593*(200*50^3*582^2) := by decide
theorem slope_alpha_lt_one :
    (22 : Nat)*(4*157) + 50*28 < 28*(4*157) := by decide
#print axioms jensen_fraction
#print axioms slope_alpha_lt_one
