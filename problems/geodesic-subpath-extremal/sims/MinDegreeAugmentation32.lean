import Std

/-- The degree of `v` in a finite adjacency predicate. -/
def degree {n : Nat} (adj : Fin n → Fin n → Bool) (v : Fin n) : Nat :=
  List.countP (adj v) (List.ofFn (fun u : Fin n => u))

/-- Degree after deleting `v`: exactly one is lost iff `u) was adjacent to `v`. -/
def deletedDegree {n : Nat} (adj : Fin n → Fin n → Bool)
    (v u : Fin n) : Nat :=
  degree adj u - (if adj u v then 1 else 0)

/-- The generator initializes `mindeg` to `n` and folds the degrees of
    all vertices other than the newly added vertex. -/
def parentMinimum {n : Nat} (adj : Fin n → Fin n → Bool)
    (v : Fin n) : Nat :=
  ((List.ofFn (fun u : Fin n => u)).filter (fun u => decide (u ≠ v))).foldl
    (fun m u => min m (deletedDegree adj v u)) n

theorem degree_le_order {n : Nat} (adj : Fin n → Fin n → Bool) (v : Fin n) :
    degree adj v ≤ n := by
  unfold degree
  exact Nat.le_trans List.countP_le_length (by simp)

theorem deleted_degree_lower {n : Nat} (adj : Fin n → Fin n → Bool)
    (v u : Fin n) (hmin : ∀ x, degree adj v ≤ degree adj x) :
    degree adj v - 1 ≤ deletedDegree adj v u := by
  unfold deletedDegree
  have hdu := hmin u
  cases adj u v <;> simp <;> omega

theorem foldl_min_lower {α : Type} (xs : List α) (f : α → Nat)
    (c init : Nat) (hinit : c ≤ init)
    (hxs : ∀ x, x ∈ xs → c ≤ f x) :
    c ≤ xs.foldl (fun m x => min m (f x)) init := by
  induction xs generalizing init with
  | nil => simpa
  | cons x xs ih =>
      have hx : c ≤ f x := hxs x (by simp)
      have htail : ∀ y, y ∈ xs → c ≤ f y := by
        intro y hy
        exact hxs y (by simp [hy])
      have hnext : c ≤ min init (f x) := (Nat.le_min).2 ⟨hinit, hx⟩
      simpa [List.foldl_cons] using ih (init := min init (f x)) hnext htail

theorem parent_minimum_lower {n : Nat} (adj : Fin n → Fin n → Bool)
    (v : Fin n) (hmin : ∀ x, degree adj v ≤ degree adj x) :
    degree adj v - 1 ≤ parentMinimum adj v := by
  unfold parentMinimum
  apply foldl_min_lower
  · exact Nat.le_trans (Nat.sub_le _ _) (degree_le_order adj v)
  · intro u hu
    exact deleted_degree_lower adj v u hmin

/-- A minimum-degree vertex passes both degree filters of the augmentation:
    every old child degree is at least its degree, and its degree is at most
    one more than the minimum degree after deletion. -/
theorem minimum_degree_augmentation_filters {n : Nat}
    (adj : Fin n → Fin n → Bool) (v : Fin n)
    (hmin : ∀ x, degree adj v ≤ degree adj x) :
    (∀ x, degree adj v ≤ degree adj x) ∧
    degree adj v ≤ parentMinimum adj v + 1 := by
  constructor
  · exact hmin
  · have h := parent_minimum_lower adj v hmin
    omega

/-- K_{1,3}, with center 1 and leaves 0, 2, 3. -/
def k13Adj (i j : Fin 4) : Bool :=
  decide ((i.val = 1 ∧ j.val ≠ 1) ∨ (j.val = 1 ∧ i.val ≠ 1))

example : degree k13Adj (⟨0, by decide⟩ : Fin 4) = 1 := by decide
example : degree k13Adj (⟨1, by decide⟩ : Fin 4) = 3 := by decide
example : degree k13Adj (⟨2, by decide⟩ : Fin 4) = 1 := by decide
example : degree k13Adj (⟨3, by decide⟩ : Fin 4) = 1 := by decide
example : parentMinimum k13Adj (⟨3, by decide⟩ : Fin 4) = 1 := by decide
example : degree k13Adj (⟨3, by decide⟩ : Fin 4) ≤
    parentMinimum k13Adj (⟨3, by decide⟩ : Fin 4) + 1 := by decide

#print axioms degree_le_order
#print axioms deleted_degree_lower
#print axioms parent_minimum_lower
#print axioms minimum_degree_augmentation_filters
