import Std

/-!
Reusable kernel lemmas for induced-embedding rigidity.
An adjacency-closed image in a connected graph is the entire component.
The degree-pair arithmetic records the two possible sides for a low-degree
source vertex in a target biregular graph.
-/

universe u v
variable {V : Type u} {W : Type v}

inductive Reachable (adj : W → W → Prop) : W → W → Prop where
  | refl (x : W) : Reachable adj x x
  | step {x y z : W} : Reachable adj x y → adj y z → Reachable adj x z

theorem surjective_of_adjacency_closed
    (adj : W → W → Prop) (f : V → W) (root : V)
    (connected : ∀ y : W, Reachable adj (f root) y)
    (closed : ∀ x y : W, (∃ a : V, f a = x) → adj x y → ∃ b : V, f b = y) :
    ∀ y : W, ∃ b : V, f b = y := by
  intro y
  induction connected y with
  | refl => exact ⟨root, rfl⟩
  | step hxy hyz ih => exact closed _ _ ih hyz

#print axioms surjective_of_adjacency_closed

/-- The two possible target sides for a low-degree source vertex both force
coordinatewise comparison of the source and target biregular degree pairs. -/
theorem degree_pair_comparable
    (r s r' s' : Nat) (hrs : r < s)
    (highImageDegree : s <= s')
    (lowImageCases : r <= r' \/ s <= r') :
    r <= r' /\ s <= s' := by
  rcases lowImageCases with hLow | hSwapped
  · exact ⟨hLow, highImageDegree⟩
  · exact ⟨Nat.le_trans (Nat.le_of_lt hrs) hSwapped, highImageDegree⟩

#print axioms degree_pair_comparable
