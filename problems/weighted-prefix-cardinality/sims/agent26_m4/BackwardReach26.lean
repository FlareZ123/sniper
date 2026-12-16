import Std

namespace BackwardReach26

inductive Pre {S : Type} (bad : S → Prop) (step : S → S → Prop) : S → Prop
  | badState {s} : bad s → Pre bad step s
  | prev {s t} : step s t → Pre bad step t → Pre bad step s

theorem backward_sound {S : Type} {bad : S → Prop} {step : S → S → Prop}
    {R : S → Prop} (closed : ∀ s t, R s → step s t → R t)
    (avoid : ∀ s, bad s → ¬ R s) {s : S} (h : Pre bad step s) : ¬ R s := by
  induction h with
  | badState hb => exact avoid _ hb
  | prev hst _ ih => exact fun hs => ih (closed _ _ hs hst)

theorem backward_mono {S : Type} {bad₁ bad₂ : S → Prop}
    {step₁ step₂ : S → S → Prop}
    (hb : ∀ s, bad₁ s → bad₂ s)
    (he : ∀ s t, step₁ s t → step₂ s t) {s : S} :
    Pre bad₁ step₁ s → Pre bad₂ step₂ s := by
  intro h
  induction h with
  | badState h => exact Pre.badState (hb _ h)
  | prev hst _ ih => exact Pre.prev (he _ _ hst) ih

theorem least_backward {S : Type} {bad P : S → Prop} {step : S → S → Prop}
    (hb : ∀ s, bad s → P s) (hp : ∀ s t, step s t → P t → P s)
    {s : S} (h : Pre bad step s) : P s := by
  induction h with
  | badState h => exact hb _ h
  | prev hst _ ih => exact hp _ _ hst ih

theorem conditional_word_eliminate {S : Type} {R bad : S → Prop}
    {step : S → S → Prop} {selected : Prop} {s t : S}
    (hs : R s) (hbad : Pre bad step t)
    (closed : ∀ u v, R u → step u v → R v)
    (avoid : ∀ u, bad u → ¬ R u)
    (newTransition : selected → R s → R t) : ¬ selected := by
  intro hx
  exact backward_sound closed avoid hbad (newTransition hx hs)

end BackwardReach26
#print axioms BackwardReach26.backward_sound
#print axioms BackwardReach26.backward_mono
#print axioms BackwardReach26.least_backward
#print axioms BackwardReach26.conditional_word_eliminate
