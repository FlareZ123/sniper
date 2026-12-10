import Std

namespace MedicoFourMin7

abbrev Support (α : Type) := α → Bool

def Sub {α} (A B : Support α) : Prop := ∀ p, A p = true → B p = true
def Disj {α} (A B : Support α) : Prop := ∀ p, A p = true → B p = false
def Nonempty {α} (A : Support α) : Prop := ∃ p, A p = true
def Priv {α} (A B C : Support α) : Prop := ∃ p, A p = true ∧ B p = false ∧ C p = false
def Join {α} (A B : Support α) : Support α := fun p => A p || B p
def Meet {α} (A B : Support α) : Support α := fun p => A p && B p
def Join3 {α} (A B C : Support α) : Support α := Join A (Join B C)
def Min {α} (F : Support α → Prop) (A : Support α) : Prop :=
  F A ∧ ∀ x, F x → Sub x A → x = A

def CleanLaw {α} (F : Support α → Prop) : Prop :=
  ∀ A B C, Min F A → Min F B → Min F C →
    Priv A B C → Priv B A C → Priv C A B →
    ∃ D, Min F D ∧ D ≠ A ∧ D ≠ B ∧ D ≠ C ∧ Sub D (Join3 A B C)

theorem sub_antisymm {α} {A B : Support α} (h : Sub A B) (k : Sub B A) : A = B := by
  funext p
  cases ha : A p <;> cases hb : B p <;> simp_all [Sub]

theorem disj_symm {α} {A B : Support α} (h : Disj A B) : Disj B A := by
  intro p hp
  cases ha : A p
  · rfl
  · have := h p ha; simp_all

theorem notSub_witness {α} {A B : Support α} (h : ¬ Sub A B) :
    ∃ p, A p = true ∧ B p = false := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  intro p hp
  cases hb : B p
  · exact False.elim (hn ⟨p,hp,hb⟩)
  · rfl

theorem private_of_disj {α} {A B C : Support α} (ha : Nonempty A)
    (hab : Disj A B) (hac : Disj A C) : Priv A B C := by
  obtain ⟨p,hp⟩ := ha
  exact ⟨p,hp,hab p hp,hac p hp⟩

theorem private_of_notSub_disj {α} {A B C : Support α} (hab : ¬ Sub A B)
    (hac : Disj A C) : Priv A B C := by
  obtain ⟨p,hp,hq⟩ := notSub_witness hab
  exact ⟨p,hp,hq,hac p hp⟩

theorem sub_of_disj_join {α} {A B C : Support α} (h : Sub A (Join B C))
    (d : Disj A B) : Sub A C := by
  intro p hp
  have hh := h p hp
  simp [Join,d p hp] at hh
  exact hh

-- All six intersection edges, with no matching of size two. There is
-- either an independent triple or an isolated vertex plus a triangle.
theorem graph_classification (ab ac ad bc bd cd : Bool)
    (h1 : (ab && cd) = false) (h2 : (ac && bd) = false) (h3 : (ad && bc) = false) :
    (!ab && !ac && !bc) = true ∨ (!ab && !ad && !bd) = true ∨
    (!ac && !ad && !cd) = true ∨ (!bc && !bd && !cd) = true ∨
    (ab && ac && bc && !ad && !bd && !cd) = true ∨
    (ab && ad && bd && !ac && !bc && !cd) = true ∨
    (ac && ad && cd && !ab && !bc && !bd) = true ∨
    (bc && bd && cd && !ab && !ac && !ad) = true := by
  cases ab <;> cases ac <;> cases ad <;> cases bc <;> cases bd <;> cases cd <;> simp_all

