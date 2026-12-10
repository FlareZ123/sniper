/- Set/sign cores for the ample signed-circuit and active-link reduction.
   Finite shattering counts and graph/geodesic premises are proved in the
   accompanying analytic manuscript. -/
namespace MedicoCircuit11
abbrev S (X : Type) := X → Prop
abbrev Assignment (X : Type) := X → Bool

def Sub {X : Type} (A B : S X) : Prop := ∀ x, A x → B x

def Un {X : Type} (A B : S X) : S X := fun x => A x ∨ B x

def Del {X : Type} (A : S X) (p : X) : S X := fun x => A x ∧ x ≠ p

def Diff {X : Type} (A B : S X) : S X := fun x => A x ∧ ¬ B x

def Hit {X : Type} (A B : S X) : Prop := ∃ x, A x ∧ B x

def Agree {X : Type} (A : S X) (a b : Assignment X) : Prop := ∀ x, A x → a x = b x

def Cube {X : Type} (F : Assignment X → Prop) (J : S X) (a : Assignment X) : Prop :=
  ∀ b, (∀ x, ¬ J x → b x = a x) → F b

-- A pair of forbidden patterns which disagree on p blocks a literal
-- cube on all the other coordinates of their union.
 theorem conflict_blocks_cube {X : Type} {F : Assignment X → Prop}
    {C D : S X} {c d : Assignment X} {p : X}
    (cp : C p) (dp : D p) (opp : c p ≠ d p)
    (fc : ∀ b, F b → ¬ Agree C b c)
    (fd : ∀ b, F b → ¬ Agree D b d) :
    ¬ ∃ a, Cube F (Del (Un C D) p) a := by
  classical
  intro h
  obtain ⟨a, ha⟩ := h
  by_cases eq : a p = c p
  · let b : Assignment X := fun x => if Del (Un C D) p x then c x else a x
    have hb : F b := ha b (fun x hx => if_neg hx)
    apply fc b hb
    intro x hx
    by_cases xp : x = p
    · subst x
      simp [b, Del, eq]
    · exact if_pos ⟨Or.inl hx, xp⟩
  · have eqd : a p = d p := by
      cases h1 : a p <;> cases h2 : c p <;> cases h3 : d p <;> simp_all
    let b : Assignment X := fun x => if Del (Un C D) p x then d x else a x
    have hb : F b := ha b (fun x hx => if_neg hx)
    apply fd b hb
    intro x hx
    by_cases xp : x = p
    · subst x
      simp [b, Del, eqd]
    · exact if_pos ⟨Or.inr hx, xp⟩

-- If a represented absent pattern is inclusion-minimal, the containing
-- circuit in its projection has exactly its direction set.
 theorem minimal_pattern_is_circuit {X : Type} {T C : S X}
    (ct : Sub C T) (minimal : ∀ U : S X, Sub U T → Sub C U → Sub T U) : Sub T C :=
  minimal C ct (fun _ hx => hx)

-- A minimal nonface of the link of J is the full residual of a circuit.
 theorem exact_residual {X : Type} {J T C : S X}
    (ct : Sub C (Un J T))
    (minimal : ∀ U : S X, Sub U T → Sub C (Un J U) → Sub T U) :
    Sub T (Diff C J) ∧ Sub (Diff C J) T := by
  classical
  have sub : Sub (Diff C J) T := fun x h => (ct x h.1).resolve_left h.2
  have cover : Sub C (Un J (Diff C J)) := by
    intro x hx
    by_cases h : J x
    · exact Or.inl h
    · exact Or.inr ⟨hx,h⟩
  exact ⟨minimal (Diff C J) sub cover, sub⟩

-- Logical core of the minimum-union opposing-pure-circuit argument.
-- Here all circuits lie inside U=C union D; cross-sign intersections
-- force union U by the choice of the minimum conflicting union.
 theorem opposing_pairs_hit {X I : Type} {M : I → S X} {pos : I → Prop}
    {c d : I} (pc : pos c) (nd : ¬ pos d) (hcd : Hit (M c) (M d))
    (inside : ∀ i, Sub (M i) (Un (M c) (M d)))
    (anti : ∀ i j, Sub (M i) (M j) → i = j)
    (minUnion : ∀ i j, pos i → ¬ pos j → Hit (M i) (M j) →
      Sub (Un (M c) (M d)) (Un (M i) (M j)))
    (i j : I) (pi : pos i) (nj : ¬ pos j) : Hit (M i) (M j) := by
  classical
  have hid : Hit (M i) (M d) := by
    apply Classical.byContradiction
    intro nh
    have sub : Sub (M i) (M c) := by
      intro x hx
      exact (inside i x hx).resolve_right (fun dx => nh ⟨x,hx,dx⟩)
    have eq : i = c := anti i c sub
    subst i
    exact nh hcd
  apply Classical.byContradiction
  intro nh
  have sub : Sub (M j) (M d) := by
    intro x hx
    exact (minUnion i d pi nd hid x (inside j x hx)).resolve_left (fun ix => nh ⟨x,ix,hx⟩)
  have eq : j = d := anti j d sub
  subst j
  exact nh hid

#print axioms conflict_blocks_cube
#print axioms minimal_pattern_is_circuit
#print axioms exact_residual
#print axioms opposing_pairs_hit
end MedicoCircuit11
