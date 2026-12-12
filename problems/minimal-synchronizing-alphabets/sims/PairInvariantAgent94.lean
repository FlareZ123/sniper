import Std

namespace RecurrentCycle

/-- Apply the maps of a word in their written order. -/
def run {α : Type} (x : α) : List (α → α) → α
  | [] => x
  | f :: w => run (f x) w

/-- A deletion witness: a relation avoiding the diagonal and closed under
all letters of the subalphabet. -/
def Preserves {α : Type} (R : α → α → Prop) (f : α → α) : Prop :=
  ∀ x y, R x y → R (f x) (f y)

theorem word_preserves {α : Type} (R : α → α → Prop)
    (w : List (α → α)) (h : ∀ f ∈ w, Preserves R f)
    (x y : α) (hxy : R x y) : R (run x w) (run y w) := by
  induction w generalizing x y with
  | nil => exact hxy
  | cons f w ih =>
    exact ih (fun g hg => h g (List.mem_cons_of_mem f hg)) (f x) (f y)
      (h f (List.mem_cons_self) x y hxy)

theorem witness_not_reset {α : Type} (R : α → α → Prop)
    (hirr : ∀ x, ¬ R x x) (x y : α) (hxy : R x y)
    (w : List (α → α)) (h : ∀ f ∈ w, Preserves R f) :
    run x w ≠ run y w := by
  intro heq
  have hw := word_preserves R w h x y hxy
  rw [heq] at hw
  exact hirr _ hw

/-- Pull a relation back along a coloring, as in the transient chain. -/
theorem pullback_preserves {α β : Type} (c : α → β) (R : β → β → Prop)
    (f : α → α) (g : β → β) (hc : ∀ x, c (f x) = g (c x))
    (hg : Preserves R g) : Preserves (fun x y => R (c x) (c y)) f := by
  intro x y hxy
  change R (c (f x)) (c (f y))
  rw [hc x, hc y]
  exact hg _ _ hxy

/-- A reset on a smaller invariant state image can be preceded by a
projection onto that image. -/
theorem reset_after_projection {α : Type} (e : α → α)
    (w : List (α → α)) (q : α) (h : ∀ x, run (e x) w = q) :
    ∀ x, run x (e :: w) = q := h

#print axioms word_preserves
#print axioms witness_not_reset
#print axioms pullback_preserves
#print axioms reset_after_projection

end RecurrentCycle
