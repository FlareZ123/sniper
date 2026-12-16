import Std

namespace Corona37

universe u v

variable {V : Type u} {W : Type v}

def Independent (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ a b, S a → S b → ¬ E a b

def Dominating (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ a, S a ∨ ∃ b, S b ∧ E a b

def ID (E : V → V → Prop) (S : V → Prop) : Prop :=
  Independent E S ∧ Dominating E S

def CartAdj (E : V → V → Prop) (a b : V × W) : Prop :=
  (a.1 = b.1 ∧ a.2 ≠ b.2) ∨ (a.2 = b.2 ∧ E a.1 b.1)

def Proper (E : V → V → Prop) (f : V → W) : Prop :=
  ∀ a b, E a b → f a ≠ f b

theorem transversal_iff (E : V → V → Prop) :
    (∃ S : V × W → Prop, Independent (CartAdj E) S ∧ ∀ a, ∃ c, S (a,c)) ↔
    ∃ f : V → W, Proper E f := by
  constructor
  · rintro ⟨S, hInd, hTotal⟩
    classical
    let f : V → W := fun a => Classical.choose (hTotal a)
    refine ⟨f, ?_⟩
    intro a b hab heq
    have ha : S (a, f a) := Classical.choose_spec (hTotal a)
    have hb : S (b, f b) := Classical.choose_spec (hTotal b)
    exact hInd (a, f a) (b, f b) ha hb (Or.inr ⟨heq, hab⟩)
  · rintro ⟨f, hf⟩
    refine ⟨fun p => p.2 = f p.1, ?_, ?_⟩
    · rintro ⟨a,c⟩ ⟨b,d⟩ hc hd (⟨hab,hcd⟩ | ⟨hcd,hab⟩)
      · change a = b at hab
        change c = f a at hc
        change d = f b at hd
        change c ≠ d at hcd
        subst b
        exact hcd (hc.trans hd.symm)
      · change c = f a at hc
        change d = f b at hd
        change c = d at hcd
        change E a b at hab
        exact hf a b hab (hc.symm.trans (hcd.trans hd))
    · intro a
      exact ⟨f a, rfl⟩

def CoronaAdj (E : V → V → Prop) (F : W → W → Prop) :
    Sum V (V × W) → Sum V (V × W) → Prop
  | .inl a, .inl b => E a b
  | .inl a, .inr (b, _) => a = b
  | .inr (a, _), .inl b => a = b
  | .inr (a, c), .inr (b, d) => a = b ∧ F c d

def Core (S : Sum V (V × W) → Prop) (a : V) : Prop := S (.inl a)

def Private (S : Sum V (V × W) → Prop) (a : V) (c : W) : Prop :=
  S (.inr (a,c))

theorem corona_characterization [Nonempty W]
    (E : V → V → Prop) (F : W → W → Prop)
    (S : Sum V (V × W) → Prop) :
    ID (CoronaAdj E F) S ↔
      Independent E (Core S) ∧
      (∀ a, Core S a → ∀ c, ¬ Private S a c) ∧
      (∀ a, ¬ Core S a → ID F (Private S a)) := by
  classical
  constructor
  · rintro ⟨hInd,hDom⟩
    refine ⟨?_, ?_, ?_⟩
    · intro a b ha hb hab
      exact hInd (.inl a) (.inl b) ha hb hab
    · intro a ha c hc
      exact hInd (.inl a) (.inr (a,c)) ha hc rfl
    · intro a ha
      constructor
      · intro c d hc hd hcd
        exact hInd (.inr (a,c)) (.inr (a,d)) hc hd ⟨rfl,hcd⟩
      · intro c
        rcases hDom (.inr (a,c)) with hc | ⟨b, hb, hab⟩
        · exact Or.inl hc
        · cases b with
          | inl b =>
            change a = b at hab
            subst b
            exact False.elim (ha hb)
          | inr b =>
            rcases b with ⟨b,d⟩
            change a = b ∧ F c d at hab
            rcases hab with ⟨hab,hcd⟩
            subst b
            exact Or.inr ⟨d,hb,hcd⟩
  · rintro ⟨hCore,hEmpty,hPrivate⟩
    constructor
    · intro a b ha hb hab
      cases a with
      | inl a =>
        cases b with
        | inl b => exact hCore a b ha hb hab
        | inr b =>
          rcases b with ⟨b,d⟩
          change a = b at hab
          subst b
          exact hEmpty a ha d hb
      | inr a =>
        rcases a with ⟨a,c⟩
        cases b with
        | inl b =>
          change a = b at hab
          subst b
          exact hEmpty a hb c ha
        | inr b =>
          rcases b with ⟨b,d⟩
          change a = b ∧ F c d at hab
          rcases hab with ⟨hab,hcd⟩
          subst b
          have hNot : ¬ Core S a := fun h => hEmpty a h c ha
          exact (hPrivate a hNot).1 c d ha hb hcd
    · intro a
      cases a with
      | inl a =>
        by_cases ha : Core S a
        · exact Or.inl ha
        · let c : W := Classical.choice inferInstance
          rcases (hPrivate a ha).2 c with hc | ⟨d,hd,_⟩
          · exact Or.inr ⟨.inr (a,c),hc,rfl⟩
          · exact Or.inr ⟨.inr (a,d),hd,rfl⟩
      | inr a =>
        rcases a with ⟨a,c⟩
        by_cases ha : Core S a
        · exact Or.inr ⟨.inl a,ha,rfl⟩
        · rcases (hPrivate a ha).2 c with hc | ⟨d,hd,hcd⟩
          · exact Or.inl hc
          · exact Or.inr ⟨.inr (a,d),hd,⟨rfl,hcd⟩⟩

#print axioms transversal_iff
#print axioms corona_characterization

end Corona37
