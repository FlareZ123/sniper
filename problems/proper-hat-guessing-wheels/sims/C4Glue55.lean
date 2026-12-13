import Std
namespace C4Glue55

variable {Q : Type} [DecidableEq Q]

/-- Canonical view order: (b,d) on A,C and (a,c) on B,D. -/
structure Strategy (Q : Type) where
  A : Q → Q → List Q
  B : Q → Q → List Q
  C : Q → Q → List Q
  D : Q → Q → List Q

def proper (a b c d : Q) : Prop := a ≠ b ∧ a ≠ d ∧ c ≠ b ∧ c ≠ d

def wins (S : Strategy Q) (a b c d : Q) : Prop :=
  a ∈ S.A b d ∨ b ∈ S.B a c ∨ c ∈ S.C b d ∨ d ∈ S.D a c

def legalList (s : Nat) (x y : Q) (L : List Q) : Prop :=
  L.length ≤ s ∧ x ∉ L ∧ y ∉ L

def legal (s : Nat) (S : Strategy Q) : Prop :=
  ∀ x y, legalList s x y (S.A x y) ∧ legalList s x y (S.B x y) ∧
    legalList s x y (S.C x y) ∧ legalList s x y (S.D x y)

def sameRepeated (E O : Strategy Q) : Prop :=
  ∀ x, E.A x x = O.A x x ∧ E.B x x = O.B x x ∧
    E.C x x = O.C x x ∧ E.D x x = O.D x x

def glue (t : Q) (E O : Strategy Q) : Strategy Q :=
  { A := fun b d => if b = t ∨ d = t then O.A b d else E.A b d
    B := fun a c => if a = t ∨ c = t then E.B a c else O.B a c
    C := fun b d => if b = t ∨ d = t then O.C b d else E.C b d
    D := fun a c => if a = t ∨ c = t then E.D a c else O.D a c }

theorem glue_legal {s : Nat} {t : Q} {E O : Strategy Q}
    (hE : legal s E) (hO : legal s O) : legal s (glue t E O) := by
  intro x y
  obtain ⟨ea,eb,ec,ed⟩ := hE x y
  obtain ⟨oa,ob,oc,od⟩ := hO x y
  by_cases h : x=t ∨ y=t
  · simpa [glue,h] using And.intro oa (And.intro eb (And.intro oc ed))
  · simpa [glue,h] using And.intro ea (And.intro ob (And.intro ec od))

theorem glue_repeat {t : Q} {E O : Strategy Q} (h : sameRepeated E O) :
    sameRepeated (glue t E O) E := by
  intro x
  obtain ⟨ha,hb,hc,hd⟩ := h x
  simp [glue,ha,hb,hc,hd]

theorem glue_covers {t : Q} {E O : Strategy Q} (hr : sameRepeated E O)
    (he : ∀ a b c d, proper a b c d → (a=t ∨ c=t ∨ a=c ∨ b=d) → wins E a b c d)
    (ho : ∀ a b c d, proper a b c d → (b=t ∨ d=t ∨ a=c ∨ b=d) → wins O a b c d)
    (a b c d : Q) (hp : proper a b c d)
    (hd : a=t ∨ b=t ∨ c=t ∨ d=t ∨ a=c ∨ b=d) : wins (glue t E O) a b c d := by
  obtain ⟨hab,had,hcb,hcd⟩ := hp
  have hp : proper a b c d := ⟨hab,had,hcb,hcd⟩
  by_cases hE : a=t ∨ c=t
  · have hO : ¬ (b=t ∨ d=t) := by
      intro h; rcases hE with rfl | rfl <;> rcases h with rfl | rfl <;> contradiction
    have hw := he a b c d hp (hE.elim Or.inl (fun h => Or.inr (Or.inl h)))
    simpa [wins,glue,hE,hO] using hw
  · by_cases hO : b=t ∨ d=t
    · have hw := ho a b c d hp (hO.elim Or.inl (fun h => Or.inr (Or.inl h)))
      simpa [wins,glue,hE,hO] using hw
    · have hR : a=c ∨ b=d := by
        rcases hd with h|h|h|h|h|h
        · exact False.elim (hE (Or.inl h))
        · exact False.elim (hO (Or.inl h))
        · exact False.elim (hE (Or.inr h))
        · exact False.elim (hO (Or.inr h))
        · exact Or.inl h
        · exact Or.inr h
      rcases hR with h|h
      · subst c
        obtain ⟨_,hb,_,hd⟩ := hr a
        have hw := he a b a d hp (Or.inr (Or.inr (Or.inl rfl)))
        simpa [wins,glue,hE,hO,hb,hd] using hw
      · subst d
        obtain ⟨ha,_,hc,_⟩ := hr b
        have hw := ho a b c b hp (Or.inr (Or.inr (Or.inr rfl)))
        simpa [wins,glue,hE,hO,ha,hc] using hw

theorem glue_selected_even {s : Nat} {t : Q} {E O : Strategy Q}
    (he : legal s E) (ho : legal s O) (b d : Q) :
    (t ∈ (glue t E O).A b d ↔ t ∈ E.A b d) ∧
    (t ∈ (glue t E O).C b d ↔ t ∈ E.C b d) := by
  obtain ⟨ea,_,ec,_⟩ := he b d
  obtain ⟨oa,_,oc,_⟩ := ho b d
  by_cases h : b=t ∨ d=t
  · rcases h with rfl|rfl <;> simp_all [glue,legalList]
  · simp [glue,h]

theorem glue_selected_odd {s : Nat} {t : Q} {E O : Strategy Q}
    (he : legal s E) (ho : legal s O) (a c : Q) :
    (t ∈ (glue t E O).B a c ↔ t ∈ O.B a c) ∧
    (t ∈ (glue t E O).D a c ↔ t ∈ O.D a c) := by
  obtain ⟨_,eb,_,ed⟩ := he a c
  obtain ⟨_,ob,_,od⟩ := ho a c
  by_cases h : a=t ∨ c=t
  · rcases h with rfl|rfl <;> simp_all [glue,legalList]
  · simp [glue,h]

#print axioms glue_legal
#print axioms glue_repeat
#print axioms glue_covers
#print axioms glue_selected_even
#print axioms glue_selected_odd
end C4Glue55
