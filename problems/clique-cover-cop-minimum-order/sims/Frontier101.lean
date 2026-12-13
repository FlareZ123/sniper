import Std
/- Abstract transport of projected losing witnesses and minimum splits.
   No decidability or finiteness is needed for the response implications. -/
namespace Frontier101
variable {A B C : Type}

def Two {α : Type} (P : α → Prop) := ∃ i j, i ≠ j ∧ P i ∧ P j

theorem two_of_blocks {α β : Type} [Nonempty β] (P : α → Prop) (E : β → α → Prop)
    (block : ∀ a, ∃ b, E b a) (esc : ∀ b, ∃ a, P a ∧ ¬ E b a) :
    Two P := by
  obtain ⟨b⟩ := ‹Nonempty β›
  obtain ⟨a,ha,_⟩ := esc b
  obtain ⟨c,hc⟩ := block a
  obtain ⟨d,hd,hcd⟩ := esc c
  exact ⟨a,d,fun h => hcd (h ▸ hc),ha,hd⟩

-- U,V are the cross incidences into A. X is the ternary loss relation at A.
-- Y,Z are existential projections for a robber in B or C against an A cop.
theorem projected_points [Nonempty C] (U : B → A → Prop) (V : C → A → Prop)
    (X : B → C → A → Prop) (Y : A → B → Prop)
    (positive : ∀ a, ∃ j, V j a) (safe : ∀ w j a, X w j a → ¬ V j a)
    (ordinary : ∀ x r w, Y x r → U w x → ∀ j, ∃ a, U r a ∧ X w j a)
    (x : A) (r w : B) (h : Y x r) (g : U w x) :
    Two (fun a => (∃ j, X w j a) ∧ U r a) := by
  apply two_of_blocks _ V positive
  intro j
  obtain ⟨a,e,t⟩ := ordinary x r w h g j
  exact ⟨a,⟨⟨j,t⟩,e⟩,safe w j a t⟩

theorem projected_columns (U : B → A → Prop) (V : C → A → Prop)
    (X : B → C → A → Prop) (Y : A → B → Prop) (Z : A → C → Prop)
    (ordinary : ∀ w j a x, X w j a → U w x → Two (fun r => Y x r ∧ U r a))
    (rotate : ∀ w j a x, X w j a → U w x → ∃ t, Z x t ∧ V t a)
    (w : B) (a x : A) (h : ∃ j, X w j a) (g : U w x) :
    Two (fun r => Y x r ∧ U r a) ∧ (∃ t, Z x t ∧ V t a) := by
  obtain ⟨j,t⟩ := h
  exact ⟨ordinary w j a x t g, rotate w j a x t g⟩

-- If all but one pivot point are covered by the opposite guard, it is forced.
theorem pivot (U : B → A → Prop) (V : C → A → Prop)
    (X : B → C → A → Prop) (Y : A → B → Prop)
    (safe : ∀ w j a, X w j a → ¬ U w a ∧ ¬ V j a)
    (ordinary : ∀ x r w, Y x r → U w x → ∀ j, ∃ a, U r a ∧ X w j a)
    (x a : A) (r w : B) (j : C) (h : Y x r) (g : U w x)
    (cover : ∀ d, U r d → d ≠ a → V j d) : ¬ U w a ∧ X w j a := by
  obtain ⟨d,e,t⟩ := ordinary x r w h g j
  have hd : d = a := by
    apply Classical.byContradiction
    intro hn
    exact (safe w j d t).2 (cover d e hn)
  subst d
  exact ⟨(safe w j a t).1,t⟩

-- m is the least degree between equal 9-cores, l the least from the other core.
theorem split (m l : Nat) (p : 2 ≤ m) (q : 2 ≤ l)
    (hi : min m l ≤ 4)
    (a2 : m ≠ 2) (b2 : 3 ≤ m → l ≠ 2)
    (a3 : 3 ≤ l → m ≠ 3) (b3 : 4 ≤ m → l ≠ 3)
    (a4 : 4 ≤ l → m ≠ 4) (b4 : 5 ≤ m → l ≠ 4) : False := by
  omega

theorem sizes (a b c : Nat) (lo : 9 ≤ a) (ab : a ≤ b) (bc : b ≤ c)
    (hi : a + b + c ≤ 29) (prev : 28 ≤ a + b + c) :
    a = 9 ∧ ((b = 9 ∧ (c = 10 ∨ c = 11)) ∨ (b = 10 ∧ c = 10)) := by
  omega

#print axioms two_of_blocks
#print axioms projected_points
#print axioms projected_columns
#print axioms pivot
#print axioms split
#print axioms sizes
end Frontier101
