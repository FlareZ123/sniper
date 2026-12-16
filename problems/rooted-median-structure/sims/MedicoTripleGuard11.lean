/- Algebraic core of Agent 11's exact-ten-minima reduction.
   Guard extraction and geometry are proved in the accompanying manuscript. -/
namespace MedicoTripleGuard11

def Sub {X : Type} (A B : X → Prop) : Prop := ∀ x, A x → B x

def Hit {X : Type} (A B : X → Prop) : Prop := ∃ x, A x ∧ B x

def Empty3 {X : Type} (A B C : X → Prop) : Prop := ∀ x, A x → B x → C x → False

theorem not_sub_of_reverse_hit {X : Type} {A U V W : X → Prop}
    (aU : Sub A U) (hit : Hit A W) (disj : Empty3 A V W) : ¬ Sub U V := by
  intro h
  obtain ⟨x, ha, hw⟩ := hit
  exact disj x ha (h x (aU x ha)) hw

theorem strict_children {X : Type} {A B U V W Z : X → Prop}
    (aU : Sub A U) (bV : Sub B V)
    (ah : Hit A W) (bh : Hit B Z)
    (ad : Empty3 A V W) (bd : Empty3 B U Z) :
    ¬ Sub U V ∧ ¬ Sub V U :=
  ⟨not_sub_of_reverse_hit aU ah ad, not_sub_of_reverse_hit bV bh bd⟩

theorem exclusive_split {X : Type} {A B C V W : X → Prop}
    (bV : Sub B V) (cW : Sub C W)
    (crossV : ∃ x, A x ∧ V x ∧ ¬ B x)
    (crossW : ∃ y, A y ∧ W y ∧ ¬ C y)
    (d : Empty3 A V W) :
    ∃ x y, x ≠ y ∧ A x ∧ ¬ B x ∧ ¬ C x ∧ V x ∧ ¬ W x ∧
      A y ∧ ¬ B y ∧ ¬ C y ∧ W y ∧ ¬ V y := by
  obtain ⟨x, xa, xv, xnb⟩ := crossV
  obtain ⟨y, ya, yw, ync⟩ := crossW
  have xnw : ¬ W x := fun xw => d x xa xv xw
  have ynv : ¬ V y := fun yv => d y ya yv yw
  refine ⟨x, y, ?_, xa, xnb, fun xc => xnw (cW x xc), xv, xnw,
    ya, fun yb => ynv (bV y yb), ync, yw, ynv⟩
  intro h
  exact ynv (h ▸ xv)

theorem no_triple_parent {X : Type} {A B C V W : X → Prop}
    (bV : Sub B V) (cW : Sub C W) (d : Empty3 A V W) : Empty3 A B C :=
  fun x a b c => d x a (bV x b) (cW x c)

theorem child_not_in_parent {X : Type} {A B U : X → Prop}
    (hit : ∃ x, B x ∧ U x ∧ ¬ A x) : ¬ Sub U A := by
  intro h
  obtain ⟨x, _, hu, na⟩ := hit
  exact na (h x hu)

-- A proper child of i cannot fit below the first guard of j either.
theorem child_not_in_other_parent {X : Type} {A B U : X → Prop}
    (aU : Sub A U) (anb : ¬ Sub A B) : ¬ Sub U B :=
  fun h => anb (fun x ha => h x (aU x ha))

-- If the two child guards have a common union with the parents, the
-- outside part beyond both parents is shared by the children.
theorem equal_extras {X : Type} {A B U V : X → Prop}
    (join : ∀ x, (B x ∨ U x) ↔ (A x ∨ V x))
    {x : X} (na : ¬ A x) (nb : ¬ B x) : U x ↔ V x := by
  constructor
  · intro hu
    exact (join x).mp (Or.inr hu) |>.resolve_left na
  · intro hv
    exact (join x).mpr (Or.inr hv) |>.resolve_left nb

#print axioms strict_children
#print axioms exclusive_split
#print axioms no_triple_parent
#print axioms child_not_in_parent
#print axioms child_not_in_other_parent
#print axioms equal_extras
end MedicoTripleGuard11
