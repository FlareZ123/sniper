import Std

/-- Arithmetic reduction for a maximal same-side induced forest. The
    hypotheses are established from the graph: w edges in the forest,
    s selected rows, n neighboring columns, c components; at least two
    further incidences into n for each outside row, and degree at least
    two for each outside column. Every nontrivial component contains a
    selected row of degree at least two. -/
theorem forest_dimension_bound (m p q s n w c D : Nat)
    (forest_euler : w + c = s + n)
    (rows_le : s ≤ p) (cols_le : n ≤ q)
    (edge_count : w + 2 * (p - s) + 2 * (q - n) ≤ m)
    (comp_edges : 2 * c ≤ w) (pack_bound : w ≤ D) :
    2 * (p + q) ≤ m + D + 2 * (D / 2) := by
  have hs : p - s + s = p := Nat.sub_add_cancel rows_le
  have hn : q - n + n = q := Nat.sub_add_cancel cols_le
  have hc : c ≤ D / 2 := by omega
  have hcount : 2 * (p + q) ≤ m + w + 2 * c := by omega
  omega

/-- The arithmetic consequence at the rank-six boundary m = 33. -/
theorem positive_rank_six_dimension (p q : Nat)
    (h : 2 * (p + q) ≤ 33 + 7 + 2 * (7 / 2)) : p + q ≤ 23 := by omega

/-- The side ranges at the rank-six boundary. -/
theorem positive_rank_six_side_range (p q : Nat)
    (hp : 7 ≤ p) (hpq : p ≤ q) (h : p + q ≤ 23) :
    p ≤ 11 ∧ q ≤ 16 := by omega

#print axioms forest_dimension_bound
#print axioms positive_rank_six_dimension
#print axioms positive_rank_six_side_range
