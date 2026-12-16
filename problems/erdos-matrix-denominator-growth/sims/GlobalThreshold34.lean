import Std

namespace ErdosGlobalThreshold34

-- Denominator-cleared bound for the fourth-and-higher moment tail.
theorem fourth_tail_from_42 (n : Nat) (hn : 42 ≤ n) :
    35 * n < (n - 2) * (n - 5) := by
  have h40 : 40 ≤ n - 2 := by omega
  have hmul := Nat.mul_le_mul_right (n - 5) h40
  have hlin : 35 * n < 40 * (n - 5) := by omega
  omega

-- Denominator-cleared bound for the fifth-and-higher moment tail.
theorem fifth_tail_from_79 (n : Nat) (hn : 79 ≤ n) :
    140 * n < (2 * n - 8) * (n - 5) := by
  have h150 : 150 ≤ 2 * n - 8 := by omega
  have hmul := Nat.mul_le_mul_right (n - 5) h150
  have hlin : 140 * n < 150 * (n - 5) := by omega
  omega

theorem fourth_difference_positive (n : Nat) (hn : 14 ≤ n) :
    480 < 36 * n := by omega

-- This is the lower bound used in the S ≥ 12 cubic trace comparison.
theorem cubic_difference_positive (n s r : Nat)
    (hn : 8 ≤ n) (hs : 2 ≤ s) (hr : 8 ≤ r) :
    6 * n + 12 < (9 * n - 36) * s + 3 * r := by
  have hm := Nat.mul_le_mul_left (9 * n - 36) hs
  omega

theorem original_fourth_tail_from_100 (n : Nat) (hn : 100 ≤ n) :
    50 * n < (n - 2) * (n - 5) := by
  have h98 : 98 ≤ n - 2 := by omega
  have hmul := Nat.mul_le_mul_right (n - 5) h98
  have hlin : 50 * n < 98 * (n - 5) := by omega
  omega

#print axioms fourth_tail_from_42
#print axioms fifth_tail_from_79
#print axioms fourth_difference_positive
#print axioms cubic_difference_positive
#print axioms original_fourth_tail_from_100

end ErdosGlobalThreshold34
