/- Abstract rooted-state induction with pair deletion at a common enlarged clique.
   The graph interpretation and finite catalog verification are separate hypotheses.
   The theorem is generic in the child index type, not specific to 5-trees. -/
namespace PairRootedClosure
universe u v
abbrev State (α : Type u) := α → Prop
abbrev Sub (A B : State α) := ∀ ⦃x⦄, A x → B x

def Good (A : State α) (ok : α → Prop) : Prop := ∃ x, A x ∧ ok x

def Robust {α : Type u} {β : Type v} (A : State α) (valid : β → Prop)
    (compatible : β → α → Prop) : Prop :=
  ∀ b, valid b → ∃ x, A x ∧ compatible b x

theorem robust_mono {α : Type u} {β : Type v} {A B : State α}
    {valid : β → Prop} {compatible : β → α → Prop} (h : Sub A B)
    (hr : Robust A valid compatible) : Robust B valid compatible := by
  intro b hb
  obtain ⟨x, hx, hc⟩ := hr b hb
  exact ⟨x, h hx, hc⟩

inductive Obj (ι : Type v) where
  | empty
  | union (left right : Obj ι)
  | branch (child : ι → Obj ι)

def sem (zero : State α) (join : State α → State α → State α)
    (branch : (ι → State α) → State α) : Obj ι → State α
  | .empty => zero
  | .union a b => join (sem zero join branch a) (sem zero join branch b)
  | .branch child => branch (fun i => sem zero join branch (child i))

def IsEmpty : Obj ι → Prop
  | .empty => True
  | .union a b => IsEmpty a ∧ IsEmpty b
  | .branch _ => False

def Irreducible (R : State α → Prop)
    (P : ι → ι → State α → State α → Prop)
    (zero : State α) (join : State α → State α → State α)
    (branch : (ι → State α) → State α) : Obj ι → Prop
  | .empty => True
  | .union a b => Irreducible R P zero join branch a ∧
      Irreducible R P zero join branch b ∧
      (IsEmpty a ∧ IsEmpty b ∨ ¬ R (sem zero join branch (.union a b)))
  | .branch child => (∀ i, Irreducible R P zero join branch (child i)) ∧
      ¬ R (sem zero join branch (.branch child)) ∧
      (∀ i j, i ≠ j → ¬ IsEmpty (child i) → ¬ IsEmpty (child j) →
        ¬ P i j (sem zero join branch (child i)) (sem zero join branch (child j)))

/-- The extra pair predicate can exclude branches even when neither individual
    child nor the whole branch has yet been shown robust. -/
theorem catalog_or_empty
    (zero : State α) (join : State α → State α → State α)
    (branch : (ι → State α) → State α)
    (C R : State α → Prop) (P : ι → ι → State α → State α → Prop)
    (join_mono : ∀ A A' B B', Sub A A' → Sub B B' → Sub (join A B) (join A' B'))
    (branch_mono : ∀ A B, (∀ i, Sub (A i) (B i)) → Sub (branch A) (branch B))
    (r_mono : ∀ A B, Sub A B → R A → R B)
    (p_mono : ∀ i j A A' B B', Sub A A' → Sub B B' → P i j A B → P i j A' B')
    (join_zero_l : ∀ A, join zero A = A)
    (join_zero_r : ∀ A, join A zero = A)
    (join_check : ∀ A B, C A → C B → R (join A B) ∨ ∃ D, C D ∧ Sub D (join A B))
    (branch_check : ∀ A, (∀ i, A i = zero ∨ C (A i)) →
      (∀ i j, i ≠ j → C (A i) → C (A j) → ¬ P i j (A i) (A j)) →
      R (branch A) ∨ ∃ D, C D ∧ Sub D (branch A))
    (not_catalog_zero : ¬ C zero)
    (t : Obj ι) (hir : Irreducible R P zero join branch t) :
    (IsEmpty t ∧ sem zero join branch t = zero) ∨
    (¬ IsEmpty t ∧ ∃ A, C A ∧ Sub A (sem zero join branch t)) := by
  classical
  induction t with
  | empty => exact Or.inl ⟨True.intro, rfl⟩
  | union a b ia ib =>
    obtain ⟨ha,hb,hr⟩ := hir
    rcases ia ha with ⟨ae,az⟩ | ⟨ane,A,hA,hAs⟩
    · rcases ib hb with ⟨be,bz⟩ | ⟨bne,B,hB,hBs⟩
      · exact Or.inl ⟨⟨ae,be⟩,by simp only [sem,az,bz,join_zero_l]⟩
      · exact Or.inr ⟨fun h => bne h.2,B,hB,by simpa only [sem,az,join_zero_l] using hBs⟩
    · rcases ib hb with ⟨be,bz⟩ | ⟨bne,B,hB,hBs⟩
      · exact Or.inr ⟨fun h => ane h.1,A,hA,by simpa only [sem,bz,join_zero_r] using hAs⟩
      · have hm := join_mono A _ B _ hAs hBs
        rcases join_check A B hA hB with hred | ⟨D,hD,hDs⟩
        · rcases hr with h | hn
          · exact False.elim (ane h.1)
          · exact False.elim (hn (r_mono _ _ hm hred))
        · exact Or.inr ⟨fun h => ane h.1,D,hD,fun {_} hx => hm (hDs hx)⟩
  | branch child ih =>
    obtain ⟨hc,hr,hpair⟩ := hir
    have hchoose (i : ι) : ∃ A : State α, (A = zero ∨ C A) ∧
        (C A → ¬ IsEmpty (child i)) ∧ Sub A (sem zero join branch (child i)) := by
      rcases ih i (hc i) with ⟨he,hz⟩ | ⟨hne,A,hA,hAs⟩
      · exact ⟨zero,Or.inl rfl,fun h => False.elim (not_catalog_zero h),by
          intro x hx; rw [hz]; exact hx⟩
      · exact ⟨A,Or.inr hA,fun _ => hne,hAs⟩
    let A : ι → State α := fun i => Classical.choose (hchoose i)
    have hA (i : ι) : (A i = zero ∨ C (A i)) ∧
        (C (A i) → ¬ IsEmpty (child i)) ∧
        Sub (A i) (sem zero join branch (child i)) := Classical.choose_spec (hchoose i)
    have hp (i j : ι) (hne : i ≠ j) (hi : C (A i)) (hj : C (A j)) :
        ¬ P i j (A i) (A j) := by
      intro h
      exact hpair i j hne ((hA i).2.1 hi) ((hA j).2.1 hj)
        (p_mono i j _ _ _ _ (hA i).2.2 (hA j).2.2 h)
    have hm := branch_mono A (fun i => sem zero join branch (child i)) (fun i => (hA i).2.2)
    rcases branch_check A (fun i => (hA i).1) hp with hred | ⟨D,hD,hDs⟩
    · exact False.elim (hr (r_mono _ _ hm hred))
    · exact Or.inr ⟨fun h => h,D,hD,fun {_} hx => hm (hDs hx)⟩

/-- Root-goodness of the catalog gives root-goodness of every irreducible object. -/
theorem root_good_of_catalog {A B : State α} {ok : α → Prop}
    (h : Sub A B) (hg : Good A ok) : Good B ok := by
  obtain ⟨x,hx,ho⟩ := hg
  exact ⟨x,h hx,ho⟩

#print axioms robust_mono
#print axioms catalog_or_empty
#print axioms root_good_of_catalog
end PairRootedClosure
