import Std

/-- The aggregate occurrence equations force exactly four common
unbalanced labels and no one-sided occurrences. -/
theorem common_unbalanced_exhausts_imbalance
    (m S S0 : Nat)
    (hm : m ≤ S)
    (hcap : 16 + S ≤ 6 * m)
    (htotal : S + S0 = 4) :
    S = 4 ∧ S0 = 0 ∧ m = 4 := by
  omega

/-- Four (3,2)/(2,3) labels contribute 24 to the pair moment;
the pair-cut cap 45 leaves at most 21 for balanced labels. -/
theorem balanced_square_moment_bound
    (sq : Nat) (h : 24 + sq ≤ 45) : sq ≤ 21 := by
  omega

/-- Three balanced multiplicities, each at most three and summing to
eight, must have square sum at least 22. -/
theorem three_balanced_parts_have_square_sum_at_least_22
    (a b c : Nat)
    (ha : a ≤ 3) (hb : b ≤ 3) (hc : c ≤ 3)
    (hs : a + b + c = 8) :
    22 ≤ a*a + b*b + c*c := by
  have ha0 : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by omega
  have hb0 : b = 0 ∨ b = 1 ∨ b = 2 ∨ b = 3 := by omega
  have hc0 : c = 0 ∨ c = 1 ∨ c = 2 ∨ c = 3 := by omega
  rcases ha0 with ha0 | ha0 | ha0 | ha0 <;>
  rcases hb0 with hb0 | hb0 | hb0 | hb0 <;>
  rcases hc0 with hc0 | hc0 | hc0 | hc0 <;>
  simp_all <;> omega

/-- In a 3-regular multigraph on four vertices, opposite edge
multiplicities are equal. -/
theorem opposite_edge_multiplicities_equal
    (x12 x13 x14 x23 x24 x34 : Nat)
    (h1 : x12 + x13 + x14 = 3)
    (h2 : x12 + x23 + x24 = 3)
    (h3 : x13 + x23 + x34 = 3)
    (h4 : x14 + x24 + x34 = 3) :
    x12 = x34 ∧ x13 = x24 ∧ x14 = x23 := by
  omega
