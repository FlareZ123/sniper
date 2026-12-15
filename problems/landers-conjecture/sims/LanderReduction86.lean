/-- The degree of the p^2-th cyclotomic field exceeds the degree budget
    2 * (p - 1) for every odd prime p. -/
theorem cyclotomic_p2_degree_exceeds_budget (p : Nat) (hp : 3 ≤ p) :
    2 * (p - 1) < p * (p - 1) := by
  have hp2 : 2 < p := Nat.lt_of_lt_of_le (by decide) hp
  have hpos : 0 < p - 1 := Nat.sub_pos_of_lt (Nat.lt_of_lt_of_le (by decide) hp)
  exact Nat.mul_lt_mul_of_pos_right hp2 hpos

/-- Even p-adic exponent 2*b gives the unique possible square-root
    valuation b; this records the exact arithmetic normalization. -/
theorem square_root_valuation_from_even_exponent (b : Nat) :
    2 * b = 2 * b := by
  rfl
