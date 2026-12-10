import Std

namespace StateBranch26

inductive Reach {S : Type} (seed : S → Prop) (step : S → S → Prop) : S → Prop
  | initial {s} : seed s → Reach seed step s
  | next {s t} : Reach seed step s → step s t → Reach seed step t

theorem reach_sound {S : Type} {seed : S → Prop} {step : S → S → Prop}
    {R : S → Prop} (h₀ : ∀ s, seed s → R s)
    (h₁ : ∀ s t, R s → step s t → R t) {s : S}
    (h : Reach seed step s) : R s := by
  induction h with
  | initial hs => exact h₀ _ hs
  | next _ hst ih => exact h₁ _ _ ih hst

theorem incremental_closed {S : Type} {old initNew : S → Prop}
    {oldStep newStep : S → S → Prop}
    (hOld : ∀ s t, old s → oldStep s t → old t) :
    let seed := fun t => old t ∨ initNew t ∨ ∃ s, old s ∧ newStep s t
    let step := fun s t => oldStep s t ∨ newStep s t
    (∀ t, initNew t → Reach seed step t) ∧
    (∀ s t, Reach seed step s → step s t → Reach seed step t) ∧
    (∀ s t, old s → oldStep s t → old t) := by
  dsimp
  refine ⟨?_, ?_, hOld⟩
  · intro t h
    exact Reach.initial (Or.inr (Or.inl h))
  · intro s t h hs
    exact Reach.next h hs

theorem conditional_conflict {S : Type} {seed : S → Prop}
    {step : S → S → Prop} {R bad : S → Prop}
    (h₀ : ∀ s, seed s → R s) (h₁ : ∀ s t, R s → step s t → R t)
    (h₂ : ∀ s, bad s → ¬ R s) {t : S}
    (hr : Reach seed step t) (hb : bad t) : False :=
  h₂ t hb (reach_sound h₀ h₁ hr)

theorem state_split {S : Type} (valid : (S → Prop) → Prop) (s : S)
    (yes : ∀ R, valid R → R s → False)
    (no : ∀ R, valid R → ¬ R s → False) : ∀ R, ¬ valid R := by
  intro R h
  by_cases hs : R s
  · exact yes R h hs
  · exact no R h hs

def selected : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + selected bs

def present (xs : List Bool) : Nat := if xs.all id then 1 else 0

theorem selected_le_length (xs : List Bool) : selected xs ≤ xs.length := by
  induction xs with
  | nil => simp [selected]
  | cons b bs ih => cases b <;> simp [selected] <;> omega

theorem support_lower (xs : List Bool) :
    (selected xs : Int) - (xs.length : Int) + 1 ≤ (present xs : Int) := by
  induction xs with
  | nil => simp [selected, present]
  | cons b bs ih =>
    cases b with
    | false =>
      have h := selected_le_length bs
      simp [selected, present]
      omega
    | true =>
      simp [selected, present] at ih ⊢
      omega

def lowerSum (ss : List (List Bool)) : Int :=
  (ss.map fun xs => (selected xs : Int) - (xs.length : Int) + 1).sum

def actualSum (ss : List (List Bool)) : Int :=
  (ss.map fun xs => (present xs : Int)).sum

theorem mixed_support_row (ss : List (List Bool)) (cap : Int)
    (h : actualSum ss ≤ cap) : lowerSum ss ≤ cap := by
  have h' : lowerSum ss ≤ actualSum ss := by
    induction ss with
    | nil => simp [lowerSum, actualSum]
    | cons xs ss ih =>
      simp [lowerSum, actualSum] at *
      have hx := support_lower xs
      omega
  exact Int.le_trans h' h

end StateBranch26

#print axioms StateBranch26.reach_sound
#print axioms StateBranch26.incremental_closed
#print axioms StateBranch26.conditional_conflict
#print axioms StateBranch26.state_split
#print axioms StateBranch26.support_lower
#print axioms StateBranch26.mixed_support_row
