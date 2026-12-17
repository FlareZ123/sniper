/-- The finite geometric-factor constant in the c>=2 low-rank envelope. -/
theorem cge2_geometric_factor_lt_two :
    7 * 3^21 + 3^15 + 1 < 3^26 := by
  decide

/-- The omitted geometric tail is smaller than 3^(-26), since 9/8 < 3. -/
theorem cge2_tail_factor : 9 < 24 := by
  decide
