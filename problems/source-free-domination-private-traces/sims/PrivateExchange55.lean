import Trace55

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1500000

namespace Trace55

variable {n : Nat} (arc : Fin n → Fin n → Prop)

def MaxInner (s : F n) := MinDom arc s ∧ ∀ t, MinDom arc t → card (Inners arc t) ≤ card (Inners arc s)
def Noninner (s : F n) := diff s (Inners arc s)
def Nonprivate (s : F n) := diff s (Private arc s)
def Wits (s : F n) (x : Fin n) : F n :=
  fun v => Inners arc s v ∧ arc x v ∧ ∀ u, s u → arc u v → u = x
def HitNoninner (s : F n) (y : Fin n) : F n := fun v => Noninner arc s v ∧ arc y v
def Swap (s : F n) (x y : Fin n) := un (one y) (diff s (one x))
def Dirty (s : F n) : F n := fun x => Nonprivate arc s x ∧ 1 < card (Wits arc s x)

theorem np_noinner {s : F n} (hs : MinDom arc s) (ll : ∀ v, ¬ arc v v)
    {x : Fin n} (hx : Nonprivate arc s x) : Noninner arc s x :=
  ⟨hx.1,fun h => hx.2 (inner_private arc hs ll x h)⟩

theorem np_swap {s : F n} (hs : MinDom arc s) (ll : ∀ v, ¬ arc v v)
    {x y : Fin n} (hx : Nonprivate arc s x) (hyx : arc y x) :
    ¬ s y ∧ MinDom arc (Swap s x y) := by
  classical
  have hn := np_noinner arc hs ll hx
  have hy : ¬ s y := fun h => hn.2 ⟨hx.1,y,h,hyx⟩
  have hext : ¬ External arc s x := fun h => hx.2 ⟨hx.1,h⟩
  have hd : Dom arc (Swap s x y) := by
    intro v
    by_cases hv : s v
    · by_cases he : v = x
      · subst v; exact Or.inr ⟨y,Or.inl rfl,hyx⟩
      · exact Or.inl (Or.inr ⟨hv,he⟩)
    · obtain ⟨u,hu,huv⟩ := cover_old arc hs.1 hext v hv
      exact Or.inr ⟨u,Or.inr hu,huv⟩
  have h1 := card_union (a:=one y) (b:=diff s (one x)) (by intro v (hv : v = y) h; exact hy (hv ▸ h.1))
  have h2 := card_diff (a:=s) (b:=one x) (fun v (hv : v = x) => hv.symm ▸ hx.1)
  have h3 := card_one x
  have h4 := card_one y
  have hc : card s = card (Swap s x y) := by unfold Swap; omega
  exact ⟨hy,min_replace arc hs hd hc⟩

