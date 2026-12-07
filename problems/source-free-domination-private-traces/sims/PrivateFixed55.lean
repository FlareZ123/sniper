import PrivateExchange55

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1500000

namespace Trace55

variable {n : Nat} (arc : Fin n → Fin n → Prop)

-- A clean exchange loses its unique internal sole witness, not another
-- internally dominated vertex.  Thus no chosen predecessor hits that witness.
theorem clean_loses {s : F n} (hs : MaxInner arc s) (ll : ∀ v, ¬ arc v v)
    {x y v : Fin n} (hx : Nonprivate arc s x) (hyx : arc y x)
    (hc : card (Wits arc s x) = 1) (hv : Wits arc s x v) :
    ¬ arc y v ∧ Noninner arc (Swap s x y) v := by
  have hy := (np_swap arc hs.1 ll hx hyx).1
  have hnx := np_noinner arc hs.1 ll hx
  have hvx : v ≠ x := fun h => hnx.2 (h ▸ hv.1)
  have hu : ∀ w, Wits arc s x w → w = v := by
    intro w hw
    by_cases h : w = v
    · exact h
    · have h2 := card_union (a:=one w) (b:=one v) (by intro z (hz : z = w) (hz' : z = v); exact h (hz.symm.trans hz'))
      have hsub : incl (un (one w) (one v)) (Wits arc s x) := by
        intro z hz
        rcases hz with hz | hz
        · exact hz.symm ▸ hw
        · exact hz.symm ▸ hv
      have hm := card_mono hsub
      have h1 := card_one w
      have h1' := card_one v
      omega
  have hnyv : ¬ arc y v := by
    intro hyv
    have hold : incl (Inners arc s) (Inners arc (Swap s x y)) := by
      intro w hw
      have hwx : w ≠ x := fun h => hnx.2 (h ▸ hw)
      refine ⟨Or.inr ⟨hw.1,hwx⟩,?_⟩
      obtain ⟨u,hsu,huw⟩ := hw.2
      by_cases he : u = x
      · subst u
        by_cases h : ∃ z, s z ∧ z ≠ x ∧ arc z w
        · obtain ⟨z,hz,hzx,hzw⟩ := h
          exact ⟨z,Or.inr ⟨hz,hzx⟩,hzw⟩
        · have hwit : Wits arc s x w := ⟨hw,huw,fun z hz hzw => by
            by_cases hz' : z = x
            · exact hz'
            · exact False.elim (h ⟨z,hz,hz',hzw⟩)⟩
          exact ⟨y,Or.inl rfl,(hu w hwit).symm ▸ hyv⟩
      · exact ⟨u,Or.inr ⟨hsu,he⟩,huw⟩
    have hext : ¬ External arc s x := fun h => hx.2 ⟨hx.1,h⟩
    have hyi : Inners arc (Swap s x y) y := by
      obtain ⟨u,hu,huy⟩ := cover_old arc hs.1.1 hext y hy
      exact ⟨Or.inl rfl,u,Or.inr hu,huy⟩
    have hdis : disj (one y) (Inners arc s) := by
      intro z (hz : z = y) hz'
      exact hy (hz ▸ hz'.1)
    have hsub : incl (un (one y) (Inners arc s)) (Inners arc (Swap s x y)) := by
      intro z hz
      rcases hz with hz | hz
      · exact hz.symm ▸ hyi
      · exact hold z hz
    have h1 := card_union hdis
    have h2 := card_mono hsub
    have h3 := card_one y
    have h4 := hs.2 _ (np_swap arc hs.1 ll hx hyx).2
    omega
  refine ⟨hnyv,⟨Or.inr ⟨hv.1.1,hvx⟩,?_⟩⟩
  rintro ⟨_,u,hu',huv⟩
  rcases hu' with hu' | hu'
  · exact hnyv (hu' ▸ huv)
  · exact hu'.2 (hv.2.2 u hu'.1 huv)

-- Fixed-choice exchange paths.  Only original vertices in R can be removed.
-- The source of a permitted exchange is always clean in the CURRENT set.
inductive FixedRun (orig R : F n) (f : Fin n → Fin n) : F n → Prop where
  | start : FixedRun orig R f orig
  | step {t : F n} (h : FixedRun orig R f t) {x : Fin n} (hx : R x)
      (hn : Nonprivate arc t x) (hc : card (Wits arc t x) = 1) :
      FixedRun orig R f (Swap t x (f x))

def FixedInvariant (orig R : F n) (f : Fin n → Fin n) (t : F n) :=
  MaxInner arc t ∧ incl (diff orig R) t ∧
  incl (cap (Noninner arc orig) t) (Noninner arc t) ∧
  (∀ v, t v ∧ ¬ orig v ↔ ∃ x, R x ∧ ¬ t x ∧ f x = v) ∧
  (∀ x z, R x → R z → ¬ t x → ¬ t z → f x = f z → x = z)

theorem fixed_pred_outside {orig R : F n} {f : Fin n → Fin n}
    (hr : incl R (Noninner arc orig)) (hf : ∀ x, R x → arc (f x) x) :
    ∀ x, R x → ¬ orig (f x) := by
  intro x hx h
  exact (hr x hx).2 ⟨(hr x hx).1,f x,h,hf x hx⟩

theorem fixed_invariant {orig R : F n} {f : Fin n → Fin n}
    (hs : MaxInner arc orig) (ll : ∀ v, ¬ arc v v)
    (hr : incl R (Noninner arc orig)) (hf : ∀ x, R x → arc (f x) x)
    {t : F n} (run : FixedRun arc orig R f t) : FixedInvariant arc orig R f t := by
  induction run with
  | start =>
    refine ⟨hs,fun v h => h.1,fun v h => h.1,?_,?_⟩
    · intro v
      constructor
      · intro h; exact False.elim (h.2 h.1)
      · rintro ⟨x,hx,hn,_⟩; exact False.elim (hn (hr x hx).1)
    · intro x z hx hz hn; exact False.elim (hn (hr x hx).1)
  | @step t h x hx hn hc ih =>
    obtain ⟨hm,hretain,hni,hout,hinj⟩ := ih
    let y := f x
    have hyorig : ¬ orig y := fixed_pred_outside arc hr hf x hx
    have hxo : orig x := (hr x hx).1
    have hyt : ¬ t y := (np_swap arc hm.1 ll hn (hf x hx)).1
    have hs' := clean_swap arc hm ll hn (hf x hx) hc
    refine ⟨hs'.1,?_,?_,?_,?_⟩
    · intro v hv
      refine Or.inr ⟨hretain v hv,?_⟩
      intro he; exact hv.2 (he.symm ▸ hx)
    · intro v hv
      rcases hv.2 with he | h'
      · have he' : v = y := he
        exact False.elim (hyorig (he' ▸ hv.1.1))
      · exact hs'.2 v ⟨hni v ⟨hv.1,h'.1⟩,h'.2⟩
    · intro v
      constructor
      · intro hv
        rcases hv.1 with he | h'
        · refine ⟨x,hx,?_,he.symm⟩
          intro hsel
          rcases hsel with hsel | hsel
          · have he' : x = y := hsel
            exact hyorig (he' ▸ hxo)
          · exact hsel.2 rfl
        · obtain ⟨z,hz,hzt,he⟩ := (hout v).mp ⟨h'.1,hv.2⟩
          refine ⟨z,hz,?_,he⟩
          intro hsel
          rcases hsel with hsel | hsel
          · have he' : z = y := hsel
            exact hyorig (he' ▸ (hr z hz).1)
          · exact hzt hsel.1
      · rintro ⟨z,hz,hzt,he⟩
        have hzout := fixed_pred_outside arc hr hf z hz
        refine ⟨?_,he ▸ hzout⟩
        by_cases hzx : z = x
        · subst z; exact Or.inl he.symm
        · have hnzt : ¬ t z := fun ht => hzt (Or.inr ⟨ht,hzx⟩)
          have hv := (hout v).mpr ⟨z,hz,hnzt,he⟩
          exact Or.inr ⟨hv.1,fun hvx => hv.2 (hvx.symm ▸ hxo)⟩
    · intro a b ha hb hna hnb hab
      by_cases hax : a = x
      · subst a
        by_cases hbx : b = x
        · exact hbx.symm
        · have hnold : ¬ t b := fun h => hnb (Or.inr ⟨h,hbx⟩)
          have hyold := (hout y).mpr ⟨b,hb,hnold,hab.symm⟩
          exact False.elim (hyt hyold.1)
      · by_cases hbx : b = x
        · subst b
          have hnold : ¬ t a := fun h => hna (Or.inr ⟨h,hax⟩)
          have hyold := (hout y).mpr ⟨a,ha,hnold,hab⟩
          exact False.elim (hyt hyold.1)
        · exact hinj a b ha hb (fun h => hna (Or.inr ⟨h,hax⟩)) (fun h => hnb (Or.inr ⟨h,hbx⟩)) hab

-- The intended swaps need not be jointly feasible in advance.  At most
-- 2q-g prescribed original noninternal vertices need remain unswapped.
theorem fixed_exchange_saturation {orig R : F n} {f : Fin n → Fin n}
    (hs : MaxInner arc orig) (ll : ∀ v, ¬ arc v v)
    (sf : ∀ v, ∃ u, arc u v)
    (hr : incl R (Noninner arc orig)) (hf : ∀ x, R x → arc (f x) x)
    (q : Nat) (hq : ∀ t, MinDom arc t → card (Private arc t) ≤ q) :
    ∃ t : F n, FixedRun arc orig R f t ∧ FixedInvariant arc orig R f t ∧
      card (cap R t) + card orig ≤ 2*q := by
  classical
  let P (k : Nat) := ∃ t : F n, FixedRun arc orig R f t ∧ card (cap R t) = k
  obtain ⟨k,⟨t,run,he⟩,hmin⟩ := nat_min P ⟨card (cap R orig),orig,FixedRun.start,rfl⟩
  have inv := fixed_invariant arc hs ll hr hf run
  obtain ⟨hm,hret,hni,hout,hinj⟩ := inv
  have hnoclean : ∀ x, cap R t x → Nonprivate arc t x → card (Wits arc t x) ≠ 1 := by
    intro x hx hn hc
    let u := Swap t x (f x)
    have hrun : FixedRun arc orig R f u := FixedRun.step run hx.1 hn hc
    have hyR : ¬ R (f x) := fun h => fixed_pred_outside arc hr hf x hx.1 (hr _ h).1
    have hstep : ∀ v, cap R u v ↔ diff (cap R t) (one x) v := by
      intro v
      constructor
      · intro hv
        rcases hv.2 with he' | hv'
        · exact False.elim (hyR (he' ▸ hv.1))
        · exact ⟨⟨hv.1,hv'.1⟩,hv'.2⟩
      · intro hv
        exact ⟨hv.1.1,Or.inr ⟨hv.1.2,hv.2⟩⟩
    have hcard := card_congr hstep
    have hdiff := card_diff (a:=cap R t) (b:=one x) (fun v (hv : v = x) => hv.symm ▸ hx)
    have h1 := card_one x
    have h := hmin (card (cap R u)) ⟨u,hrun,rfl⟩
    omega
  let E := diff (Private arc t) (Inners arc t)
  have hsub : incl (cap R t) (un E (Dirty arc t)) := by
    intro v hv
    have hv' := hni v ⟨hr v hv.1,hv.2⟩
    by_cases hp : Private arc t v
    · exact Or.inl ⟨hp,hv'.2⟩
    · have hn : Nonprivate arc t v := ⟨hv.2,hp⟩
      have hpos := witness_positive arc hm ll sf hn
      have h := hnoclean v hv hn
      exact Or.inr ⟨hn,by omega⟩
  have hdis : disj E (Dirty arc t) := fun v hv hd => hd.1.2 hv.1
  have h1 := card_union hdis
  have h2 := card_mono hsub
  have h3 := dirty_capacity arc hm ll sf
  have h4 := card_diff (a:=Private arc t) (b:=Inners arc t) (inner_private arc hm.1 ll)
  have h5 := card_diff (a:=t) (b:=Private arc t) (fun _ h => h.1)
  have h6 := min_same arc hs.1 hm.1
  have h7 := hq t hm.1
  change card E + card (Inners arc t) = card (Private arc t) at h4
  change card (Nonprivate arc t) + card (Private arc t) = card t at h5
  exact ⟨t,run,⟨hm,hret,hni,hout,hinj⟩,by omega⟩

-- Internal vertices not serving as a sole witness of any nonprivate member
-- have bounded count; in particular this covers all multi-predecessor members.
def ExceptionalInternal (s : F n) : F n :=
  fun v => Inners arc s v ∧ ¬ ∃ x, Nonprivate arc s x ∧ Wits arc s x v

theorem exceptional_capacity {s : F n} (hs : MaxInner arc s) (ll : ∀ v, ¬ arc v v)
    (sf : ∀ v, ∃ u, arc u v) :
    card (Nonprivate arc s) + card (ExceptionalInternal arc s) ≤ card (Inners arc s) := by
  classical
  let B := Nonprivate arc s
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
  have hinj : ∀ x z, B x → B z → f x = f z → x = z := by
    intro x z hx hz he
    exact (hf z hz).2.2 x hx.1 (he ▸ (hf x hx).2.1)
  have hd : disj (img B f) (ExceptionalInternal arc s) := by
    intro v hv he
    obtain ⟨x,hx,rfl⟩ := hv
    exact he.2 ⟨x,hx,hf x hx⟩
  have hsub : incl (un (img B f) (ExceptionalInternal arc s)) (Inners arc s) := by
    intro v hv
    rcases hv with hv | hv
    · obtain ⟨x,hx,rfl⟩ := hv; exact (hf x hx).1
    · exact hv.1
  have h1 := card_img_eq B f hinj
  have h2 := card_union hd
  have h3 := card_mono hsub
  change card (img B f) = card (Nonprivate arc s) at h1
  omega

-- Pure scalar accounting for the six pruning stages and two later rotations.
theorem source_triangle_scalar (g q i m r τ s α β : Nat)
    (hs : 2*q = g+s) (ha : q = i+α) (hb : i+q = g+β)
    (hm : g ≤ m+q+β) (hr : r ≤ 15*s+6*β)
    (htri : m ≤ τ+r+2*s+2*(16*s+6*β)) :
    69*g ≤ 137*q+τ := by omega

#print axioms clean_loses
#print axioms fixed_invariant
#print axioms fixed_exchange_saturation
#print axioms exceptional_capacity
#print axioms source_triangle_scalar
end Trace55