-- If four distinct antichain minima include three disjoint members, the
-- clean triple implications for the four-member clutter are inconsistent.
theorem disjoint_three_four {α} (A B C D : Support α)
    (ha : Nonempty A) (hb : Nonempty B) (hc : Nonempty C)
    (hab : Disj A B) (hac : Disj A C) (hbc : Disj B C)
    (hda : ¬ Sub D A) (had : ¬ Sub A D) (hbd : ¬ Sub B D) (hcd : ¬ Sub C D)
    (abc : Priv A B C → Priv B A C → Priv C A B → Sub D (Join3 A B C))
    (dab : Priv D A B → Priv A D B → Priv B D A → Sub C (Join3 D A B))
    (dac : Priv D A C → Priv A D C → Priv C D A → Sub B (Join3 D A C)) : False := by
  have dU := abc (private_of_disj ha hab hac)
    (private_of_disj hb (disj_symm hab) hbc)
    (private_of_disj hc (disj_symm hac) (disj_symm hbc))
  obtain ⟨p,hdp,hap⟩ := notSub_witness hda
  have hp := dU p hdp
  simp [Join3,Join,hap] at hp
  rcases hp with hbp | hcp
  · have dpriv : Priv D A C := ⟨p,hdp,hap,hbc p hbp⟩
    have bU := dac dpriv (private_of_notSub_disj had hac)
      (private_of_notSub_disj hcd (disj_symm hac))
    apply hbd
    intro q hq
    have hh := bU q hq
    simp [Join3,Join,disj_symm hab q hq,hbc q hq] at hh
    exact hh
  · have dpriv : Priv D A B := ⟨p,hdp,hap,disj_symm hbc p hcp⟩
    have cU := dab dpriv (private_of_notSub_disj had hab)
      (private_of_notSub_disj hbd (disj_symm hab))
    apply hcd
    intro q hq
    have hh := cU q hq
    simp [Join3,Join,disj_symm hac q hq,disj_symm hbc q hq] at hh
    exact hh

-- Three pairwise-disjoint nonempty actual supports covering a family
-- contradict its clean-triple law. They must be exactly its minima.
theorem three_cover_impossible {α} (F : Support α → Prop) (A B C : Support α)
    (ha : F A) (hb : F B) (hc : F C)
    (na : Nonempty A) (nb : Nonempty B) (nc : Nonempty C)
    (hab : Disj A B) (hac : Disj A C) (hbc : Disj B C)
    (cover : ∀ v, F v → Sub A v ∨ Sub B v ∨ Sub C v)
    (clean : CleanLaw F) : False := by
  have min_of_cover : ∀ X Y Z, F X → Nonempty Y → Nonempty Z → Disj X Y → Disj X Z →
      (∀ v, F v → Sub X v ∨ Sub Y v ∨ Sub Z v) → Min F X := by
    intro X Y Z hx ny nz hxy hxz hcover
    refine ⟨hx,?_⟩
    intro v hv hsub
    rcases hcover v hv with hxv | hyv | hzv
    · exact sub_antisymm hsub hxv
    · obtain ⟨p,hp⟩ := ny
      have hx' := hsub p (hyv p hp)
      have := hxy p hx'; simp_all
    · obtain ⟨p,hp⟩ := nz
      have hx' := hsub p (hzv p hp)
      have := hxz p hx'; simp_all
  have ma := min_of_cover A B C ha nb nc hab hac cover
  have mb := min_of_cover B A C hb na nc (disj_symm hab) hbc (by
    intro v hv; rcases cover v hv with h|h|h
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
    · exact Or.inr (Or.inr h))
  have mc := min_of_cover C A B hc na nb (disj_symm hac) (disj_symm hbc) (by
    intro v hv; rcases cover v hv with h|h|h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
    · exact Or.inl h)
  obtain ⟨D,md,hda,hdb,hdc,_⟩ := clean A B C ma mb mc
    (private_of_disj na hab hac) (private_of_disj nb (disj_symm hab) hbc)
    (private_of_disj nc (disj_symm hac) (disj_symm hbc))
  rcases cover D md.1 with h|h|h
  · exact hda (md.2 A ha h).symm
  · exact hdb (md.2 B hb h).symm
  · exact hdc (md.2 C hc h).symm

