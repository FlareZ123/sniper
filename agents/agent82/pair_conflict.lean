import Std

universe u v

inductive Reachable {State : Type u} {Edge : Type v}
    (step : Set Edge -> State -> State -> Prop)
    (edges : Set Edge) (start : State) : State -> Prop where
  | refl : Reachable step edges start start
  | tail {mid dst : State} :
      Reachable step edges start mid -> step edges mid dst ->
      Reachable step edges start dst

def AddPair {Edge : Type v} (edges : Set Edge) (e f : Edge) : Set Edge :=
  {x | x = e \/ x = f \/ x ∈ edges}

def NoImprovement {State : Type u} {Edge : Type v}
    (step : Set Edge -> State -> State -> Prop)
    (edges : Set Edge) (start : State) (score : State -> Nat) (bound : Nat) : Prop :=
  ∀ x, Reachable step edges start x -> score x ≤ bound

def PairConflict {State : Type u} {Edge : Type v}
    (step : Set Edge -> State -> State -> Prop)
    (edges : Set Edge) (start : State) (score : State -> Nat) (bound : Nat)
    (e f : Edge) : Prop :=
  ∃ x, Reachable step (AddPair edges e f) start x ∧ bound < score x

theorem reachable_mono {State : Type u} {Edge : Type v}
    {step : Set Edge -> State -> State -> Prop}
    (step_mono : ∀ {E F : Set Edge} {x y : State}, E ⊆ F -> step E x y -> step F x y)
    {E F : Set Edge} {x y : State} (hEF : E ⊆ F)
    (h : Reachable step E x y) : Reachable step F x y := by
  induction h with
  | refl => exact Reachable.refl
  | tail hpath hstep ih => exact Reachable.tail ih (step_mono hEF hstep)

theorem pair_conflict_forbidden {State : Type u} {Edge : Type v}
    {step : Set Edge -> State -> State -> Prop}
    (step_mono : ∀ {E F : Set Edge} {x y : State}, E ⊆ F -> step E x y -> step F x y)
    {U H : Set Edge} {start : State} {score : State -> Nat} {bound : Nat}
    {e f : Edge} (hU : U ⊆ H) (he : e ∈ H) (hf : f ∈ H)
    (hNo : NoImprovement step H start score bound)
    (hConflict : PairConflict step U start score bound e f) : False := by
  rcases hConflict with ⟨x, hpath, hscore⟩
  have hExt : AddPair U e f ⊆ H := by
    intro z hz
    rcases hz with h | h | h
    · subst z
      exact he
    · subst z
      exact hf
    · exact hU h
  have hpath' : Reachable step H start x := reachable_mono step_mono hExt hpath
  exact Nat.not_lt_of_ge (hNo x hpath') hscore
