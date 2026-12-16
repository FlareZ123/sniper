import Std

/-! Logical factorization of local losing-core projections. It makes no
assumption about finite cardinalities or distinct row multiplicities. -/
namespace HittingMask38
abbrev Set (A : Type) := A → Prop

def incl {A : Type} (S T : Set A) : Prop := ∀ a, S a → T a

def hit {A R : Type} (used : R → Prop) (good : R → A → Prop) (S : Set A) : Prop :=
  ∀ r, used r → ∃ a, S a ∧ good r a

theorem hit_mono {A R : Type} (used : R → Prop) (good : R → A → Prop)
    {S T : Set A} (h : incl S T) (hs : hit used good S) : hit used good T := by
  intro r hr
  obtain ⟨a,ha,hg⟩ := hs r hr
  exact ⟨a,h a ha,hg⟩

-- If H on a subset is encoded one-way (H -> true universal hit), the
-- following family of clauses is sufficient: for every u subset S,
-- H(u) or some good point in S\u. Instantiate u with EXACT S∩good.
theorem subset_clause_sound {A : Type} (S G : Set A) (H : Set A → Prop)
    (h : ∀ u, incl u S → H u ∨ ∃ a, S a ∧ ¬u a ∧ G a) :
    H (fun a => S a ∧ G a) := by
  rcases h (fun a => S a ∧ G a) (fun _ hx => hx.1) with h | ⟨a,hs,hn,hg⟩
  · exact h
  · exact False.elim (hn ⟨hs,hg⟩)

theorem subset_clause_complete {A R : Type} (used : R → Prop)
    (good : R → A → Prop) (S G : Set A)
    (h : hit used good (fun a => S a ∧ G a)) :
    ∀ u, incl u S → hit used good u ∨ ∃ a, S a ∧ ¬u a ∧ G a := by
  intro u _
  classical
  by_cases hex : ∃ a, S a ∧ ¬u a ∧ G a
  · exact Or.inr hex
  · left
    apply hit_mono used good ?_ h
    intro a ha
    by_cases hu : u a
    · exact hu
    · exact False.elim (hex ⟨a,ha.1,hu,ha.2⟩)

theorem factored_universal {A R : Type} (used : R → Prop) (good : R → A → Prop)
    (S G : Set A) (H : Set A → Prop)
    (hh : ∀ u, H u → hit used good u)
    (hc : ∀ u, incl u S → H u ∨ ∃ a, S a ∧ ¬u a ∧ G a) :
    ∀ r, used r → ∃ a, S a ∧ G a ∧ good r a := by
  have h := hh _ (subset_clause_sound S G H hc)
  intro r hr
  obtain ⟨a,⟨hs,hg⟩,hv⟩ := h r hr
  exact ⟨a,hs,hg,hv⟩

-- Good(r,a) is a factor of the maximal X(r,v,a) witness. If every true
-- projected X supplies the common response Q for all points of each guard,
-- replacing X by these factors loses no necessary existential witness.
def good {A R : Type} (used : R → Prop) (row : R → A → Prop)
    (Q : A → A → Prop) (r : R) (a : A) : Prop :=
  used r ∧ ¬row r a ∧ ∀ x, row r x → Q a x

theorem witness_factor {A U V : Type} (useU : U → Prop) (useV : V → Prop)
    (rowU : U → A → Prop) (rowV : V → A → Prop) (Q : A → A → Prop)
    (X : U → V → A → Prop)
    (h : ∀ r v a, X r v a → useU r ∧ useV v ∧ ¬rowU r a ∧ ¬rowV v a ∧
      ∀ x, rowU r x ∨ rowV v x → Q a x)
    {r v a} (hx : X r v a) : good useU rowU Q r a ∧ good useV rowV Q v a := by
  obtain ⟨hu,hv,hsu,hsv,hq⟩ := h r v a hx
  exact ⟨⟨hu,hsu,fun x hx => hq x (Or.inl hx)⟩,⟨hv,hsv,fun x hx => hq x (Or.inr hx)⟩⟩

-- A selected row covers each target point somewhere. Therefore singleton
-- or empty masks cannot be hit by feasible safe witnesses for all guards.
theorem hit_requires_two {A R : Type} (used : R → Prop) (row : R → A → Prop)
    (Q : A → A → Prop) (S : Set A)
    (cover : ∀ a, ∃ r, used r ∧ row r a)
    (nonempty : ∃ r, used r) (hs : hit used (good used row Q) S) :
    ∃ a b, a ≠ b ∧ S a ∧ S b := by
  obtain ⟨r,hr⟩ := nonempty
  obtain ⟨a,ha,_⟩ := hs r hr
  obtain ⟨s,hs',hsa⟩ := cover a
  obtain ⟨b,hb,hg⟩ := hs s hs'
  refine ⟨a,b,?_,ha,hb⟩
  intro hab; subst b; exact hg.2.1 hsa

#print axioms hit_mono
#print axioms subset_clause_sound
#print axioms subset_clause_complete
#print axioms factored_universal
#print axioms witness_factor
#print axioms hit_requires_two
end HittingMask38
