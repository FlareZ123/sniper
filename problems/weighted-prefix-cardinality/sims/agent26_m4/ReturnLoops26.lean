import Std

namespace ReturnLoops26

/-- The factor list makes a nonempty first return to the designated state. -/
def FirstReturn (step : S → A → S) (r : S) (xs : List A) : Prop :=
  xs ≠ [] ∧ xs.foldl step r = r ∧
  ∀ k, 0 < k → k < xs.length → (xs.take k).foldl step r ≠ r

theorem firstReturn_pos {step : S → A → S} {r : S} {xs : List A}
    (h : FirstReturn step r xs) : 0 < xs.length := by
  have hn := h.1
  cases xs with
  | nil => exact False.elim (hn rfl)
  | cons x xs => simp

/-- If two first-return lists begin the same factor stream, they coincide. -/
theorem firstReturn_head_unique {step : S → A → S} {r : S}
    {xs ys us vs : List A}
    (hx : FirstReturn step r xs) (hy : FirstReturn step r ys)
    (h : xs ++ us = ys ++ vs) : xs = ys := by
  rcases Nat.le_total xs.length ys.length with hle | hle
  · have ht := congrArg (List.take xs.length) h
    rw [List.take_append_of_le_length (Nat.le_refl _), List.take_length,
      List.take_append_of_le_length hle] at ht
    have heq : xs.length = ys.length := by
      apply Classical.byContradiction
      intro hn
      have hlt : xs.length < ys.length := Nat.lt_of_le_of_ne hle hn
      exact hy.2.2 xs.length (firstReturn_pos hx) hlt (by rw [← ht]; exact hx.2.1)
    rw [heq, List.take_length] at ht
    exact ht
  · have ht := congrArg (List.take ys.length) h.symm
    rw [List.take_append_of_le_length (Nat.le_refl _), List.take_length,
      List.take_append_of_le_length hle] at ht
    have heq : ys.length = xs.length := by
      apply Classical.byContradiction
      intro hn
      have hlt : ys.length < xs.length := Nat.lt_of_le_of_ne hle hn
      exact hx.2.2 ys.length (firstReturn_pos hy) hlt (by rw [← ht]; exact hy.2.1)
    rw [heq, List.take_length] at ht
    exact ht.symm

/-- The first-return factor-list dictionary is prefix-free, and hence its
    factor streams have unique decomposition. -/
theorem firstReturn_flatten_injective {step : S → A → S} {r : S}
    (L M : List (List A))
    (hL : ∀ x ∈ L, FirstReturn step r x)
    (hM : ∀ x ∈ M, FirstReturn step r x)
    (h : L.flatten = M.flatten) : L = M := by
  induction L generalizing M with
  | nil =>
    cases M with
    | nil => rfl
    | cons y ys =>
      have hy := hM y (by simp)
      simp at h
      exact False.elim (hy.1 h.1)
  | cons x xs ih =>
    cases M with
    | nil =>
      have hx := hL x (by simp)
      simp at h
      exact False.elim (hx.1 h.1)
    | cons y ys =>
      have hx := hL x (by simp)
      have hy := hM y (by simp)
      simp only [List.flatten_cons] at h
      have hxy := firstReturn_head_unique hx hy h
      subst y
      have ht : xs.flatten = ys.flatten := List.append_cancel_left h
      have htail := ih ys (fun z hz => hL z (by simp [hz]))
        (fun z hz => hM z (by simp [hz])) ht
      rw [htail]

/-- Distinct first-return lists cannot commute under concatenation. -/
theorem firstReturn_commute {step : S → A → S} {r : S}
    {xs ys : List A} (hx : FirstReturn step r xs)
    (hy : FirstReturn step r ys) (h : xs ++ ys = ys ++ xs) : xs = ys :=
  firstReturn_head_unique hx hy h

#print axioms firstReturn_pos
#print axioms firstReturn_head_unique
#print axioms firstReturn_flatten_injective
#print axioms firstReturn_commute
end ReturnLoops26
