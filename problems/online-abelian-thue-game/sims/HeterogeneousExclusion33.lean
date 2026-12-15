/-! Exact interval-exclusion semantics used by the heterogeneous frozen-run CSP. -/
namespace HeterogeneousExclusion33
structure Option where
  color : Nat
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr
def paletteContains (excluded : Nat → Nat → Bool) (run color : Nat) : Prop :=
  excluded run color = false
def available (excluded : Nat → Nat → Bool) (o : Option) : Prop :=
  ∃ run, o.lo ≤ run ∧ run ≤ o.hi ∧ paletteContains excluded run o.color
def blocked (excluded : Nat → Nat → Bool) (o : Option) : Prop :=
  ∀ run, o.lo ≤ run → run ≤ o.hi → excluded run o.color = true
theorem blocked_iff_not_available (excluded : Nat → Nat → Bool) (o : Option) :
    blocked excluded o ↔ ¬ available excluded o := by
  constructor
  · intro h ha
    rcases ha with ⟨run, hlo, hhi, hp⟩
    have ht := h run hlo hhi
    simp [paletteContains] at hp
    rw [ht] at hp
    contradiction
  · intro h run hlo hhi
    cases he : excluded run o.color with
    | false =>
      exfalso
      apply h
      exact ⟨run, hlo, hhi, he⟩
    | true => rfl
def repairable (excluded : Nat → Nat → Bool) (options : List Option) : Prop :=
  ∀ o, o ∈ options → available excluded o
def obstructed (excluded : Nat → Nat → Bool) (options : List Option) : Prop :=
  ∃ o, o ∈ options ∧ blocked excluded o
theorem repairable_iff_not_obstructed (excluded : Nat → Nat → Bool)
    (options : List Option) :
    repairable excluded options ↔ ¬ obstructed excluded options := by
  constructor
  · intro h ho
    rcases ho with ⟨o, hm, hb⟩
    exact (blocked_iff_not_available excluded o).mp hb (h o hm)
  · intro h o hm
    apply Classical.byContradiction
    intro hn
    apply h
    exact ⟨o, hm, (blocked_iff_not_available excluded o).mpr hn⟩
theorem obstruction_persists
    (E E' : Nat → Nat → Bool)
    (hmono : ∀ run color, E run color = true → E' run color = true)
    (o : Option) (h : blocked E o) : blocked E' o := by
  intro run hlo hhi
  exact hmono run o.color (h run hlo hhi)
end HeterogeneousExclusion33

namespace HeterogeneousExclusion33

def insertAt (w : List Nat) (g c : Nat) : List Nat := w.take g ++ [c] ++ w.drop g

def LocalSurvives (safe : List Nat → Prop) : Nat → List Nat → List Nat → Prop
  | 0, w, _ => safe w
  | n+1, w, P =>
      safe w ∧ ∀ g, g ≤ w.length →
        ∃ c, c ∈ P ∧ LocalSurvives safe n (insertAt w g c) P

theorem localSurvives_mono (safe : List Nat → Prop) :
    ∀ h w P P', (∀ c, c ∈ P → c ∈ P') →
      LocalSurvives safe h w P → LocalSurvives safe h w P' := by
  intro h
  induction h with
  | zero =>
      intro w P P' hsub hs
      exact hs
  | succ h ih =>
      intro w P P' hsub hs
      rcases hs with ⟨hsafe, hmoves⟩
      refine ⟨hsafe, ?_⟩
      intro g hg
      rcases hmoves g hg with ⟨c, hc, hnext⟩
      exact ⟨c, hsub c hc, ih (insertAt w g c) P P' hsub hnext⟩

end HeterogeneousExclusion33


theorem map_insertAt (f : Nat → Nat) (w : List Nat) (g c : Nat) :
    (insertAt w g c).map f = insertAt (w.map f) g (f c) := by
  simp [insertAt, List.map_append]

theorem localSurvives_relabel (safe : List Nat → Prop) (f : Nat → Nat)
    (hinv : ∀ w, safe (w.map f) ↔ safe w) :
    ∀ h w P, LocalSurvives safe h w P ↔
      LocalSurvives safe h (w.map f) (P.map f) := by
  intro h
  induction h with
  | zero =>
      intro w P
      exact hinv w
  | succ h ih =>
      intro w P
      constructor
      · intro hs
        rcases hs with ⟨hsafe, hmoves⟩
        constructor
        · exact (hinv w).mpr hsafe
        · intro g hg
          rcases hmoves g hg with ⟨c, hc, hnext⟩
          refine ⟨f c, List.mem_map.mpr ⟨c, hc, rfl⟩, ?_⟩
          have hrec := (ih (insertAt w g c) P).mp hnext
          simpa [map_insertAt] using hrec
      · intro hs
        rcases hs with ⟨hsafe, hmoves⟩
        constructor
        · exact (hinv w).mp hsafe
        · intro g hg
          rcases hmoves g hg with ⟨c', hc', hnext⟩
          rcases List.mem_map.mp hc' with ⟨c, hc, hfc⟩
          refine ⟨c, hc, ?_⟩
          have hnext' : LocalSurvives safe h ((insertAt w g c).map f) (P.map f) := by
            simpa [map_insertAt, hfc] using hnext
          exact (ih (insertAt w g c) P).mpr hnext'



namespace HeterogeneousExclusion33

def allCutsBlocked (excluded : Nat → Nat → Bool) (cuts : List (List Option)) : Prop :=
  ∀ options, options ∈ cuts → obstructed excluded options

def allCutsUnrepairable (excluded : Nat → Nat → Bool) (cuts : List (List Option)) : Prop :=
  ∀ options, options ∈ cuts → ¬ repairable excluded options

theorem allCutsBlocked_iff_unrepairable (excluded : Nat → Nat → Bool)
    (cuts : List (List Option)) :
    allCutsBlocked excluded cuts ↔ allCutsUnrepairable excluded cuts := by
  constructor
  · intro hb options hm hr
    exact (repairable_iff_not_obstructed excluded options).mp hr (hb options hm)
  · intro hu options hm
    apply Classical.byContradiction
    intro hn
    apply hu options hm
    exact (repairable_iff_not_obstructed excluded options).mpr hn

end HeterogeneousExclusion33



theorem localSurvives_horizon_mono (safe : List Nat → Prop) :
    ∀ h w P, LocalSurvives safe (h+1) w P → LocalSurvives safe h w P := by
  intro h
  induction h with
  | zero =>
      intro w P hs
      exact hs.1
  | succ h ih =>
      intro w P hs
      rcases hs with ⟨hsafe, hmoves⟩
      refine ⟨hsafe, ?_⟩
      intro g hg
      rcases hmoves g hg with ⟨c, hc, hnext⟩
      exact ⟨c, hc, ih (insertAt w g c) P hnext⟩

