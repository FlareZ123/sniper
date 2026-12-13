import Std

/- The algebraic core of the cut-size and matching-family reductions. -/
theorem small_cut_obstruction (r k : Int) (hr : 2 ≤ r) (hk : r < k) :
    k < r * (k - r + 1) := by
  have h : 0 < (r - 1) * (k - r) := Int.mul_pos (by omega) (by omega)
  grind

theorem cut_size_identity (r k : Int) :
    r * (k - r + 1) - k = (r - 1) * (k - r) := by grind

theorem matching_family_order (s β δ : Int) :
    s + (2 * (β - s) + 1) + (s + δ - 1) = 2 * β + δ := by omega

theorem matching_family_deficiency (s β n : Int) :
    (s + n - 2 * β) - s = n - 2 * β := by omega

theorem matching_constructed_size (s β : Int) :
    s + (β - s) = β := by omega

theorem bridge_count_combination (sizes bridges : Nat) (h : bridges < sizes) :
    bridges + 1 ≤ sizes := by omega