-- Triangle pattern: every coordinate in A,B,C is in exactly two of
-- them. The face fixing X=A∩B to one has exactly three disjoint minima.
def Face {α} (F : Support α → Prop) (X : Support α) (v : Support α) : Prop :=
  Disj v X ∧ F (Join X v)

theorem triangle_face_impossible {α} (F : Support α → Prop) (A B C D : Support α)
    (ha : F A) (hb : F B) (hd : Nonempty D)
    (hA : Sub A (Join B C)) (hB : Sub B (Join A C)) (hC : Sub C (Join A B))
    (noTriple : ∀ p, A p = true → B p = true → C p = false)
    (dy : Disj D A) (dz : Disj D B) (_dc : Disj D C)
    (ny : Nonempty (Meet A C)) (nz : Nonempty (Meet B C))
    (hmeet : F (Meet (Join D A) (Join D B)))
    (cover : ∀ v, F v → Sub A v ∨ Sub B v ∨ Sub C v ∨ Sub D v)
    (cleanFace : CleanLaw (Face F (Meet A B))) : False := by
  let X := Meet A B
  let Y := Meet A C
  let Z := Meet B C
  have aEq : Join X Y = A := by
    funext p
    have h := hA p
    cases a : A p <;> cases b : B p <;> cases c : C p <;> simp_all [X,Y,Meet,Join]
  have bEq : Join X Z = B := by
    funext p
    have h := hB p
    cases a : A p <;> cases b : B p <;> cases c : C p <;> simp_all [X,Z,Meet,Join]
  have cEq : Join Y Z = C := by
    funext p
    have h := hC p
    cases a : A p <;> cases b : B p <;> cases c : C p <;> simp_all [Y,Z,Meet,Join]
  have yX : Disj Y X := by
    intro p hp
    have nt := noTriple p
    cases a : A p <;> cases b : B p <;> cases c : C p <;> simp_all [X,Y,Meet]
  have zX : Disj Z X := by
    intro p hp
    have nt := noTriple p
    cases a : A p <;> cases b : B p <;> cases c : C p <;> simp_all [X,Z,Meet]
  have yZ : Disj Y Z := by
    intro p hp
    have nt := noTriple p
    cases a : A p <;> cases b : B p <;> cases c : C p <;> simp_all [Y,Z,Meet]
  have dX : Disj D X := by
    intro p hp; simp [X,Meet,dy p hp]
  have dY : Disj D Y := by
    intro p hp; simp [Y,Meet,dy p hp]
  have dZ : Disj D Z := by
    intro p hp; simp [Z,Meet,dz p hp]
  have meetEq : Meet (Join D A) (Join D B) = Join X D := by
    funext p
    cases a : A p <;> cases b : B p <;> cases d : D p <;> simp [X,Meet,Join,a,b,d]
  have fy : Face F X Y := ⟨yX,by rwa [aEq]⟩
  have fz : Face F X Z := ⟨zX,by rwa [bEq]⟩
  have fd : Face F X D := ⟨dX,by rwa [← meetEq]⟩
  have cov : ∀ v, Face F X v → Sub Y v ∨ Sub Z v ∨ Sub D v := by
    intro v hv
    rcases cover (Join X v) hv.2 with h|h|h|h
    · apply Or.inl
      apply sub_of_disj_join _ yX
      intro p hp
      have hh := h p (by rw [← aEq]; simp [Join,hp])
      exact hh
    · apply Or.inr; apply Or.inl
      apply sub_of_disj_join _ zX
      intro p hp
      exact h p (by rw [← bEq]; simp [Join,hp])
    · apply Or.inl
      apply sub_of_disj_join _ yX
      intro p hp
      exact h p (by rw [← cEq]; simp [Join,hp])
    · exact Or.inr (Or.inr (sub_of_disj_join h dX))
  exact three_cover_impossible (Face F X) Y Z D fy fz fd ny nz hd yZ
    (disj_symm dY) (disj_symm dZ) cov cleanFace

#print axioms graph_classification
#print axioms disjoint_three_four
#print axioms three_cover_impossible
#print axioms triangle_face_impossible

end MedicoFourMin7
