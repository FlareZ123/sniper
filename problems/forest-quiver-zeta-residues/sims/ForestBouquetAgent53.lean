import Std

theorem bouquet_sum_nonneg (xs : List Rat) (hn : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hn x (by simp)
    have htail := ih (by intro y hy; exact hn y (by simp [hy]))
    simp only [List.sum_cons]
    grind

/-- The product tail used in the bouquet sign estimate, over rational inputs. -/
theorem bouquet_product_bound (xs : List Rat)
    (hn : ∀ x ∈ xs, 0 ≤ x) (hs : xs.sum ≤ 1) :
    let P := (xs.map fun x => 1+x).prod
    0 ≤ P ∧ P ≤ 1 + xs.sum + xs.sum*xs.sum := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih =>
    have hx := hn x (by simp)
    have hn' : ∀ y ∈ xs, 0 ≤ y := by
      intro y hy
      exact hn y (by simp [hy])
    have hsn := bouquet_sum_nonneg xs hn'
    simp only [List.sum_cons] at hs
    have hs' : xs.sum ≤ 1 := by grind
    have hi := ih hn' hs'
    let s := xs.sum
    let P := (xs.map fun x => 1+x).prod
    change 0 ≤ P ∧ P ≤ 1+s+s*s at hi
    change 0 ≤ (1+x)*P ∧ (1+x)*P ≤ 1+(x+s)+(x+s)*(x+s)
    have h1x : 0 ≤ 1+x := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_left (c := 1+x) hi.2 h1x
    have hs2 : s*s ≤ s := by
      simpa using Rat.mul_le_mul_of_nonneg_left (c := s) hs' hsn
    have hx2 := Rat.mul_nonneg hx hx
    have hxs2 := Rat.mul_le_mul_of_nonneg_left (c := x) hs2 hx
    have hpos := Rat.mul_nonneg (a := 1+x) (b := P) h1x hi.1
    exact ⟨hpos, by grind [Rat.mul_add, Rat.add_mul, Rat.mul_assoc, Rat.mul_comm]⟩

#print axioms bouquet_product_bound
