import Lean

universe u

inductive Walk {V : Type u} (Adj : V -> V -> Prop) : V -> V -> Prop
  | refl (x : V) : Walk Adj x x
  | step {x y z : V} : Walk Adj x y -> Adj y z -> Walk Adj x z

theorem walk_stays_in_closed_cut
    {V : Type u} (Adj : V -> V -> Prop) (S : V -> Prop)
    (closed : ∀ ⦃x y⦄, S x -> ¬ S y -> ¬ Adj x y)
    {x y : V} (hx : S x) : Walk Adj x y -> S y := by
  intro h
  induction h with
  | refl => exact hx
  | step hxy hyz ih =>
      apply Classical.byContradiction
      intro hy
      exact (closed ih hy) hyz

theorem proper_closed_cut_disconnected
    {V : Type u} (Adj : V -> V -> Prop) (S : V -> Prop)
    (nonempty : ∃ x, S x) (proper : ∃ y, ¬ S y)
    (closed : ∀ ⦃x y⦄, S x -> ¬ S y -> ¬ Adj x y) :
    ∃ x y, ¬ Walk Adj x y := by
  obtain ⟨x, hx⟩ := nonempty
  obtain ⟨y, hy⟩ := proper
  exact ⟨x, y, fun h => hy (walk_stays_in_closed_cut Adj S closed hx h)⟩

#print axioms proper_closed_cut_disconnected
