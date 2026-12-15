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
no nonempty subfamily has every edge occurring an even number of times. -/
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

inductive PortGraphEdge (n m : Nat) where
  | port : Fin n → Fin m → PortGraphEdge n m
  | bb : Fin m → Fin m → PortGraphEdge n m
  | marked : Fin n → Fin n → PortGraphEdge n m
  deriving DecidableEq

def fourCycle {n m : Nat} (a b : Fin n) (u v : Fin m) : List (PortGraphEdge n m) :=
  [.port a u, .bb u v, .port b v, .marked a b]

theorem fourCycle_nodup {n m : Nat} {a b : Fin n} {u v : Fin m}
    (hab : a ≠ b) (huv : u ≠ v) :
    (fourCycle a b u v).Nodup := by
  simp [fourCycle, hab, huv]

theorem four_cycle_has_private_marked_edge
    {n m : Nat} (a b : Fin n → Fin n) (u v : Fin n → Fin m)
    (hpair : ∀ i j, a i = a j → b i = b j → i = j) :
    ∀ i j, PortGraphEdge.marked (a i) (b i) ∈ fourCycle (a j) (b j) (u j) (v j) → i = j := by
  intro i j h
  simp [fourCycle] at h
  exact hpair i j h.1 h.2

theorem zero_cost_four_cycles_independent
    {n m : Nat} (a b : Fin n → Fin n) (u v : Fin n → Fin m)
    (hpair : ∀ i j, a i = a j → b i = b j → i = j)
    (I : List (Fin n)) (hI : I.Nodup)
    (heven : ∀ e : PortGraphEdge n m,
      List.countP (fun i => decide (e ∈ fourCycle (a i) (b i) (u i) (v i))) I % 2 = 0) :
    I = [] := by
  apply private_edge_cycles_independent
    (cycles := fun i => fourCycle (a i) (b i) (u i) (v i))
    (privateEdge := fun i => PortGraphEdge.marked (a i) (b i))
    (I := I) hI heven
  · intro i
    simp [fourCycle]
  · exact four_cycle_has_private_marked_edge a b u v hpair

#print axioms countP_unique_of_nodup
#print axioms private_edge_cycles_independent
#print axioms fourCycle_nodup
#print axioms four_cycle_has_private_marked_edge
#print axioms zero_cost_four_cycles_independent

end ZeroCostCycle147
