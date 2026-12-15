import AllKTreesExchange135

/-! Concrete one-child exchange at a (k+1)-clique. The selected center
is moved to a retained root of the least tail position's rank only when
that tail cannot otherwise attach. -/
namespace AllKTreesChild135
open AllKTreesExchange135

structure ChildChoice (R : Type) where
  root : R → Prop
  center : Bool
  tail : Nat → Prop

structure ChildData (R : Type) where
  k : Nat
  h : Nat
  rank : R → Nat
  vertex : Nat → R
  hpos : 1 ≤ h
  hle : h ≤ k
  rank_le : ∀ v, rank v ≤ k
  vertex_rank : ∀ t, h < t → t ≤ k → rank (vertex t) = t

variable {R : Type} (d : ChildData R)

def targetValid (c : ChildChoice R) : Prop :=
  (∃ v, c.root v) ∧ ∀ i, c.tail i → 0 < i ∧
    ((∃ v, c.root v ∧ i+1 ≤ shiftedRank d.h (d.rank v)) ∨
      (c.center = true ∧ i ≤ d.k) ∨
      (∃ j, c.tail j ∧ j < i ∧ i ≤ j+d.k))

def sourceValid (c : ChildChoice R) : Prop :=
  (∃ v, c.root v) ∧ ∀ i, c.tail i → 0 < i ∧
    ((∃ v, c.root v ∧ i ≤ d.rank v) ∨
      (c.center = true ∧ i ≤ d.h) ∨
      (∃ j, c.tail j ∧ j < i ∧ i ≤ j+d.k))

def leastTail (c : ChildChoice R) (t : Nat) : Prop :=
  c.tail t ∧ ∀ i, c.tail i → t ≤ i

def needSwap (c : ChildChoice R) (t : Nat) : Prop :=
  c.center = true ∧ d.h < t ∧ ¬ (∃ v, c.root v ∧ t ≤ d.rank v)

def swapped (c : ChildChoice R) (t : Nat) : ChildChoice R where
  root v := c.root v ∨ v = d.vertex t
  center := false
  tail := c.tail

noncomputable def childImage (c : ChildChoice R) (t : Nat) : ChildChoice R :=
  open Classical in if needSwap d c t then swapped d c t else c

theorem shifted_le (v : R) : shiftedRank d.h (d.rank v) ≤ d.k := by
  unfold shiftedRank
  have h := d.hle
  have hv := d.rank_le v
  split <;> omega

theorem first_tail_le (c : ChildChoice R) (t : Nat) (hv : targetValid d c)
    (ht : leastTail c t) : t ≤ d.k := by
  rcases hv.2 t ht.1 with ⟨_, hr | hc | ⟨j,hj,hjt,_⟩⟩
  · rcases hr with ⟨v,_,hvr⟩
    have h := shifted_le d v
    omega
  · exact hc.2
  · have h := ht.2 j hj
    omega

theorem image_root_grows (c : ChildChoice R) (t : Nat) (v : R) (hv : c.root v) :
    (childImage d c t).root v := by
  classical
  by_cases hs : needSwap d c t
  · simpa [childImage,hs] using (show (swapped d c t).root v from Or.inl hv)
  · simpa [childImage,hs] using hv

theorem valid_image (c : ChildChoice R) (t : Nat) (hv : targetValid d c)
    (ht : leastTail c t) : sourceValid d (childImage d c t) := by
  classical
  have htk := first_tail_le d c t hv ht
  have htpos := (hv.2 t ht.1).1
  have hroot : ∃ v, (childImage d c t).root v := by
    rcases hv.1 with ⟨v,hv⟩
    exact ⟨v,image_root_grows d c t v hv⟩
  refine ⟨hroot,?_⟩
  by_cases hs : needSwap d c t
  · have hvr := d.vertex_rank t hs.2.1 htk
    simp only [childImage,hs,ite_eq_left,swapped]
    intro i hi
    have hti := ht.2 i hi
    rcases hv.2 i hi with ⟨hip,hr | hc | hp⟩
    · rcases hr with ⟨v,hv,hir⟩
      exact ⟨hip,Or.inl ⟨v,Or.inl hv,single_child_unselected_center d.h (d.rank v) i hir⟩⟩
    · by_cases he : i=t
      · exact ⟨hip,Or.inl ⟨d.vertex t,Or.inr rfl,by omega⟩⟩
      · exact ⟨hip,Or.inr (Or.inr ⟨t,ht.1,by omega,by omega⟩)⟩
    · exact ⟨hip,Or.inr (Or.inr hp)⟩
  · simp only [childImage,hs]
    have hattach : c.center = true → (t ≤ d.h ∨ ∃ v, c.root v ∧ t ≤ d.rank v) := by
      intro hc
      by_cases hth : t ≤ d.h
      · exact Or.inl hth
      · by_cases hr : ∃ v, c.root v ∧ t ≤ d.rank v
        · exact Or.inr hr
        · exact False.elim (hs ⟨hc,by omega,hr⟩)
    intro i hi
    have hti := ht.2 i hi
    rcases hv.2 i hi with ⟨hip,hr | hc | hp⟩
    · rcases hr with ⟨v,hv,hir⟩
      exact ⟨hip,Or.inl ⟨v,hv,single_child_unselected_center d.h (d.rank v) i hir⟩⟩
    · by_cases he : i=t
      · rcases hattach hc.1 with hh | ⟨v,hv,hvr⟩
        · exact ⟨hip,Or.inr (Or.inl ⟨hc.1,by omega⟩)⟩
        · exact ⟨hip,Or.inl ⟨v,hv,by omega⟩⟩
      · exact ⟨hip,Or.inr (Or.inr ⟨t,ht.1,by omega,by omega⟩)⟩
    · exact ⟨hip,Or.inr (Or.inr hp)⟩

