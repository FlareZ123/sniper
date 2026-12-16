import PopulationMoment54

namespace DegreeCapacity54
open PopulationMoment54

theorem sum_map_le_of_pointwise (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simpa only [List.map_cons, List.sum_cons] using Nat.add_le_add hx ht

theorem countP_filter_le (xs : List α) (p q : α → Bool) :
    (xs.filter p).countP q ≤ xs.countP q := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [hp,hq] <;> omega

theorem countP_le_length' (xs : List α) (p : α → Bool) :
    xs.countP p ≤ xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases hp : p x <;> simp [hp] <;> omega

-- The chosen row family is a filter of the full row list. Loops are allowed.
-- A symmetric Boolean adjacency relation has each selected row's degree at
-- least d, and each row's degree at most e. The selected family has size <= k.
theorem selected_degree_capacity (rows : List α) (p : α → Bool)
    (edge : α → α → Bool) (d e : α → Nat) (k : Nat)
    (sym : ∀ x y, edge x y = edge y x)
    (hd : ∀ x ∈ rows.filter p, d x ≤ rows.countP (edge x))
    (he : ∀ y ∈ rows, rows.countP (edge y) ≤ e y)
    (hk : (rows.filter p).length ≤ k) :
    ((rows.filter p).map d).sum ≤ (rows.map (fun y => min k (e y))).sum := by
  calc
    _ ≤ ((rows.filter p).map (fun x => rows.countP (edge x))).sum :=
      sum_map_le_of_pointwise _ _ _ hd
    _ = (rows.map (fun y => (rows.filter p).countP (edge y))).sum := by
      simp only [countP_as_sum]
      rw [sum_map_swap]
      congr 1
      apply List.map_congr_left
      intro y hy
      congr 1
      apply List.map_congr_left
      intro x hx
      rw [sym x y]
    _ ≤ _ := by
      apply sum_map_le_of_pointwise
      intro y hy
      have h1 := Nat.le_trans (countP_le_length' (rows.filter p) (edge y)) hk
      have h2 := Nat.le_trans (countP_filter_le rows p (edge y)) (he y hy)
      omega

-- Each possible cut of the capacitated matching gives this simple arithmetic
-- bridge from mixed assignments to an AA interval. The min-cut equality is
-- established in the accompanying analytic proof, not in this declaration.
theorem interval_from_mixed_bounds (mass mixed aa m rU rV : Nat)
    (h : mass = mixed + aa) (hm : mixed ≤ rU) (hc : m ≤ mixed + rV) :
    mass - rU ≤ aa ∧ aa ≤ mass + rV - m := by omega

#print axioms sum_map_le_of_pointwise
#print axioms countP_filter_le
#print axioms selected_degree_capacity
#print axioms interval_from_mixed_bounds
end DegreeCapacity54
