import Std

/-- The scalar identity needed for the two-row cross-label positivity theorem. -/
theorem two_row_scalar_identity (a b : Nat) :
    (a + b + 1) * (a + b + 2) =
      2 * (a + 1) * (b + 1) + a * a + b * b + a + b := by
  simp [Nat.mul_add, Nat.mul_two, Nat.mul_comm]
  omega

theorem two_row_scalar_bound (a b : Nat) :
    2 * (a + 1) * (b + 1) ≤ (a + b + 1) * (a + b + 2) := by
  rw [two_row_scalar_identity]
  omega

/-- The denominator comparison in the coefficientwise binomial-factor proof. -/
theorem two_row_denominator_bound (a b : Nat) :
    2 * (a + 1) * (b + 1) ≤ (a + b + 1) * (a + b + 2) :=
  two_row_scalar_bound a b

/-- Every factor on the second binomial tail is coefficientwise dominated
    by the corresponding factor on the first tail: j <= a+j. -/
theorem two_row_tail_index_bound (a j : Nat) : j ≤ a + j := by
  omega
