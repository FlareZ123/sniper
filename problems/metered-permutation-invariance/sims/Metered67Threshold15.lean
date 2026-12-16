import Std

theorem meter_6_to_7_threshold (n : Nat) (hn : 119 <= n) :
    21 * 7^3 + 38 * 6^3 < n * n + 12 * n := by
  have hsq1 : 119 * 119 <= 119 * n := Nat.mul_le_mul_left 119 hn
  have hsq2 : 119 * n <= n * n := Nat.mul_le_mul_right n hn
  have hsq : 119 * 119 <= n * n := Nat.le_trans hsq1 hsq2
  have hlin : 12 * 119 <= 12 * n := Nat.mul_le_mul_left 12 hn
  have hsum : 119 * 119 + 12 * 119 <= n * n + 12 * n := Nat.add_le_add hsq hlin
  have hbase : 21 * 7^3 + 38 * 6^3 < 119 * 119 + 12 * 119 := by decide
  exact Nat.lt_of_lt_of_le hbase hsum

theorem meter_6_to_7_threshold_minimal :
    118 * 118 + 12 * 118 < 21 * 7^3 + 38 * 6^3 /\
    21 * 7^3 + 38 * 6^3 < 119 * 119 + 12 * 119 := by
  decide

#print axioms meter_6_to_7_threshold
#print axioms meter_6_to_7_threshold_minimal
