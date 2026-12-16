import Std

namespace CMachineOrderInvariant

/-- The order induced by a container on a selected set of old entries. -/
def project : List Nat → List Nat → List Nat
  | [], _ => []
  | x :: xs, selected =>
      if selected.contains x then x :: project xs selected else project xs selected

/-- Inserting a new entry outside the selected set preserves the projected order. -/
theorem project_insert (xs selected : List Nat) (i z : Nat)
    (hz : selected.contains z = false) :
    project (xs.take i ++ z :: xs.drop i) selected = project xs selected := by
  have hz' : z ∉ selected := by simpa using hz
  induction xs generalizing i with
  | nil => simp [project, hz']
  | cons a xs ih =>
    cases i with
    | zero => simp [project, hz']
    | succ i =>
      rw [List.take_succ_cons, List.drop_succ_cons]
      simp only [List.cons_append]
      change project (a :: (xs.take i ++ z :: xs.drop i)) selected = project (a :: xs) selected
      simp [project, ih i]

/-- Deleting an entry outside the selected set preserves the projected order. -/
theorem project_erase_not_selected (xs selected : List Nat) (z : Nat)
    (hz : selected.contains z = false) :
    project (xs.erase z) selected = project xs selected := by
  have hz' : z ∉ selected := by simpa using hz
  induction xs with
  | nil => simp [project]
  | cons a xs ih =>
    by_cases h : a = z
    · subst a
      simp [project, hz']
    · have hb : ¬(a == z) = true := by simp [h]
      rw [List.erase_cons_tail hb]
      simp [project, ih]

end CMachineOrderInvariant
