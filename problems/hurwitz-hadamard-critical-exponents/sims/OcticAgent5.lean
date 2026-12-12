import Std

/-! Exact integer comparisons used in the octic witness and middle-root bound.
The real-variable arguments and Hermite--Biehler theorem are in the manuscript,
not asserted formalized here. -/

theorem octic_h_coefficient_bound : 29701 * 100 < 301 * 9900 := by decide

theorem octic_cube_root_bound :
    301 * (100000000 + 102) * 20^3 < 29^3 * 100 * 100000000 := by decide

theorem octic_product_bound : 29 * 20401 < 3 * 20 * 10000 := by decide

theorem octic_cube_root_scale : (100 : Nat)^3 = 1000000 := by decide

theorem octic_middle_lower_endpoint : 4 + 9 < 18 := by decide

theorem octic_middle_upper_endpoint : 9 + 4 < 18 := by decide

#print axioms octic_h_coefficient_bound
#print axioms octic_cube_root_bound
#print axioms octic_product_bound
#print axioms octic_cube_root_scale
#print axioms octic_middle_lower_endpoint
#print axioms octic_middle_upper_endpoint
