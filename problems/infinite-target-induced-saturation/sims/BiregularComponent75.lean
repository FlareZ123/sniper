import Std

/-!
A reusable kernel lemma for induced-embedding rigidity.
If the image of an induced embedding is closed under adjacency and the
ambient graph is connected, then the embedding is onto its connected
component. The biregular degree argument establishes adjacency-closure.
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
