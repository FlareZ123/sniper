import Lean

/- Arithmetic cores of the direct-sum reserve converse. The real positive
   moment, Cauchy--Schwarz and separation arguments are in the manuscript. -/

theorem reserve_sum_denominator (r n other : Int) :
    (r + other) + n = r + (n + other) := by omega

theorem axis_budget (k n : Int) (h : n + k <= 16) :
    0 <= 16 - k - n := by omega

theorem axis_strict_limit (k n : Int) (hn : 0 < n)
    (h : n + k <= 16) : k < 16 := by omega

theorem cost_threshold (k n : Int) :
    16 * n <= 16 * (16-k) ↔ n+k <= 16 := by omega

theorem star_cost_threshold (leaves k : Nat) :
    2 * leaves + k <= 16 ↔ 2 * leaves <= 16 - k ∧ k <= 16 := by omega

theorem star_reserve_leaf_balance (n : Int) :
    (15 - (8-n)) - (n-1) = 8 := by omega

theorem star_reserve_mixed_balance (n : Int) :
    n + 6 - (8-n) = 2*(n-1) ∧
    7*n - (8-n) = 8*(n-1) := by omega

theorem star_reserve_center_balance (n : Int) :
    15*n*n - (8-n)*n = 16*n*(n-1)+8*n := by
  grind

theorem star_negative_test (n B r : Int) (hn : 9 <= n)
    (hB : 0 < B) (hr : 0 <= r) :
    (8-n)*B-r < 0 := by
  have h0 : 8-n <= (-1 : Int) := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right h0 (Int.le_of_lt hB)
  have h : (8-n)*B <= -B := by simpa using h1
  omega

#print axioms reserve_sum_denominator
#print axioms axis_budget
#print axioms axis_strict_limit
#print axioms cost_threshold
#print axioms star_cost_threshold
#print axioms star_reserve_leaf_balance
#print axioms star_reserve_mixed_balance
#print axioms star_reserve_center_balance
#print axioms star_negative_test