theorem swapped_not_target (c : ChildChoice R) (t : Nat) (hv : targetValid d c)
    (ht : leastTail c t) (hs : needSwap d c t) : ¬ targetValid d (swapped d c t) := by
  have htk := first_tail_le d c t hv ht
  have hvr := d.vertex_rank t hs.2.1 htk
  intro hbad
  rcases hbad.2 t ht.1 with ⟨_,hr | hc | ⟨j,hj,hjt,_⟩⟩
  · rcases hr with ⟨v,hv,hir⟩
    change c.root v ∨ v = d.vertex t at hv
    have hq : t ≤ d.rank v := single_child_unselected_center d.h (d.rank v) t hir
    rcases hv with hv | he
    · exact hs.2.2 ⟨v,hv,hq⟩
    · subst v
      unfold shiftedRank at hir
      have hh := hs.2.1
      split at hir <;> omega
  · simp [swapped] at hc
  · have h := ht.2 j hj
    omega

theorem swapped_root_inverse (c : ChildChoice R) (t : Nat) (hv : targetValid d c)
    (ht : leastTail c t) (hs : needSwap d c t) (v : R) :
    c.root v ↔ (swapped d c t).root v ∧ v ≠ d.vertex t := by
  have hvr := d.vertex_rank t hs.2.1 (first_tail_le d c t hv ht)
  constructor
  · intro h
    refine ⟨Or.inl h,?_⟩
    intro he
    subst v
    exact hs.2.2 ⟨d.vertex t,h,by omega⟩
  · rintro ⟨hv,hn⟩
    rcases hv with hv | he
    · exact hv
    · exact False.elim (hn he)

theorem childChoice_ext (c e : ChildChoice R)
    (hr : ∀ v, c.root v ↔ e.root v) (hc : c.center=e.center)
    (ht : ∀ i, c.tail i ↔ e.tail i) : c=e := by
  cases c with
  | mk cr cc ct =>
    cases e with
    | mk er ec et =>
      have h1 : cr=er := funext (fun v => propext (hr v))
      have h2 : ct=et := funext (fun i => propext (ht i))
      cases h1; cases hc; cases h2; rfl

theorem child_injective_fixed_tail (c e : ChildChoice R) (t : Nat)
    (hc : targetValid d c) (he : targetValid d e)
    (hct : leastTail c t) (het : leastTail e t)
    (h : childImage d c t = childImage d e t) : c=e := by
  classical
  by_cases cs : needSwap d c t <;> by_cases es : needSwap d e t
  · have hh : swapped d c t=swapped d e t := by simpa [childImage,cs,es] using h
    apply childChoice_ext
    · intro v
      rw [swapped_root_inverse d c t hc hct cs v,swapped_root_inverse d e t he het es v,hh]
    · exact cs.1.trans es.1.symm
    · intro i
      change (swapped d c t).tail i ↔ (swapped d e t).tail i
      rw [hh]
  · have hh : swapped d c t=e := by simpa [childImage,cs,es] using h
    exact False.elim (swapped_not_target d c t hc hct cs (hh.symm ▸ he))
  · have hh : c=swapped d e t := by simpa [childImage,cs,es] using h
    exact False.elim (swapped_not_target d e t he het es (hh ▸ hc))
  · simpa [childImage,cs,es] using h

theorem childImage_tail (c : ChildChoice R) (t i : Nat) :
    (childImage d c t).tail i ↔ c.tail i := by
  classical
  by_cases hs : needSwap d c t <;> simp [childImage,hs,swapped]

theorem child_injective (c e : ChildChoice R) (t u : Nat)
    (hc : targetValid d c) (he : targetValid d e)
    (hct : leastTail c t) (heu : leastTail e u)
    (h : childImage d c t = childImage d e u) : c=e := by
  have htu : t=u := by
    have ht : e.tail t := (childImage_tail d e u t).mp (h ▸ (childImage_tail d c t t).mpr hct.1)
    have hu : c.tail u := (childImage_tail d c t u).mp (h.symm ▸ (childImage_tail d e u u).mpr heu.1)
    exact Nat.le_antisymm (hct.2 u hu) (heu.2 t ht)
  subst u
  exact child_injective_fixed_tail d c e t hc he hct heu h

#print axioms valid_image
#print axioms swapped_not_target
#print axioms child_injective
end AllKTreesChild135
