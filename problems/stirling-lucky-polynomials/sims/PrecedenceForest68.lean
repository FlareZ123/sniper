import Std
namespace PrecedenceForest68

inductive Reach (a : Nat → Nat) : Nat → Nat → Prop where
  | edge {i j : Nat} : a i ≤ j → j < i → Reach a i j
  | trans {i j k : Nat} : Reach a i j → Reach a j k → Reach a i k

theorem reach_down {a : Nat → Nat} {i j : Nat} (h : Reach a i j) : j < i := by
  induction h with
  | edge _ hj => exact hj
  | trans _ _ h1 h2 => omega

theorem reach_interval {a : Nat → Nat} {i j : Nat} (h : Reach a i j) :
    ∀ k : Nat, j ≤ k → k < i → Reach a i k := by
  induction h with
  | edge ha hj =>
    intro k hjk hki
    exact Reach.edge (Nat.le_trans ha hjk) hki
  | @trans i j m h1 h2 ih1 ih2 =>
    intro k hmk hki
    by_cases hk : j ≤ k
    · exact ih1 k hk hki
    · exact Reach.trans h1 (ih2 k hmk (by omega))

def Closed (a : Nat → Nat) (i j : Nat) : Prop := j = i ∨ Reach a i j

theorem closed_down {a : Nat → Nat} {i j : Nat} (h : Closed a i j) : j ≤ i := by
  rcases h with h | h
  · omega
  · exact Nat.le_of_lt (reach_down h)

theorem closed_trans {a : Nat → Nat} {i j k : Nat} (h1 : Closed a i j)
    (h2 : Closed a j k) : Closed a i k := by
  rcases h1 with hj | hj
  · simpa [hj] using h2
  · rcases h2 with hk | hk
    · exact Or.inr (hk ▸ hj)
    · exact Or.inr (Reach.trans hj hk)

theorem closed_interval {a : Nat → Nat} {i j k : Nat} (h : Closed a i j)
    (hjk : j ≤ k) (hki : k ≤ i) : Closed a i k := by
  by_cases hk : k = i
  · exact Or.inl hk
  · have hh : k < i := by omega
    rcases h with h | h
    · omega
    · exact Or.inr (reach_interval h k hjk hh)

-- If right endpoints are ordered and their descendant sets meet,
-- the earlier interval is contained in the later one.
theorem laminar {a : Nat → Nat} {i j x : Nat} (hij : i ≤ j)
    (hx : Closed a i x) (hy : Closed a j x) :
    ∀ y, Closed a i y → Closed a j y := by
  intro y h
  have hxi := closed_down hx
  exact closed_trans (closed_interval hy hxi hij) h

-- Induced equal-value ancestor order.
def Typed (a d : Nat → Nat) (i j : Nat) : Prop :=
  Reach a i j ∧ d i = d j

theorem typed_trans {a d : Nat → Nat} {i j k : Nat}
    (h1 : Typed a d i j) (h2 : Typed a d j k) : Typed a d i k :=
  ⟨Reach.trans h1.1 h2.1, h1.2.trans h2.2⟩

theorem typed_ancestors_comparable {a d : Nat → Nat} {i j k : Nat}
    (h1 : Typed a d i k) (h2 : Typed a d j k) (hij : i < j) : Typed a d j i := by
  exact ⟨reach_interval h2.1 i (Nat.le_of_lt (reach_down h1.1)) hij,
    h2.2.trans h1.2.symm⟩

#print axioms reach_down
#print axioms reach_interval
#print axioms closed_down
#print axioms closed_trans
#print axioms closed_interval
#print axioms laminar
#print axioms typed_trans
#print axioms typed_ancestors_comparable
end PrecedenceForest68
