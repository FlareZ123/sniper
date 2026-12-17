import Std

namespace FiberCriterion15

inductive Walk {α : Type} (edge : α → α → Prop) : α → α → Prop where
  | nil (x : α) : Walk edge x x
  | cons {x y z : α} : edge x y → Walk edge y z → Walk edge x z

theorem Walk.trans {α : Type} {edge : α → α → Prop} {x y z : α}
    (a : Walk edge x y) (b : Walk edge y z) : Walk edge x z := by
  induction a with
  | nil => exact b
  | cons e _ ih => exact .cons e (ih b)

theorem Walk.map {α β : Type} {edge : α → α → Prop} {other : β → β → Prop}
    (f : α → β) (h : ∀ x y, edge x y → Walk other (f x) (f y))
    {x y : α} (w : Walk edge x y) : Walk other (f x) (f y) := by
  induction w with
  | nil => exact .nil _
  | cons e _ ih => exact (h _ _ e).trans ih

theorem Walk.closed {α : Type} {edge : α → α → Prop} {D : α → Prop}
    (h : ∀ x y, D x → edge x y → D y) {x y : α}
    (w : Walk edge x y) (hx : D x) : D y := by
  induction w with
  | nil => exact hx
  | cons e _ ih => exact ih (h _ _ hx e)

-- A nested-chain rep lifts every count walk. This is the abstract
-- graph-theoretic part of the simultaneous-good representative argument.
theorem section_lifts {X C : Type} {global : X → X → Prop}
    {count : C → C → Prop} (p : X → C) (rep : C → X)
    (hr : ∀ c, p (rep c) = c)
    (he : ∀ a b, count a b → Walk global (rep a) (rep b))
    {a b : C} (w : Walk count a b) :
    ∃ x, p x = b ∧ Walk global (rep a) x := by
  exact ⟨rep b, hr b, w.map rep he⟩

-- Exact projected reachable region of a closed SCC with an anchor rep.
-- The manuscript proves the two lifting/projection hypotheses for modules.
theorem projected_sink_exact {X C : Type} {global : X → X → Prop}
    {count : C → C → Prop} (p : X → C) (D : X → Prop) (x : X)
    (hx : D x) (hclosed : ∀ a b, D a → global a b → D b)
    (hproj : ∀ y, D y → Walk count (p x) (p y))
    (hlift : ∀ c, Walk count (p x) c → ∃ y, p y = c ∧ Walk global x y)
    (c : C) : (∃ y, D y ∧ p y = c) ↔ Walk count (p x) c := by
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact hproj y hy
  · intro w
    obtain ⟨y, hp, hwalk⟩ := hlift c w
    exact ⟨y, hwalk.closed hclosed hx, hp⟩

-- The blocked-anchor certificate: if every possible exit is caught by
-- one of the local no-port invariants, the global region cannot be left.
theorem blocked_region {X I : Type} {edge : X → X → Prop}
    (region : X → Prop) (blocked : I → X → Prop)
    (inside : ∀ x y, region x → region y → edge x y →
      ∀ i, blocked i x → blocked i y)
    (exit : ∀ x y, region x → edge x y → ¬ region y →
      ∃ i, ¬ blocked i x)
    {x y : X} (w : Walk edge x y)
    (hx : region x) (hb : ∀ i, blocked i x) : region y := by
  have step : ∀ a b, (region a ∧ ∀ i, blocked i a) → edge a b →
      (region b ∧ ∀ i, blocked i b) := by
    intro a b ha e
    have hbr : region b := by
      apply Classical.byContradiction
      intro hn
      obtain ⟨i, hi⟩ := exit a b ha.1 e hn
      exact hi (ha.2 i)
    exact ⟨hbr, fun i => inside a b ha.1 hbr e i (ha.2 i)⟩
  exact (w.closed step ⟨hx, hb⟩).1

-- Once every source/sink reaches/intersects the same strongly connected
-- anchor core, the entire directed graph is strong.
theorem strong_from_core {X : Type} {edge : X → X → Prop} (core : X → Prop)
    (toCore : ∀ x, ∃ a, core a ∧ Walk edge x a)
    (fromCore : ∀ y, ∃ b, core b ∧ Walk edge b y)
    (coreStrong : ∀ a b, core a → core b → Walk edge a b) :
    ∀ x y, Walk edge x y := by
  intro x y
  obtain ⟨a, ha, xa⟩ := toCore x
  obtain ⟨b, hb, by'⟩ := fromCore y
  exact xa.trans ((coreStrong a b ha hb).trans by')

#print axioms Walk.trans
#print axioms Walk.map
#print axioms Walk.closed
#print axioms section_lifts
#print axioms projected_sink_exact
#print axioms blocked_region
#print axioms strong_from_core
end FiberCriterion15
