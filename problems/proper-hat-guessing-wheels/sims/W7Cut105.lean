import Std

namespace W7Cut105

variable {S : Type} (E : Nat → S → S → Prop)

def Closed : Prop := ∃ s a b c d e f : S,
  E 0 s a ∧ E 1 a b ∧ E 2 b c ∧ E 3 c d ∧ E 4 d e ∧ E 5 e f ∧ E 6 f s

def Cut (P Q : S → S → Prop) : Prop :=
  (∀ s a b c, E 0 s a → E 1 a b → E 2 b c → P s c) ∧
  (∀ s c d, P s c → E 3 c d → Q s d) ∧
  (∀ s d e f, E 4 d e → E 5 e f → E 6 f s → ¬ Q s d)

theorem cut_iff_no_closed : (∃ P Q, Cut E P Q) ↔ ¬ Closed E := by
  constructor
  · rintro ⟨P,Q,hp,hq,hn⟩ ⟨s,a,b,c,d,e,f,h0,h1,h2,h3,h4,h5,h6⟩
    exact hn s d e f h4 h5 h6 (hq s c d (hp s a b c h0 h1 h2) h3)
  · intro hn
    let P : S → S → Prop := fun s c => ∃ a b, E 0 s a ∧ E 1 a b ∧ E 2 b c
    let Q : S → S → Prop := fun s d => ∃ c, P s c ∧ E 3 c d
    refine ⟨P,Q,?_,?_,?_⟩
    · intro s a b c h0 h1 h2
      exact ⟨a,b,h0,h1,h2⟩
    · intro s c d hp h3
      exact ⟨c,hp,h3⟩
    · intro s d e f h4 h5 h6 hq
      rcases hq with ⟨c,⟨a,b,h0,h1,h2⟩,h3⟩
      exact hn ⟨s,a,b,c,d,e,f,h0,h1,h2,h3,h4,h5,h6⟩

variable {A : Type} (H : Nat → A → A → A → Prop)

def Edge (i : Nat) (u v : A × A) : Prop :=
  u.2 = v.1 ∧ u.1 ≠ u.2 ∧ v.1 ≠ v.2 ∧ ¬ H i u.1 u.2 v.2

def BadWord : Prop := ∃ a b c d e f g : A,
  g ≠ a ∧ a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ e ∧ e ≠ f ∧ f ≠ g ∧
  ¬ H 0 g a b ∧ ¬ H 1 a b c ∧ ¬ H 2 b c d ∧ ¬ H 3 c d e ∧
  ¬ H 4 d e f ∧ ¬ H 5 e f g ∧ ¬ H 6 f g a

theorem closed_iff_bad_word : Closed (Edge H) ↔ BadWord H := by
  constructor
  · rintro ⟨⟨g,a⟩,⟨a',b⟩,⟨b',c⟩,⟨c',d⟩,⟨d',e⟩,⟨e',f⟩,⟨f',g'⟩,h0,h1,h2,h3,h4,h5,h6⟩
    rcases h0 with ⟨e0,p0,p1,m0⟩
    rcases h1 with ⟨e1,_,p2,m1⟩
    rcases h2 with ⟨e2,_,p3,m2⟩
    rcases h3 with ⟨e3,_,p4,m3⟩
    rcases h4 with ⟨e4,_,p5,m4⟩
    rcases h5 with ⟨e5,_,p6,m5⟩
    rcases h6 with ⟨e6,_,_,m6⟩
    simp only at e0 e1 e2 e3 e4 e5 e6
    subst a'; subst b'; subst c'; subst d'; subst e'; subst f'; subst g'
    exact ⟨a,b,c,d,e,f,g,p0,p1,p2,p3,p4,p5,p6,m0,m1,m2,m3,m4,m5,m6⟩
  · rintro ⟨a,b,c,d,e,f,g,p0,p1,p2,p3,p4,p5,p6,m0,m1,m2,m3,m4,m5,m6⟩
    exact ⟨(g,a),(a,b),(b,c),(c,d),(d,e),(e,f),(f,g),
      ⟨rfl,p0,p1,m0⟩,⟨rfl,p1,p2,m1⟩,⟨rfl,p2,p3,m2⟩,
      ⟨rfl,p3,p4,m3⟩,⟨rfl,p4,p5,m4⟩,⟨rfl,p5,p6,m5⟩,⟨rfl,p6,p0,m6⟩⟩

theorem cut_iff_no_bad_word : (∃ P Q, Cut (Edge H) P Q) ↔ ¬ BadWord H := by
  rw [cut_iff_no_closed, closed_iff_bad_word]

-- Resolution of the two cut literals yields the original seven-hit clause.
theorem three_clause_resolution (A B C P Q : Prop) :
    (A ∨ P) → (¬ P ∨ B ∨ Q) → (C ∨ ¬ Q) → A ∨ B ∨ C := by
  intro h1 h2 h3
  rcases h1 with ha | hp
  · exact Or.inl ha
  rcases h2 with hnp | hb | hq
  · exact False.elim (hnp hp)
  · exact Or.inr (Or.inl hb)
  rcases h3 with hc | hnq
  · exact Or.inr (Or.inr hc)
  · exact False.elim (hnq hq)

#print axioms cut_iff_no_closed
#print axioms closed_iff_bad_word
#print axioms cut_iff_no_bad_word
#print axioms three_clause_resolution

end W7Cut105