-- Gain y and all retained noninternal vertices hit by y, lose at most the
-- internally private witnesses of x.  This is the quantitative exchange.
theorem exchange_gain {s : F n} (hs : MinDom arc s) (ll : ∀ v, ¬ arc v v)
    {x y : Fin n} (hx : Nonprivate arc s x) (hyx : arc y x) :
    card (Inners arc s) + card (HitNoninner arc s y) ≤
      card (Inners arc (Swap s x y)) + card (Wits arc s x) := by
  classical
  let old := diff (Inners arc s) (Wits arc s x)
  let gain := diff (HitNoninner arc s y) (one x)
  have hn := np_noinner arc hs ll hx
  have hy := (np_swap arc hs ll hx hyx).1
  have hext : ¬ External arc s x := fun h => hx.2 ⟨hx.1,h⟩
  have hold : incl old (Inners arc (Swap s x y)) := by
    intro v hv
    have hvx : v ≠ x := fun he => hn.2 (he ▸ hv.1)
    refine ⟨Or.inr ⟨hv.1.1,hvx⟩,?_⟩
    obtain ⟨u,hu,huv⟩ := hv.1.2
    by_cases he : u = x
    · subst u
      by_cases h : ∃ w, s w ∧ w ≠ x ∧ arc w v
      · obtain ⟨w,hw,hwx,hwv⟩ := h
        exact ⟨w,Or.inr ⟨hw,hwx⟩,hwv⟩
      · exact False.elim (hv.2 ⟨hv.1,huv,fun w hw hwv => by
          by_cases h' : w = x
          · exact h'
          · exact False.elim (h ⟨w,hw,h',hwv⟩)⟩)
    · exact ⟨u,Or.inr ⟨hu,he⟩,huv⟩
  have hgain : incl gain (Inners arc (Swap s x y)) := by
    intro v hv
    exact ⟨Or.inr ⟨hv.1.1.1,hv.2⟩,y,Or.inl rfl,hv.1.2⟩
  have hyinner : Inners arc (Swap s x y) y := by
    obtain ⟨u,hu,huy⟩ := cover_old arc hs.1 hext y hy
    exact ⟨Or.inl rfl,u,Or.inr hu,huy⟩
  have hdis : disj old gain := fun v hv hg => hg.1.1.2 hv.1
  have hdis' : disj (one y) (un old gain) := by
    intro v (hv : v = y) hh
    rcases hh with hh | hh
    · exact hy (hv ▸ hh.1.1)
    · exact hy (hv ▸ hh.1.1.1)
  have hsub : incl (un (one y) (un old gain)) (Inners arc (Swap s x y)) := by
    intro v hv
    rcases hv with hv | hv
    · exact hv.symm ▸ hyinner
    · exact hv.elim (hold v) (hgain v)
  have hc := card_mono hsub
  have h1 := card_union hdis
  have h2 := card_union hdis'
  have h3 := card_one y
  have h4 := card_diff (a:=Inners arc s) (b:=Wits arc s x) (fun _ hv => hv.1)
  have h5 := card_diff (a:=HitNoninner arc s y) (b:=one x) (fun v (hv : v = x) => hv.symm ▸ (show HitNoninner arc s y x from ⟨hn,hyx⟩))
  have h6 := card_one x
  change card old + card (Wits arc s x) = card (Inners arc s) at h4
  change card gain + card (one x) = card (HitNoninner arc s y) at h5
  omega

theorem exchange_capacity {s : F n} (hs : MaxInner arc s) (ll : ∀ v, ¬ arc v v)
    {x y : Fin n} (hx : Nonprivate arc s x) (hyx : arc y x) :
    card (HitNoninner arc s y) ≤ card (Wits arc s x) := by
  have h := exchange_gain arc hs.1 ll hx hyx
  have h' := hs.2 _ (np_swap arc hs.1 ll hx hyx).2
  omega

theorem witness_positive {s : F n} (hs : MaxInner arc s) (ll : ∀ v, ¬ arc v v)
    (sf : ∀ v, ∃ u, arc u v) {x : Fin n} (hx : Nonprivate arc s x) :
    0 < card (Wits arc s x) := by
  obtain ⟨y,hyx⟩ := sf x
  have h := exchange_capacity arc hs ll hx hyx
  have hp := card_pos (a:=HitNoninner arc s y) (v:=x) ⟨np_noinner arc hs.1 ll hx,hyx⟩
  omega

theorem clean_swap {s : F n} (hs : MaxInner arc s) (ll : ∀ v, ¬ arc v v)
    {x y : Fin n} (hx : Nonprivate arc s x) (hyx : arc y x)
    (hclean : card (Wits arc s x) = 1) :
    MaxInner arc (Swap s x y) ∧
      incl (diff (Noninner arc s) (one x)) (Noninner arc (Swap s x y)) := by
  have hcap := exchange_capacity arc hs ll hx hyx
  have hgain := exchange_gain arc hs.1 ll hx hyx
  have hhit : HitNoninner arc s y x := ⟨np_noinner arc hs.1 ll hx,hyx⟩
  have hpos := card_pos hhit
  have hm := (np_swap arc hs.1 ll hx hyx).2
  have hmax := hs.2 _ hm
  have he : card (Inners arc (Swap s x y)) = card (Inners arc s) := by omega
  refine ⟨⟨hm,fun t ht => he.symm ▸ hs.2 t ht⟩,?_⟩
  intro v hv
  have hvx : v ≠ x := hv.2
  have hvhit : ¬ arc y v := by
    intro hyv
    have hv' : HitNoninner arc s y v := ⟨hv.1,hyv⟩
    have htwo := card_union (a:=one x) (b:=one v) (by intro w (hw : w = x) (hw' : w = v); exact hvx (hw'.symm.trans hw))
    have hsub : incl (un (one x) (one v)) (HitNoninner arc s y) := by
      intro w hw
      rcases hw with hw | hw
      · exact hw.symm ▸ hhit
      · exact hw.symm ▸ hv'
    have hmono := card_mono hsub
    have h1 := card_one x
    have h2 := card_one v
    omega
  refine ⟨Or.inr ⟨hv.1.1,hvx⟩,?_⟩
  rintro ⟨_,u,hu,huv⟩
  rcases hu with hu | hu
  · exact hvhit (hu ▸ huv)
  · exact hv.1.2 ⟨hv.1.1,u,hu.1,huv⟩

-- Disjoint first witnesses and a distinct second witness for each dirty vertex.
theorem dirty_capacity {s : F n} (hs : MaxInner arc s) (ll : ∀ v, ¬ arc v v)
    (sf : ∀ v, ∃ u, arc u v) :
    card (Nonprivate arc s) + card (Dirty arc s) ≤ card (Inners arc s) := by
  classical
  let B := Nonprivate arc s
  let D := Dirty arc s
  have hex : ∀ x, B x → ∃ v, Wits arc s x v := by
    intro x hx
    have hp := witness_positive arc hs ll sf hx
    cases he : elems (Wits arc s x) with
    | nil => simp [card,he] at hp
    | cons v l =>
      have hv : v ∈ elems (Wits arc s x) := by rw [he]; simp
      exact ⟨v,mem_elems.mp hv⟩
  let f (x : Fin n) := if h : B x then Classical.choose (hex x h) else x
  have hf : ∀ x, B x → Wits arc s x (f x) := by
    intro x hx
    simp only [f,dite_eq_left hx]
    exact Classical.choose_spec (hex x hx)
  have hex' : ∀ x, D x → ∃ v, Wits arc s x v ∧ v ≠ f x := by
    intro x hx
    by_cases h : ∃ v, Wits arc s x v ∧ v ≠ f x
    · exact h
    · have hsub : incl (Wits arc s x) (one (f x)) := by
        intro v hv
        by_cases he : v = f x
        · exact he
        · exact False.elim (h ⟨v,hv,he⟩)
      have hh := card_mono hsub
      have h1 := card_one (f x)
      exact False.elim ((Nat.not_lt_of_ge (by omega)) hx.2)
  let f' (x : Fin n) := if h : D x then Classical.choose (hex' x h) else x
  have hf' : ∀ x, D x → Wits arc s x (f' x) ∧ f' x ≠ f x := by
    intro x hx
    simp only [f',dite_eq_left hx]
    exact Classical.choose_spec (hex' x hx)
  have huniq : ∀ {x z v : Fin n}, s x → s z → Wits arc s x v → Wits arc s z v → x = z := by
    intro x z v hx hz hv hv'
    exact hv'.2.2 x hx hv.2.1
  have hinj : ∀ x z, B x → B z → f x = f z → x = z := by
    intro x z hx hz he
    exact huniq hx.1 hz.1 (he ▸ hf x hx) (hf z hz)
  have hinj' : ∀ x z, D x → D z → f' x = f' z → x = z := by
    intro x z hx hz he
    exact huniq hx.1.1 hz.1.1 (he ▸ (hf' x hx).1) (hf' z hz).1
  have hdis : disj (img B f) (img D f') := by
    intro v hv hv'
    obtain ⟨x,hx,he⟩ := hv
    obtain ⟨z,hz,he'⟩ := hv'
    have hxz := huniq hx.1 hz.1.1 (he ▸ hf x hx) (he' ▸ (hf' z hz).1)
    subst z
    exact (hf' x hz).2 (he'.trans he.symm)
  have hsub : incl (un (img B f) (img D f')) (Inners arc s) := by
    intro v hv
    rcases hv with hv | hv
    · obtain ⟨x,hx,rfl⟩ := hv; exact (hf x hx).1
    · obtain ⟨x,hx,rfl⟩ := hv; exact (hf' x hx).1.1
  have h1 := card_img_eq B f hinj
  have h2 := card_img_eq D f' hinj'
  have h3 := card_union hdis
  have h4 := card_mono hsub
  change card (img B f) = card (Nonprivate arc s) at h1
  change card (img D f') = card (Dirty arc s) at h2
  omega

-- All but at most 2q-g original noninternal vertices can be excluded while
-- retaining every original internal vertex in another internally maximal set.
theorem exchange_saturation {s : F n} (hs : MaxInner arc s) (ll : ∀ v, ¬ arc v v)
    (sf : ∀ v, ∃ u, arc u v) (q : Nat)
    (hq : ∀ t, MinDom arc t → card (Private arc t) ≤ q) :
    ∃ t : F n, MaxInner arc t ∧ incl (Inners arc s) t ∧
      incl (cap (Noninner arc s) t) (Noninner arc t) ∧
      card (cap (Noninner arc s) t) + card s ≤ 2*q := by
  classical
  let A := Noninner arc s
  let admiss (t : F n) := MaxInner arc t ∧ incl (Inners arc s) t ∧ incl (cap A t) (Noninner arc t)
  have has : admiss s := ⟨hs,fun _ h => h.1,fun _ h => h.1⟩
  let P (k : Nat) := ∃ t, admiss t ∧ card (cap A t) = k
  obtain ⟨k,⟨t,ht,he⟩,hmin⟩ := nat_min P ⟨card (cap A s),s,has,rfl⟩
  have hnoclean : ∀ x, cap A t x → Nonprivate arc t x → card (Wits arc t x) ≠ 1 := by
    intro x hx hnp hclean
    obtain ⟨y,hyx⟩ := sf x
    have hyA : ¬ A y := by
      intro hy
      exact hx.1.2 ⟨hx.1.1,y,hy.1,hyx⟩
    have hxc : ¬ Inners arc s x := hx.1.2
    have hswap := clean_swap arc ht.1 ll hnp hyx hclean
    let u := Swap t x y
    have hstep : ∀ v, cap A u v ↔ diff (cap A t) (one x) v := by
      intro v
      constructor
      · intro hv
        rcases hv.2 with hv' | hv'
        · exact False.elim (hyA (hv' ▸ hv.1))
        · exact ⟨⟨hv.1,hv'.1⟩,hv'.2⟩
      · intro hv
        exact ⟨hv.1.1,Or.inr ⟨hv.1.2,hv.2⟩⟩
    have hu : admiss u := by
      refine ⟨hswap.1,?_,?_⟩
      · intro v hv
        refine Or.inr ⟨ht.2.1 v hv,?_⟩
        intro eq; exact hxc (eq ▸ hv)
      · intro v hv
        have hv' := (hstep v).mp hv
        exact hswap.2 v ⟨ht.2.2 v hv'.1,hv'.2⟩
    have hcard := card_congr hstep
    have hdiff := card_diff (a:=cap A t) (b:=one x) (fun v (hv : v = x) => hv.symm ▸ hx)
    have h1 := card_one x
    have h := hmin (card (cap A u)) ⟨u,hu,rfl⟩
    omega
  let E := diff (Private arc t) (Inners arc t)
  have hsub : incl (cap A t) (un E (Dirty arc t)) := by
    intro v hv
    have hv' := ht.2.2 v hv
    by_cases hp : Private arc t v
    · exact Or.inl ⟨hp,hv'.2⟩
    · have hnp : Nonprivate arc t v := ⟨hv.2,hp⟩
      have hpos := witness_positive arc ht.1 ll sf hnp
      have hn := hnoclean v hv hnp
      exact Or.inr ⟨hnp,by omega⟩
  have hdis : disj E (Dirty arc t) := fun v hv hd => hd.1.2 hv.1
  have h1 := card_union hdis
  have h2 := card_mono hsub
  have h3 := dirty_capacity arc ht.1 ll sf
  have h4 := card_diff (a:=Private arc t) (b:=Inners arc t) (inner_private arc ht.1.1 ll)
  have h5 := card_diff (a:=t) (b:=Private arc t) (fun _ h => h.1)
  have h6 := min_same arc hs.1 ht.1.1
  have h7 := hq t ht.1.1
  change card E + card (Inners arc t) = card (Private arc t) at h4
  change card (Nonprivate arc t) + card (Private arc t) = card t at h5
  change card (cap (Noninner arc s) t) = k at he
  change card (cap (Noninner arc s) t) ≤ card (un E (Dirty arc t)) at h2
  exact ⟨t,ht.1,ht.2.1,ht.2.2,by omega⟩

#print axioms exchange_gain
#print axioms exchange_capacity
#print axioms clean_swap
#print axioms dirty_capacity
#print axioms exchange_saturation
end Trace55
