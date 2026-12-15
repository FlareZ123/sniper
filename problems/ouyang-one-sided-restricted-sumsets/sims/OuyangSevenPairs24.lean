import Lean

namespace OuyangFinite15

/-- Injective images preserve duplicate-freeness of a list. -/
theorem nodup_map_of_injective {α β : Type} (f : α → β) (hf : Function.Injective f) :
    ∀ l : List α, l.Nodup → (l.map f).Nodup := by
  intro l
  induction l with
  | nil =>
      intro _
      simp
  | cons a t ih =>
      intro h
      have h' := List.nodup_cons.mp h
      rcases h' with ⟨ha, ht⟩
      apply List.nodup_cons.mpr
      constructor
      · intro hm
        rcases List.mem_map.mp hm with ⟨b, hb, hba⟩
        apply ha
        have hEq : b = a := hf hba
        simpa [hEq] using hb
      · exact ih ht

/--
Seven disjoint directed edges contribute fourteen distinct vertices.
For the cyclic step-one graph, take E to be the seven edge starts and
f(x)=x+1; injectivity is translation injectivity and hdisj is exactly
the absence of a three-consecutive-point run.
-/
theorem seven_disjoint_pairs_are_fourteen_distinct
    {α : Type} (f : α → α) (E : List α)
    (hE : E.Nodup) (hcard : E.length = 7)
    (hinj : Function.Injective f)
    (hdisj : ∀ a, a ∈ E → ∀ b, b ∈ E → a ≠ f b) :
    (E ++ E.map f).Nodup ∧ (E ++ E.map f).length = 14 := by
  constructor
  · apply List.nodup_append.mpr
    refine ⟨hE, nodup_map_of_injective f hinj E hE, ?_⟩
    intro a ha b hb
    rcases List.mem_map.mp hb with ⟨c, hc, hcb⟩
    intro hab
    apply (hdisj a ha c hc)
    exact hab.trans hcb.symm
  · calc
      (E ++ E.map f).length = E.length + (E.map f).length := List.length_append
      _ = E.length + E.length := by rw [List.length_map]
      _ = 14 := by omega

end OuyangFinite15
