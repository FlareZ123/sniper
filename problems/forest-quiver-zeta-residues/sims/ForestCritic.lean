import Std

/-- The nonnegative tail of inclusion-exclusion for independent events.
    Checked over rational inputs; the manuscript uses the identical ordered-field argument. -/
theorem unionBoundProduct (ys : List Rat)
    (h : ∀ y ∈ ys, 0 ≤ y ∧ y ≤ 1) :
    let P := (ys.map fun y => 1 - y).prod
    0 ≤ P ∧ P ≤ 1 ∧ 1 - P ≤ ys.sum := by
  induction ys with
  | nil => simp; grind
  | cons y ys ih =>
    have hy := h y (by simp)
    have ht : ∀ z ∈ ys, 0 ≤ z ∧ z ≤ 1 := by
      intro z hz
      exact h z (by simp [hz])
    have hi := ih ht
    simp only [List.map_cons, List.prod_cons, List.sum_cons]
    dsimp only at hi
    let P := (ys.map fun z => 1-z).prod
    change 0 ≤ P ∧ P ≤ 1 ∧ 1 - P ≤ ys.sum at hi
    change 0 ≤ (1-y)*P ∧ (1-y)*P ≤ 1 ∧ 1 - (1-y)*P ≤ y + ys.sum
    have hy' : 0 ≤ 1-y := by grind
    have hpos := Rat.mul_nonneg hy' hi.1
    have hupper := Rat.mul_le_mul_of_nonneg_right (a := 1-y) (b := 1) (c := P) (by grind) hi.1
    have hbound := Rat.mul_le_mul_of_nonneg_left hi.2.1 hy.1
    constructor
    · exact hpos
    constructor
    · grind
    · grind

#print axioms unionBoundProduct
