import Std
import Std.Tactic

/-! Independent losing-path and overlap-graph bridge. No mask classification,
SAT outcome, translation equivariance, or periodicity of rules is assumed. -/
namespace C7PathAgent4
set_option maxHeartbeats 2000000
abbrev C := Fin 5
abbrev R := C → C → Prop  -- current color, predecessor color
abbrev G := C → C → Prop
abbrev Rule := C → C → C

def Sub (A B : R) : Prop := ∀ b u, A b u → B b u

def Overlap (A : R) : G := fun b d => b ≠ d ∧ ∃ u, A b u ∧ A d u

def Step (A : R) (f : Rule) : R := fun c b => b ≠ c ∧ ∃ u, A b u ∧ f u c ≠ b

def Indep (g : G) (z : C) (I : C → Prop) : Prop :=
  (∀ a, I a → a ≠ z) ∧ ∀ a b, I a → I b → a ≠ b → ¬g a b

def MaxIndep (g : G) (z : C) (I : C → Prop) : Prop :=
  Indep g z I ∧ ∀ a, a ≠ z → ¬I a → ∃ b, I b ∧ b ≠ a ∧ (g a b ∨ g b a)

def BSet (A : R) (f : Rule) (z : C) (b : C) : Prop :=
  b ≠ z ∧ ∀ u, A b u → f u z = b

theorem overlap_mono {A B : R} (h : Sub A B) : Sub (Overlap A) (Overlap B) := by
  intro a b hab
  obtain ⟨hne,u,hu,hv⟩ := hab
  exact ⟨hne,u,h a u hu,h b u hv⟩

theorem step_mono {A B : R} {f : Rule} (h : Sub A B) : Sub (Step A f) (Step B f) := by
  intro c b hb
  obtain ⟨hne,u,hu,hm⟩ := hb
  exact ⟨hne,u,h b u hu,hm⟩

theorem blocked_indep {A : R} {f : Rule} {g : G} (hg : Sub g (Overlap A)) (z : C) :
    Indep g z (BSet A f z) := by
  refine ⟨fun _ h => h.1, ?_⟩
  intro a b ha hb hne hab
  obtain ⟨_,u,hu,hv⟩ := hg a b hab
  exact hne ((ha.2 u hu).symm.trans (hb.2 u hv))

-- Finite maximal extension with explicit witnesses for every omitted color.
theorem extend_list (g : G) (z : C) (L : List C) (I : C → Prop) (hI : Indep g z I) :
    ∃ J : C → Prop, (∀ a, I a → J a) ∧ Indep g z J ∧
      ∀ a ∈ L, a ≠ z → ¬J a → ∃ b, J b ∧ b ≠ a ∧ (g a b ∨ g b a) := by
  classical
  induction L generalizing I with
  | nil => exact ⟨I,fun _ h => h,hI,by simp⟩
  | cons a L ih =>
    by_cases hz : a = z
    · obtain ⟨J,hsub,hj,hw⟩ := ih I hI
      refine ⟨J,hsub,hj,?_⟩
      intro c hc hcz hn
      rcases List.mem_cons.mp hc with he | ht
      · exact False.elim (hcz (he.trans hz))
      · exact hw c ht hcz hn
    · by_cases ha : I a
      · obtain ⟨J,hsub,hj,hw⟩ := ih I hI
        refine ⟨J,hsub,hj,?_⟩
        intro c hc hcz hn
        rcases List.mem_cons.mp hc with he | ht
        · subst c; exact False.elim (hn (hsub a ha))
        · exact hw c ht hcz hn
      · by_cases hbad : ∃ b, I b ∧ b ≠ a ∧ (g a b ∨ g b a)
        · obtain ⟨J,hsub,hj,hw⟩ := ih I hI
          refine ⟨J,hsub,hj,?_⟩
          intro c hc hcz hn
          rcases List.mem_cons.mp hc with he | ht
          · subst c
            obtain ⟨b,hb,hne,hg⟩ := hbad
            exact ⟨b,hsub b hb,hne,hg⟩
          · exact hw c ht hcz hn
        · let I' : C → Prop := fun c => I c ∨ c=a
          have hI' : Indep g z I' := by
            constructor
            · intro c hc
              rcases hc with h | h
              · exact hI.1 c h
              · exact fun he => hz (h.symm.trans he)
            · intro c d hc hd hcd hg
              rcases hc with hc | hc <;> rcases hd with hd | hd
              · exact hI.2 c d hc hd hcd hg
              · subst d; exact hbad ⟨c,hc,hcd,Or.inr hg⟩
              · subst c; exact hbad ⟨d,hd,Ne.symm hcd,Or.inl hg⟩
              · exact hcd (hc.trans hd.symm)
          obtain ⟨J,hsub,hj,hw⟩ := ih I' hI'
          refine ⟨J,fun c h => hsub c (Or.inl h),hj,?_⟩
          intro c hc hcz hn
          rcases List.mem_cons.mp hc with he | ht
          · subst c; exact False.elim (hn (hsub a (Or.inr rfl)))
          · exact hw c ht hcz hn

