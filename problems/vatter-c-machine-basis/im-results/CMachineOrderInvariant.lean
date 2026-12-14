import Std

namespace CMachineOrderInvariant

/-- The order induced by a container on a selected set of old entries. -/
def project (xs selected : List Nat) : List Nat :=
  xs.filter (fun x => x ∈ selected)

/-- Inserting a new entry outside the selected set preserves the projected order. -/
theorem project_insert (xs selected : List Nat) (i z : Nat)
    (hz : z ∉ selected) :
    project (xs.take i ++ z :: xs.drop i) selected = project xs selected := by
  induction xs generalizing i with
  | nil => simp [project, hz]
  | cons a xs ih =>
    cases i with
    | zero => simp [project, hz]
    | succ i =>
      rw [List.take_succ_cons, List.drop_succ_cons]
      simp only [List.cons_append]
      change project (a :: (xs.take i ++ z :: xs.drop i)) selected = project (a :: xs) selected
      by_cases ha : a ∈ selected
      · simpa [project, ha] using ih i
      · simpa [project, ha] using ih i

/-- Deleting an entry outside the selected set preserves the projected order. -/
theorem project_erase_not_selected (xs selected : List Nat) (z : Nat)
    (hz : z ∉ selected) :
    project (xs.erase z) selected = project xs selected := by
  induction xs with
  | nil => simp [project]
  | cons a xs ih =>
    by_cases h : a = z
    · subst a
      simp [project, hz]
    · have hb : ¬(a == z) = true := by simp [h]
      rw [List.erase_cons_tail hb]
      by_cases ha : a ∈ selected
      · simpa [project, ha] using ih
      · simpa [project, ha] using ih

end CMachineOrderInvariant
