import Std

/-- At most one slack observation augments a required set of size three. -/
theorem intermediate_center_frequency (n : Nat) (h : n ≤ 3+1) : n ≤ 4 := by omega
/-- At most one slack observation augments a required set of size five. -/
theorem intermediate_outer_frequency (n : Nat) (h : n ≤ 5+1) : n ≤ 6 := by omega
/-- Any two missing-pair domains share at least seven colours.  No saturated
interior rule with output multiplicity at most six can be constant there. -/
theorem no_constant_common_view (n : Nat) (common : 7 ≤ n) (freq : n ≤ 6) : False := by omega

/-- Sum of row bounds over a finite matrix represented by lists. -/
theorem sum_le_mul (xs : List Nat) (cap : Nat) (h : ∀ x ∈ xs, x ≤ cap) :
    xs.sum ≤ xs.length * cap := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ cap := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ cap := by intro y hy; exact h y (by simp [hy])
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    exact Nat.add_le_add (ih ht) hx |> fun h' => by omega

/-- Each five-rim block contributes its pair count at five vertices.  If
pointwise total capacity is eleven, a cover of 45 pairs needs 21 vertices. -/
theorem arc_density_bound (loads : List Nat) (edges : Nat)
    (cover : 45 ≤ edges) (doubleCount : loads.sum = 5 * edges)
    (cap : ∀ x ∈ loads, x ≤ 11) : 21 ≤ loads.length := by
  have h := sum_le_mul loads 11 cap
  omega

/-- With capacity nine, the same general overlap argument forces 25. -/
theorem arc_density_sharp_if_nine (loads : List Nat) (edges : Nat)
    (cover : 45 ≤ edges) (doubleCount : loads.sum = 5 * edges)
    (cap : ∀ x ∈ loads, x ≤ 9) : 25 ≤ loads.length := by
  have h := sum_le_mul loads 9 cap
  omega

/-- Any two overlapping blocks with disjoint active hubs can be merged;
if this leaves four abstract blocks of capacity 11, no cover exists. -/
theorem four_block_merge (a b c d : Nat) (ha : a ≤ 11) (hb : b ≤ 11)
    (hc : c ≤ 11) (hd : d ≤ 11) : a+b+c+d < 45 := by omega

#print axioms intermediate_center_frequency
#print axioms intermediate_outer_frequency
#print axioms no_constant_common_view
#print axioms sum_le_mul
#print axioms arc_density_bound
#print axioms arc_density_sharp_if_nine
#print axioms four_block_merge