theorem maximal_extension (g : G) (z : C) (I : C → Prop) (h : Indep g z I) :
    ∃ J, (∀ b, I b → J b) ∧ MaxIndep g z J := by
  obtain ⟨J,hsub,hj,hw⟩ := extend_list g z (List.finRange 5) I h
  exact ⟨J,hsub,hj,fun a => hw a (List.mem_finRange a)⟩

-- Each graph transition enumerates the complements of independent choices
-- separately at the five next-color columns.
def FromChoices (J : C → C → Prop) : R := fun c b => b ≠ c ∧ ¬J c b

def GStep (g h : G) : Prop := ∃ J : C → C → Prop,
  (∀ z, MaxIndep g z (J z)) ∧ ∀ a b, h a b ↔ Overlap (FromChoices J) a b

theorem lower_transition {A : R} {g : G} (hg : Sub g (Overlap A)) (f : Rule) :
    ∃ J : C → C → Prop, (∀ z, MaxIndep g z (J z)) ∧ Sub (FromChoices J) (Step A f) := by
  classical
  have hex : ∀ z, ∃ J, (∀ b, BSet A f z b → J b) ∧ MaxIndep g z J :=
    fun z => maximal_extension g z _ (blocked_indep hg z)
  let J : C → C → Prop := fun z => Classical.choose (hex z)
  have hJ : ∀ z, (∀ b, BSet A f z b → J z b) ∧ MaxIndep g z (J z) := fun z => Classical.choose_spec (hex z)
  refine ⟨J,fun z => (hJ z).2,?_⟩
  intro z b h
  refine ⟨h.1,?_⟩
  apply Classical.byContradiction; intro hn
  have hb : BSet A f z b := by
    refine ⟨h.1,?_⟩
    intro u hu
    apply Classical.byContradiction; intro he
    exact hn ⟨u,hu,he⟩
  exact h.2 ((hJ z).1 b hb)

def Separate (g h : G) : Prop := ∀ a b, ¬(g a b ∧ h a b)

def Compatible : Nat → G → G → Prop
  | 0,g,h => Separate g h
  | n+1,g,h => ∃ k, GStep g k ∧ Compatible n k h

def Advance : List Rule → R → R
  | [],A => A
  | f::fs,A => Advance fs (Step A f)

def Joins (A B : R) (f : Rule) : Prop := ∀ b u v, A b u → B b v → f u v = b

theorem join_separates {A B : R} {f : Rule} (h : Joins A B f) :
    Separate (Overlap A) (Overlap B) := by
  intro a b hab
  obtain ⟨⟨hne,u,ha,hb⟩,⟨_,v,hc,hd⟩⟩ := hab
  exact hne ((h a u v ha hc).symm.trans (h b u v hb hd))

-- Every actual joining path yields the enumerated graph-compatibility relation.
-- The graph can start from ANY lower approximation, so sparse subrelations and
-- inclusion-minimal graph cuts are safe without assuming actual minimality.
theorem actual_compatible (fs : List Rule) (A B : R) (g h : G) (f : Rule)
    (hg : Sub g (Overlap A)) (hh : Sub h (Overlap B))
    (hj : Joins (Advance fs A) B f) : Compatible fs.length g h := by
  induction fs generalizing A g with
  | nil =>
    intro a b hab
    exact join_separates hj a b ⟨hg a b hab.1,hh a b hab.2⟩
  | cons r rs ih =>
    obtain ⟨J,hJ,hsub⟩ := lower_transition hg r
    let k := Overlap (FromChoices J)
    change ∃ k', GStep g k' ∧ Compatible rs.length k' h
    refine ⟨k,⟨J,hJ,fun _ _ => Iff.rfl⟩,?_⟩
    exact ih (Step A r) k (overlap_mono hsub) hj

#print axioms maximal_extension
#print axioms lower_transition
#print axioms actual_compatible
#print axioms join_separates
end C7PathAgent4
