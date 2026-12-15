import Std
set_option autoImplicit false
namespace ZeroCostCycle147

theorem countP_unique_of_nodup
    {α : Type} [DecidableEq α] (P : α → Bool) (a : α)
    (l : List α) (hnd : l.Nodup) (ha : a ∈ l)
    (hP : ∀ x, x ∈ l → (P x = true ↔ x = a)) :
    List.countP P l = 1 := by
  induction l with
  | nil => simp at ha
  | cons x xs ih =>
      have hnd' := List.nodup_cons.mp hnd
      have hnot : x ∉ xs := hnd'.1
      have hxs : xs.Nodup := hnd'.2
      by_cases hxa : x = a
      · subst x
        have hzero : List.countP P xs = 0 := by
          apply List.countP_eq_zero.mpr
          intro y hy hPy
          have hya : y = a := (hP y (by simp [hy])).mp hPy
          subst y
          exact hnot hy
        have hhead : P a = true := (hP a (by simp)).2 rfl
        simp [hzero, hhead]
      · have ha' : a ∈ xs := by
          rcases List.mem_cons.mp ha with h | h
          · exact (hxa h.symm).elim
          · exact h
        have hP' : ∀ y, y ∈ xs → (P y = true ↔ y = a) := by
          intro y hy
          exact hP y (by simp [hy])
        have hzero : P x = false := by
          have hiff := hP x (by simp)
          cases hp : P x with
          | false => rfl
          | true => exact (hxa (hiff.mp hp)).elim
        simp [hzero, ih hxs ha' hP']

/-- Cycles with private edges are linearly independent over F_2:
no nonempty subfamily has every edge occurring an even number of times.
The List records a finite subfamily without relying on Mathlib. -/
theorem private_edge_cycles_independent
    {E : Type} [DecidableEq E] {n : Nat}
    (cycles : Fin n → List E) (privateEdge : Fin n → E)
    (hself : ∀ i, privateEdge i ∈ cycles i)
    (hunique : ∀ i j, privateEdge i ∈ cycles j → i = j)
    (I : List (Fin n)) (hI : I.Nodup)
    (heven : ∀ e : E, List.countP (fun i => decide (e ∈ cycles i)) I % 2 = 0) :
    I = [] := by
  cases I with
  | nil => rfl
  | cons i rest =>
      have hi : i ∈ i :: rest := by simp
      have hP : ∀ j, j ∈ i :: rest →
          (decide (privateEdge i ∈ cycles j) = true ↔ j = i) := by
        intro j hj
        constructor
        · intro hmem
          exact (hunique i j (of_decide_eq_true hmem)).symm
        · intro hji
          subst j
          exact of_decide_eq_true (by simp [hself i])
      have hcount : List.countP (fun j => decide (privateEdge i ∈ cycles j)) (i :: rest) = 1 :=
        countP_unique_of_nodup _ i (i :: rest) hI hi hP
      have hp := heven (privateEdge i)
      rw [hcount] at hp
      omega

#print axioms countP_unique_of_nodup
#print axioms private_edge_cycles_independent

end ZeroCostCycle147
