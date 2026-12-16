/- Abstract minimal-counterexample induction for a rooted-clique coloring state calculus.
   The concrete graph decomposition and finite certificate instantiate the hypotheses.
   No axioms or computational oracles. -/
namespace RootedClosure
universe u
abbrev State (α : Type u) := α → Prop
abbrev Sub (A B : State α) := ∀ ⦃x⦄, A x → B x

def Good (A : State α) (ok : α → Prop) : Prop := ∃ x, A x ∧ ok x

def Robust {α β : Type u} (A : State α) (valid : β → Prop)
    (compatible : β → α → Prop) : Prop :=
  ∀ b, valid b → ∃ x, A x ∧ compatible b x

theorem robust_mono {A B : State α} (h : Sub A B)
    (hr : Robust A valid compatible) : Robust B valid compatible := by
  intro b hb
  obtain ⟨x, hx, hc⟩ := hr b hb
  exact ⟨x, h hx, hc⟩

inductive Obj where
  | empty
  | union (left right : Obj)
  | branch (a b c d : Obj)
  deriving Repr

def sem (zero : State α) (join : State α → State α → State α)
    (branch : State α → State α → State α → State α → State α) : Obj → State α
  | .empty => zero
  | .union a b => join (sem zero join branch a) (sem zero join branch b)
  | .branch a b c d => branch (sem zero join branch a) (sem zero join branch b)
    (sem zero join branch c) (sem zero join branch d)

def Irreducible (R : State α → Prop) (zero : State α)
    (join : State α → State α → State α)
    (branch : State α → State α → State α → State α → State α) : Obj → Prop
  | .empty => True
  | .union a b => Irreducible R zero join branch a ∧ Irreducible R zero join branch b ∧
      (a = .empty ∨ b = .empty ∨ ¬ R (sem zero join branch (.union a b)))
  | .branch a b c d => Irreducible R zero join branch a ∧ Irreducible R zero join branch b ∧
      Irreducible R zero join branch c ∧ Irreducible R zero join branch d ∧
      ¬ R (sem zero join branch (.branch a b c d))

/-- An empty object is represented by `zero`. In all other cases, the finite
    transition is reducible or contains an admissible catalog state. -/
theorem catalog_or_reducible
    (zero : State α) (join : State α → State α → State α)
    (branch : State α → State α → State α → State α → State α)
    (C R : State α → Prop)
    (no_catalog_zero : ∀ A, C A → Sub A zero → False)
    (join_mono : ∀ A A' B B', Sub A A' → Sub B B' → Sub (join A B) (join A' B'))
    (branch_mono : ∀ A A' B B' D D' E E', Sub A A' → Sub B B' → Sub D D' → Sub E E' →
        Sub (branch A B D E) (branch A' B' D' E'))
    (r_mono : ∀ A B, Sub A B → R A → R B)
    (join_zero_l : ∀ A, join zero A = A)
    (join_zero_r : ∀ A, join A zero = A)
    (join_check : ∀ A B, C A → C B → R (join A B) ∨ ∃ D, C D ∧ Sub D (join A B))
    (branch_check : ∀ A B D E, (A = zero ∨ C A) → (B = zero ∨ C B) →
        (D = zero ∨ C D) → (E = zero ∨ C E) →
        R (branch A B D E) ∨ ∃ F, C F ∧ Sub F (branch A B D E))
    (t : Obj) (hir : Irreducible R zero join branch t) :
    sem zero join branch t = zero ∨ ∃ A, C A ∧ Sub A (sem zero join branch t) := by
  induction t with
  | empty => exact Or.inl rfl
  | union a b ia ib =>
    obtain ⟨ha, hb, hr⟩ := hir
    have h1 := ia ha
    have h2 := ib hb
    simp only [sem]
    rcases h1 with h1 | ⟨A,hA,hAs⟩
    · rw [h1, join_zero_l]; exact h2
    rcases h2 with h2 | ⟨B,hB,hBs⟩
    · rw [h2, join_zero_r]; exact Or.inr ⟨A,hA,hAs⟩
    have hm := join_mono A _ B _ hAs hBs
    rcases join_check A B hA hB with hred | ⟨D,hD,hDs⟩
    · have hnot : ¬ R (sem zero join branch (.union a b)) := by
        rcases hr with h | h | h
        · subst a
          have he : Sub A zero := hAs
          -- The catalog may contain a state in zero; then join with empty is harmless.
          exact False.elim (no_catalog_zero A hA he)
        · subst b
          exact False.elim (no_catalog_zero B hB hBs)
        · exact h
      exact False.elim (hnot (r_mono _ _ hm hred))
    · exact Or.inr ⟨D,hD,fun {_} hx => hm (hDs hx)⟩
  | branch a b c d ia ib ic id =>
    obtain ⟨ha,hb,hc,hd,hr⟩ := hir
    have pick (o : Obj) (h : sem zero join branch o = zero ∨
        ∃ A, C A ∧ Sub A (sem zero join branch o)) :
        ∃ A, (A = zero ∨ C A) ∧ Sub A (sem zero join branch o) := by
      rcases h with h | ⟨A,hA,hAs⟩
      · exact ⟨zero,Or.inl rfl,by intro x hx; rw [h]; exact hx⟩
      · exact ⟨A,Or.inr hA,hAs⟩
    obtain ⟨A,hA,hAs⟩ := pick a (ia ha)
    obtain ⟨B,hB,hBs⟩ := pick b (ib hb)
    obtain ⟨D,hD,hDs⟩ := pick c (ic hc)
    obtain ⟨E,hE,hEs⟩ := pick d (id hd)
    have hm := branch_mono A _ B _ D _ E _ hAs hBs hDs hEs
    rcases branch_check A B D E hA hB hD hE with hred | ⟨F,hF,hFs⟩
    · exact False.elim (hr (r_mono _ _ hm hred))
    · exact Or.inr ⟨F,hF,fun {_} hx => hm (hFs hx)⟩

#print axioms catalog_or_reducible
#print axioms robust_mono

end RootedClosure
