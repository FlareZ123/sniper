import Std

/-- If two integer segment lengths form parallelogram tiles with the same fixed
    opposite segment, and all tile areas lie in an interval of width D, then
    the two lengths agree whenever D*n is smaller than the minimum tile area. -/
theorem equal_segment_lengths_of_area_window
    {A D n a a' b : Nat}
    (hn : 0 < n)
    (hDn : D * n < A)
    (ha : a ≤ n)
    (hlo : A ≤ 2 * a * b) (hhi : 2 * a * b ≤ A + D)
    (hlo' : A ≤ 2 * a' * b) (hhi' : 2 * a' * b ≤ A + D) :
    a = a' := by
  have hlo1 : A ≤ (2 * b) * a := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hlo
  have hhi1 : (2 * b) * a ≤ A + D := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hhi
  have hlo2 : A ≤ (2 * b) * a' := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hlo'
  have hhi2 : (2 * b) * a' ≤ A + D := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hhi'
  have hmul : (2 * b) * a ≤ (2 * b) * n := Nat.mul_le_mul_left (2 * b) ha
  have hDn' : D * n < (2 * b) * n := by omega
  have hDb : D < 2 * b := (Nat.mul_lt_mul_right hn).mp (by simpa [Nat.mul_assoc] using hDn')
  by_cases heq : a = a'
  · exact heq
  · by_cases hab : a ≤ a'
    · have hgap : 1 ≤ a' - a := by omega
      have hdiff : (2 * b) * a' - (2 * b) * a ≤ D := by omega
      have hsub : (2 * b) * (a' - a) = (2 * b) * a' - (2 * b) * a :=
        Nat.mul_sub_left_distrib (2 * b) a' a
      have hle : 2 * b ≤ (2 * b) * (a' - a) := by
        simpa using Nat.mul_le_mul_left (2 * b) hgap
      omega
    · have hgap : 1 ≤ a - a' := by omega
      have hdiff : (2 * b) * a - (2 * b) * a' ≤ D := by omega
      have hsub : (2 * b) * (a - a') = (2 * b) * a - (2 * b) * a' :=
        Nat.mul_sub_left_distrib (2 * b) a a'
      have hle : 2 * b ≤ (2 * b) * (a - a') := by
        simpa using Nat.mul_le_mul_left (2 * b) hgap
      omega

/-- In a three-direction parallelogram grid, a narrow area window forces all
    three generator segment lengths to coincide. -/
theorem three_generator_lengths_equal
    {A D n a b c : Nat}
    (hn : 0 < n)
    (hDn : D * n < A)
    (ha : a ≤ n) (hb : b ≤ n)
    (hab_lo : A ≤ 2 * a * b) (hab_hi : 2 * a * b ≤ A + D)
    (hbc_lo : A ≤ 2 * b * c) (hbc_hi : 2 * b * c ≤ A + D)
    (hca_lo : A ≤ 2 * c * a) (hca_hi : 2 * c * a ≤ A + D) :
    a = b ∧ b = c := by
  have hac := equal_segment_lengths_of_area_window (a := a) (a' := c) (b := b)
    hn hDn ha hab_lo hab_hi
    (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hbc_lo)
    (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hbc_hi)
  have hbc := equal_segment_lengths_of_area_window (a := b) (a' := c) (b := a)
    hn hDn hb
    (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hab_lo)
    (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hab_hi)
    (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hca_lo)
    (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hca_hi)
  exact ⟨hac.trans hbc.symm, hbc⟩

/-- If the three generator families are not all the same length, then the
    defect-width times the maximum generator length is at least the minimum
    tile area. This is the contrapositive of three_generator_lengths_equal. -/
theorem defect_times_length_ge_min_area_of_distinct_generators
    {A D n a b c : Nat}
    (hn : 0 < n)
    (ha : a ≤ n) (hb : b ≤ n)
    (hab_lo : A ≤ 2 * a * b) (hab_hi : 2 * a * b ≤ A + D)
    (hbc_lo : A ≤ 2 * b * c) (hbc_hi : 2 * b * c ≤ A + D)
    (hca_lo : A ≤ 2 * c * a) (hca_hi : 2 * c * a ≤ A + D)
    (hneq : ¬ (a = b ∧ b = c)) :
    A ≤ D * n := by
  by_cases h : A ≤ D * n
  · exact h
  · have hlt : D * n < A := by omega
    have heq := three_generator_lengths_equal hn hlt ha hb
      hab_lo hab_hi hbc_lo hbc_hi hca_lo hca_hi
    exact False.elim (hneq heq)
