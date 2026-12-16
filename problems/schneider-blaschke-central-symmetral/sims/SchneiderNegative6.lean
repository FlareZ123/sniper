import Std

/- Arithmetic only; analytic construction and smoothing are in the manuscript. -/
theorem transition_slope_bounds : 99 * 1593 < (100 : Nat) * 1586 ∧
    1586 < 1593 ∧ 1593 < 1600 ∧ 100 * 1600 < 101 * 1593 := by decide

theorem transition_Yend_exact :
    ((9 * 1586^2 - 5 * 1600^2 - 1600 * 1593 : Nat) * 25376490) =
      1822441 * (40 * 1593^2) := by decide

theorem transition_Yend_gt : (25376490 : Nat) < 20 * 1822441 := by decide

/- p T^2 / (1601/10) - 1/4 > 25: multiply by 4*5*1601. -/
theorem transition_speed : (8 : Nat) * 100^2 * 10 * 4 > 101 * 5 * 1601 := by decide

theorem endpoint_defects_differ : (4 : Nat) * 161^2 * 20 < 4 * 90000^2 := by decide

#print axioms transition_slope_bounds
#print axioms transition_Yend_exact
#print axioms transition_Yend_gt
#print axioms transition_speed
#print axioms endpoint_defects_differ
