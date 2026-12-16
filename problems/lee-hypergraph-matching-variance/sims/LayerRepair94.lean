import Std
namespace LayerRepair94

abbrev Edge := List Nat
-- The selected child position is written first; tails keep repeated labels.
def Disjoint (S T : Edge) : Prop := ∀ x, x ∈ S → x ∉ T
def HasPair (S : Edge) (x y : Nat) : Prop := x ≠ y ∧ x ∈ S ∧ y ∈ S
def LinearPair (S T : Edge) : Prop := ∀ x y, HasPair S x y → ¬ HasPair T x y
def Shadow (F : List Edge) (x y : Nat) : Prop := ∃ S ∈ F, HasPair S x y

theorem swap_pair_fresh (S : Edge) (v w x y : Nat) (h : HasPair (w::S) x y) :
    HasPair (v::S) x y ∨ (x=w ∧ y ∈ S) ∨ (y=w ∧ x ∈ S) := by
  rcases h with ⟨hne,hx,hy⟩
  simp only [List.mem_cons] at hx hy
  rcases hx with rfl | hx <;> rcases hy with he | hy
  · exact False.elim (hne he.symm)
  · exact Or.inr (Or.inl ⟨rfl,hy⟩)
  · exact Or.inr (Or.inr ⟨he,hx⟩)
  · exact Or.inl ⟨hne,List.mem_cons_of_mem _ hx,List.mem_cons_of_mem _ hy⟩

theorem no_new_shadow_pair (F : List Edge) (S : Edge) (v w x y : Nat)
    (hf : ∀ a ∈ S, ¬ Shadow F w a ∧ ¬ Shadow F a w)
    (h : HasPair (w::S) x y) (hs : Shadow F x y) : HasPair (v::S) x y := by
  rcases swap_pair_fresh S v w x y h with h | ⟨rfl, hy⟩ | ⟨rfl, hx⟩
  · exact h
  · exact False.elim ((hf _ hy).1 hs)
  · exact False.elim ((hf _ hx).2 hs)

-- Partner T has no duplicate w. Even if S repeats v, the changed slots
-- share at most v, never a pair of distinct labels.
theorem swapped_slots_linear (S T : Edge) (v w : Nat)
    (hd : Disjoint (v::S) (w::T)) (hw : w ∉ T) : LinearPair (w::S) (v::T) := by
  have hcommon : ∀ x, x ∈ w::S → x ∈ v::T → x=v := by
    intro x hS hT
    simp only [List.mem_cons] at hS hT
    rcases hT with rfl | hT
    · rfl
    rcases hS with rfl | hS
    · exact False.elim (hw hT)
    · exact False.elim (hd x (List.mem_cons_of_mem _ hS) (List.mem_cons_of_mem _ hT))
  intro x y hx hy
  exact hx.1 ((hcommon _ hx.2.1 hy.2.1).trans (hcommon _ hx.2.2 hy.2.2).symm)

-- The removed position loses exactly its old duplicate pairs.
def repeats : Edge → Nat
  | [] => 0
  | v::S => S.count v + repeats S

theorem swap_repeat_bound (S : Edge) (v w : Nat) (hw : w ∉ S) :
    repeats (w::S) + S.count v = repeats (v::S) := by
  simp [repeats, List.count_eq_zero_of_not_mem hw, Nat.add_comm]

theorem mark_union_swap (S T : Edge) (v w x : Nat) :
    x ∈ (w::S) ++ (v::T) ↔ x ∈ (v::S) ++ (w::T) := by
  simp only [List.mem_append,List.mem_cons]
  grind

theorem marked_free_disjoint (S R : Edge) (v w : Nat)
    (hd : Disjoint (v::S) R) (hw : w ∉ R) : Disjoint (w::S) R := by
  intro x hx
  simp only [List.mem_cons] at hx
  rcases hx with rfl | hx
  · exact hw
  · exact hd _ (List.mem_cons_of_mem _ hx)

-- Labelled stub transpositions are involutions.
def swap {α : Type} (f : Nat → α) (i j : Nat) : Nat → α :=
  fun p => if p=i then f j else if p=j then f i else f p

theorem swap_involutive {α : Type} (f : Nat → α) (i j : Nat) :
    swap (swap f i j) i j = f := by
  funext p
  by_cases hij : i=j
  · subst j
    by_cases h : p=i <;> simp [swap,h]
  · by_cases hi : p=i
    · subst p; simp [swap,hij,Ne.symm hij]
    · by_cases hj : p=j
      · subst p; simp [swap,hij,Ne.symm hij]
      · simp [swap,hi,hj]

def perform {α : Type} (f : Nat → α) (L : List (Nat×Nat)) : Nat → α :=
  L.foldl (fun g p => swap g p.1 p.2) f

theorem recover {α : Type} (f : Nat → α) (L : List (Nat×Nat)) :
    perform (perform f L) L.reverse = f := by
  induction L generalizing f with
  | nil => rfl
  | cons p L ih =>
    simp only [perform,List.foldl_cons,List.reverse_cons,List.foldl_append]
    change swap (perform (perform (swap f p.1 p.2) L) L.reverse) p.1 p.2 = f
    rw [ih,swap_involutive]

#print axioms swap_pair_fresh
#print axioms no_new_shadow_pair
#print axioms swapped_slots_linear
#print axioms swap_repeat_bound
#print axioms mark_union_swap
#print axioms marked_free_disjoint
#print axioms recover
end LayerRepair94
