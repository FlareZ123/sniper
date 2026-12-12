import Std

universe u

inductive Reach {Alpha : Type u} (adj : Alpha → Alpha → Prop) : Alpha → Alpha → Prop where
  | refl (a : Alpha) : Reach adj a a
  | step {a b c : Alpha} : Reach adj a b → adj b c → Reach adj a c

def Reachable {Alpha : Type u} (src : Alpha → Prop)
    (adj : Alpha → Alpha → Prop) (v : Alpha) : Prop :=
  ∃ u, src u ∧ Reach adj u v

/-- A directed graph has no source-to-sink path iff its reachable region
    is a forward-closed cut containing every source and avoiding every sink. -/
theorem noPath_iff_closedCut {Alpha : Type u}
    (src sink : Alpha → Prop) (adj : Alpha → Alpha → Prop) :
    (∀ u v, src u → Reach adj u v → ¬ sink v) ↔
    ∃ S : Alpha → Prop,
      (∀ u, src u → S u) ∧
      (∀ u v, S u → adj u v → S v) ∧
      (∀ v, S v → ¬ sink v) := by
  constructor
  · intro h
    refine ⟨Reachable src adj, ?_, ?_, ?_⟩
    · intro u hu
      exact ⟨u, hu, Reach.refl u⟩
    · intro u v hu huv
      cases hu with
      | intro w hw =>
        cases hw with
        | intro hw hreach =>
          exact ⟨w, hw, Reach.step hreach huv⟩
    · intro v hv
      cases hv with
      | intro u hu =>
        cases hu with
        | intro hu hreach =>
          exact h u v hu hreach
  · intro h
    cases h with
    | intro S hS =>
      cases hS with
      | intro hsrc hS =>
        cases hS with
        | intro hclosed hsink =>
          intro u v hu hreach
          have hSv : S v := by
            induction hreach with
            | refl a => exact hsrc a hu
            | step hreach hEdge ih => exact hclosed _ _ ih hEdge
          exact hsink v hSv

example {d : Nat} (src sink : Fin d → Prop)
    (adj : Fin d → Fin d → Prop) :
    (∀ u v, src u → Reach adj u v → ¬ sink v) ↔
    ∃ S : Fin d → Prop,
      (∀ u, src u → S u) ∧
      (∀ u v, S u → adj u v → S v) ∧
      (∀ v, S v → ¬ sink v) :=
  noPath_iff_closedCut src sink adj
