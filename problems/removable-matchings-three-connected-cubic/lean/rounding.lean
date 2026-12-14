import Lean

/-- The arithmetic conversion between the 3-connected cubic spanning-tree
    conjecture and the removable-matching bound, for even graph orders. -/
theorem matching_leaf_rounding (n : Nat) (h : n % 2 = 0) :
    n / 2 + 1 - (n + 23) / 16 = (7 * n + 8) / 16 := by
  omega

/-- At the smallest non-traceable order reported in the 2018 computation,
    the printed floor and the required ceiling differ. -/
theorem printed_floor_at_28 : (28 + 8) / 16 = 2 := by
  decide

theorem required_ceiling_at_28 : (28 + 23) / 16 = 3 := by
  decide
