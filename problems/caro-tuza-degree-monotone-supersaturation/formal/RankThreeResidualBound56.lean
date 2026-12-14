import Std

/- Arithmetic core of the exceptional M=13 partition (13,13,14),
   with nine internal edges and nine missing cross-edges. -/

theorem residual_missing_edge_damage_bounds (t1 t2 t3 : Nat)
    (ht : t1 + t2 + t3 = 9) :
    14 * (t1 + t2) + t3 ≤ 126 ∧
    13 * (t1 + t3) + t2 ≤ 117 ∧
    13 * (t2 + t3) + t1 ≤ 117 := by
  omega

theorem residual_base_count (x : Nat) (hx : x ≤ 9) :
    182 * (9 - x) + 169 * x = 1638 - 13 * x := by
  omega

theorem residual_case_zero_bound :
    1638 - 9 * 126 ≥ 468 := by
  norm_num

theorem residual_case_positive_bound (x : Nat)
    (hx0 : 1 ≤ x) (hx9 : x ≤ 9) :
    1638 - 13 * x - 9 * 117 ≥ 468 := by
  omega

theorem residual_partition_lower_bound (x : Nat) (hx : x ≤ 9) :
    (if x = 0 then 1638 - 9 * 126
     else 1638 - 13 * x - 9 * 117) ≥ 468 := by
  by_cases h : x = 0
  · simp [h]
    norm_num
  · have hx0 : 1 ≤ x := by omega
    simp [h]
    exact residual_case_positive_bound x hx0 hx

theorem m13_smallest_star_count : 2 * 13 * 15 = 390 := by norm_num

theorem m14_smallest_star_count : 2 * 14 * 16 = 448 := by norm_num

theorem m14_matching_edge_distinct_count :
    2 * 2 * 13 * 14 = 728 := by norm_num

#print axioms residual_missing_edge_damage_bounds
#print axioms residual_partition_lower_bound
