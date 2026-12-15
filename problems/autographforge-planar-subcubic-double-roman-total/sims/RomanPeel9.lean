import RomanCoreBridge9

namespace RomanPeel9
open RomanCoreBridge9
set_option linter.unusedSectionVars false

variable {V : Type} [DecidableEq V]

-- A residual pair system consists of distinct physical cores and witnesses,
-- not merely a simple pair graph. Exact incidence is asserted in the original
-- graph, even if additional witness-to-witness edges are present.
def PairSystem (E : V → V → Prop) (A Z : List V) : Prop :=
  (∀ a∈A, a∉Z) ∧
  ∀ z∈Z, ∃ u v, u∈A ∧ v∈A ∧ u≠v ∧ ∀ x∈A, E z x ↔ x=u ∨ x=v

def PairLink (E : V → V → Prop) (A Z : List V) (x y : V) : Prop :=
  y∈A ∧ y≠x ∧ ∃ z∈Z, E z x ∧ E z y

def DegreeThree (E : V → V → Prop) (A Z : List V) (x : V) : Prop :=
  ∃ a b c, PairLink E A Z x a ∧ PairLink E A Z x b ∧ PairLink E A Z x c ∧
    a≠b ∧ a≠c ∧ b≠c

def Covers (E : V → V → Prop) (S : List V) (x : V) : Prop := ∃ y∈S, E x y

theorem pairOther (E : V → V → Prop) (A Z : List V) (h : PairSystem E A Z)
    {x z : V} (hx : x∈A) (hz : z∈Z) (hE : E z x) :
    ∃ y, PairLink E A Z x y ∧ E z y := by
  obtain ⟨u,v,hu,hv,huv,exact⟩ := h.2 z hz
  rcases (exact x hx).1 hE with rfl|rfl
  · exact ⟨v,⟨hv,huv.symm,⟨z,hz,hE,(exact v hv).2 (Or.inr rfl)⟩⟩,(exact v hv).2 (Or.inr rfl)⟩
  · exact ⟨u,⟨hu,huv,⟨z,hz,hE,(exact u hu).2 (Or.inl rfl)⟩⟩,(exact u hu).2 (Or.inl rfl)⟩

theorem nodup_of_map_nodup' {X Y : Type} (f : X → Y) (xs : List X) (hn : (xs.map f).Nodup) : xs.Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons,List.nodup_cons] at hn
    exact List.nodup_cons.2 ⟨fun h => hn.1 (List.mem_map.2 ⟨a,h,rfl⟩),ih hn.2⟩

theorem attachNodup (A : List V) (hn : A.Nodup) : A.attach.Nodup := by
  apply nodup_of_map_nodup' Subtype.val
  simpa [List.attach_map_val] using hn

-- Transfer the exact finite residual graph to the typed root theorem.
theorem highDegreeCover (E : V → V → Prop) (sym : ∀ u v, E u v → E v u)
    (claw : TypedOddCycle9.ClawFree E) (A Z : List V) (hn : A.Nodup)
    (hs : PairSystem E A Z) (deg : ∀ x∈A, DegreeThree E A Z x) :
    ∃ S : List V, 3*S.length ≤ 4*A.length ∧ ∀ x, x∈A ∨ x∈Z → Covers E S x := by
  classical
  let C := {x : V // x∈A}
  let W := {x : V // x∈Z}
  let embed : Sum C W → V := fun e => match e with | .inl x => x.val | .inr z => z.val
  have embinj : ∀ e f, embed e=embed f → e=f := by
    rintro (a|z) (b|w) he
    · exact congrArg Sum.inl (Subtype.ext he)
    · change a.val = w.val at he
      exact False.elim (hs.1 a.val a.property (he.symm ▸ w.property))
    · change z.val = b.val at he
      exact False.elim (hs.1 b.val b.property (he ▸ z.property))
    · exact congrArg Sum.inr (Subtype.ext he)
  let E' : Sum C W → Sum C W → Prop := fun e f => E (embed e) (embed f)
  have sy : ∀ e f, E' e f → E' f e := fun _ _ h => sym _ _ h
  have cl : TypedOddCycle9.ClawFree E' := by
    intro c a b d ha hb hd hab had hbd
    exact claw (embed c) (embed a) (embed b) (embed d) ha hb hd
      (fun h => hab (embinj _ _ h)) (fun h => had (embinj _ _ h)) (fun h => hbd (embinj _ _ h))
  have hex : ∀ z : W, ∃ l r : C, l≠r ∧ ∀ x : C, E z.val x.val ↔ x=l ∨ x=r := by
    intro z
    obtain ⟨u,v,hu,hv,huv,exact⟩ := hs.2 z.val z.property
    refine ⟨⟨u,hu⟩,⟨v,hv⟩,fun h => huv (congrArg Subtype.val h),?_⟩
    intro x
    rw [exact x.val x.property]
    constructor
    · rintro (h|h)
      · exact Or.inl (Subtype.ext h)
      · exact Or.inr (Subtype.ext h)
    · rintro (h|h)
      · exact Or.inl (congrArg Subtype.val h)
      · exact Or.inr (congrArg Subtype.val h)
  let L : W → C := fun z => Classical.choose (hex z)
  let R : W → C := fun z => Classical.choose (Classical.choose_spec (hex z))
  have spec : ∀ z, L z ≠ R z ∧ ∀ x : C, E z.val x.val ↔ x=L z ∨ x=R z :=
    fun z => Classical.choose_spec (Classical.choose_spec (hex z))
  have hne : ∀ z, L z≠R z := fun z => (spec z).1
  have inc : ∀ x z, E' (.inl x) (.inr z) ↔ Touch L R x z := by
    intro x z
    constructor
    · intro h
      rcases ((spec z).2 x).1 (sym _ _ h) with h|h
      · exact Or.inl h.symm
      · exact Or.inr h.symm
    · rintro (h|h)
      · exact sym _ _ (((spec z).2 x).2 (Or.inl h.symm))
      · exact sym _ _ (((spec z).2 x).2 (Or.inr h.symm))
  have nearOfLink : ∀ (x y : C), PairLink E A Z x.val y.val → ∃ w : Near L R x, other L R x w.val=y := by
    intro x y h
    obtain ⟨_,hyx,z,hz,hzx,hzy⟩ := h
    let w : W := ⟨z,hz⟩
    have hx : Touch L R x w := (inc x w).1 (sym _ _ hzx)
    have hy : Touch L R y w := (inc y w).1 (sym _ _ hzy)
    exact ⟨⟨w,hx⟩,other_unique L R hx hy (fun e => hyx (congrArg Subtype.val e))⟩
  have d3 : ThreeTypes L R := by
    intro x
    obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := deg x.val x.property
    let a' : C := ⟨a,ha.1⟩
    let b' : C := ⟨b,hb.1⟩
    let c' : C := ⟨c,hc.1⟩
    obtain ⟨u,hu⟩ := nearOfLink x a' ha
    obtain ⟨v,hv⟩ := nearOfLink x b' hb
    obtain ⟨w,hw⟩ := nearOfLink x c' hc
    refine ⟨u,v,w,?_,?_,?_⟩
    · rw [hu,hv]; exact fun e => hab (congrArg Subtype.val e)
    · rw [hu,hw]; exact fun e => hac (congrArg Subtype.val e)
    · rw [hv,hw]; exact fun e => hbc (congrArg Subtype.val e)
  obtain ⟨S,hS,hd⟩ := residualTotalDomination L R E' sy cl hne inc d3 A.attach (attachNodup A hn) (List.mem_attach A)
  refine ⟨S.map embed,?_,?_⟩
  · rw [List.length_map]
    rw [List.length_attach] at hS
    exact hS
  · intro x hx
    rcases hx with hx|hx
    · obtain ⟨f,hf,he⟩ := hd (.inl ⟨x,hx⟩)
      exact ⟨embed f,List.mem_map.2 ⟨f,hf,rfl⟩,he⟩
    · obtain ⟨f,hf,he⟩ := hd (.inr ⟨x,hx⟩)
      exact ⟨embed f,List.mem_map.2 ⟨f,hf,rfl⟩,he⟩

-- A low-degree pivot gives a nonempty removable core set and a literal
-- selected list covering all removed cores and ALL incident physical zeros.
theorem smallPeel (E : V → V → Prop) (sym : ∀ u v, E u v → E v u)
    (noiso : ∀ v, ∃ w, E v w) (A Z : List V) (hs : PairSystem E A Z)
    (x : V) (hx : x∈A) (low : ¬ DegreeThree E A Z x) :
    ∃ (R S : List V), R.Nodup ∧ (∀ r∈R, r∈A) ∧ 0<R.length ∧
      3*S.length ≤ 4*R.length ∧ (∀ r∈R, Covers E S r) ∧
      (∀ z∈Z, (∃ r∈R, E z r) → Covers E S z) := by
  classical
  by_cases h1 : ∃ y, PairLink E A Z x y
  · obtain ⟨y,hy⟩ := h1
    obtain ⟨hyA,hyx,w,hwZ,hwx,hwy⟩ := hy
    have hy : PairLink E A Z x y := ⟨hyA,hyx,w,hwZ,hwx,hwy⟩
    by_cases h2 : ∃ v, PairLink E A Z x v ∧ v≠y
    · obtain ⟨v,hv,hvy⟩ := h2
      obtain ⟨hvA,hvx,t,htZ,htx,htv⟩ := hv
      have hv : PairLink E A Z x v := ⟨hvA,hvx,t,htZ,htx,htv⟩
      have only : ∀ q, PairLink E A Z x q → q=y ∨ q=v := by
        intro q hq
        by_cases hqy : q=y
        · exact Or.inl hqy
        · by_cases hqv : q=v
          · exact Or.inr hqv
          · exact False.elim (low ⟨y,v,q,hy,hv,hq,hvy.symm,(fun h => hqy h.symm),(fun h => hqv h.symm)⟩)
      refine ⟨[x,y,v],[y,v,w,t],?_,?_,by simp,by simp,?_,?_⟩
      · simp [hyx.symm,hvx.symm,hvy.symm]
      · intro r hr
        simp only [List.mem_cons,List.mem_nil_iff,or_false] at hr
        rcases hr with rfl|rfl|rfl <;> assumption
      · intro r hr
        simp only [List.mem_cons,List.mem_nil_iff,or_false] at hr
        rcases hr with rfl|rfl|rfl
        · exact ⟨w,by simp,sym _ _ hwx⟩
        · exact ⟨w,by simp,sym _ _ hwy⟩
        · exact ⟨t,by simp,sym _ _ htv⟩
      · intro z hz h
        obtain ⟨r,hr,her⟩ := h
        simp only [List.mem_cons,List.mem_nil_iff,or_false] at hr
        rcases hr with h|h|h
        · rw [h] at her
          obtain ⟨q,hq,hezq⟩ := pairOther E A Z hs hx hz her
          rcases only q hq with hq'|hq'
          · exact ⟨y,by simp,hq' ▸ hezq⟩
          · exact ⟨v,by simp,hq' ▸ hezq⟩
        · exact ⟨y,by simp,h ▸ her⟩
        · exact ⟨v,by simp,h ▸ her⟩
    · have only : ∀ q, PairLink E A Z x q → q=y := by
        intro q hq
        exact Classical.byContradiction (fun h => h2 ⟨q,hq,h⟩)
      refine ⟨[x,y],[y,w],?_,?_,by simp,by simp,?_,?_⟩
      · simp [hyx.symm]
      · intro r hr
        simp only [List.mem_cons,List.mem_nil_iff,or_false] at hr
        rcases hr with rfl|rfl <;> assumption
      · intro r hr
        simp only [List.mem_cons,List.mem_nil_iff,or_false] at hr
        rcases hr with rfl|rfl
        · exact ⟨w,by simp,sym _ _ hwx⟩
        · exact ⟨w,by simp,sym _ _ hwy⟩
      · intro z hz h
        obtain ⟨r,hr,her⟩ := h
        simp only [List.mem_cons,List.mem_nil_iff,or_false] at hr
        rcases hr with h|h
        · rw [h] at her
          obtain ⟨q,hq,hezq⟩ := pairOther E A Z hs hx hz her
          have he := only q hq
          exact ⟨y,by simp,he ▸ hezq⟩
        · exact ⟨y,by simp,h ▸ her⟩
  · obtain ⟨w,hw⟩ := noiso x
    refine ⟨[x],[w],by simp,?_,by simp,by simp,?_,?_⟩
    · intro r hr; simp at hr; exact hr ▸ hx
    · intro r hr; simp at hr; exact ⟨w,by simp,hr.symm ▸ hw⟩
    · intro z hz h
      obtain ⟨r,hr,her⟩ := h
      simp at hr; subst r
      obtain ⟨q,hq,_⟩ := pairOther E A Z hs hx hz her
      exact False.elim (h1 ⟨q,hq⟩)

def eraseMany (A R : List V) : List V :=
  match R with
  | [] => A
  | r::rs => eraseMany (A.erase r) rs

theorem eraseMany_nodup (A R : List V) (hn : A.Nodup) : (eraseMany A R).Nodup := by
  induction R generalizing A with
  | nil => exact hn
  | cons r rs ih => exact ih _ (hn.erase r)

theorem mem_eraseMany (A R : List V) (hn : A.Nodup) (x : V) :
    x∈eraseMany A R ↔ x∈A ∧ x∉R := by
  induction R generalizing A with
  | nil => simp [eraseMany]
  | cons r rs ih =>
    rw [eraseMany,ih _ (hn.erase r),hn.mem_erase_iff]
    simp only [List.mem_cons,not_or]
    grind

theorem eraseMany_length (A R : List V) (hn : A.Nodup) (hr : R.Nodup)
    (sub : ∀ r∈R, r∈A) : (eraseMany A R).length+R.length=A.length := by
  induction R generalizing A with
  | nil => simp [eraseMany]
  | cons r rs ih =>
    have hr' := List.nodup_cons.1 hr
    have hm : r∈A := sub r (by simp)
    have hsub : ∀ s∈rs, s∈A.erase r := by
      intro s hs
      exact (hn.mem_erase_iff).2 ⟨fun h => hr'.1 (h ▸ hs),sub s (by simp [hs])⟩
    have h := ih (A.erase r) (hn.erase r) hr'.2 hsub
    have hl := List.length_erase_of_mem hm
    have hp := List.length_pos_of_mem hm
    simp only [eraseMany,List.length_cons]
    omega

-- The surviving witnesses have neither endpoint removed, so their two
-- exact original endpoints remain. This is the invariant of the recursion.
theorem pairAfterPeel (E : V → V → Prop) (A Z R : List V) (hn : A.Nodup) (hs : PairSystem E A Z)
    (Z' : List V) (hz' : ∀ z, z∈Z' ↔ z∈Z ∧ ¬ ∃ r∈R, E z r) :
    PairSystem E (eraseMany A R) Z' := by
  constructor
  · intro a ha hz
    exact hs.1 a ((mem_eraseMany A R hn a).1 ha).1 ((hz' a).1 hz).1
  · intro z hz
    obtain ⟨hz0,hno⟩ := (hz' z).1 hz
    obtain ⟨u,v,hu,hv,huv,hex⟩ := hs.2 z hz0
    have hnu : u∉R := fun h => hno ⟨u,h,(hex u hu).2 (Or.inl rfl)⟩
    have hnv : v∉R := fun h => hno ⟨v,h,(hex v hv).2 (Or.inr rfl)⟩
    refine ⟨u,v,(mem_eraseMany A R hn u).2 ⟨hu,hnu⟩,(mem_eraseMany A R hn v).2 ⟨hv,hnv⟩,huv,?_⟩
    intro x hx
    exact hex x ((mem_eraseMany A R hn x).1 hx).1

-- Full residual theorem, all degrees. Well-founded recursion on the actual
-- number of cores. The selected list may contain duplicates, so its support
-- can only be smaller. No bound on witness multiplicity is imposed.
theorem pairSystemCover (E : V → V → Prop) (sym : ∀ u v, E u v → E v u)
    (claw : TypedOddCycle9.ClawFree E) (noiso : ∀ v, ∃ w, E v w)
    (A Z : List V) (hn : A.Nodup) (hs : PairSystem E A Z) :
    ∃ S : List V, 3*S.length ≤ 4*A.length ∧ ∀ x, x∈A ∨ x∈Z → Covers E S x := by
  classical
  by_cases high : ∀ x∈A, DegreeThree E A Z x
  · exact highDegreeCover E sym claw A Z hn hs high
  · have hex : ∃ x, x∈A ∧ ¬ DegreeThree E A Z x := by
      apply Classical.byContradiction
      intro h
      apply high
      intro x hx
      exact Classical.byContradiction (fun hdeg => h ⟨x,hx,hdeg⟩)
    obtain ⟨x,hx,low⟩ := hex
    obtain ⟨R,P,hr,sub,pos,cost,corecov,zerocov⟩ := smallPeel E sym noiso A Z hs x hx low
    let A' := eraseMany A R
    let Z' := Z.filter (fun z => decide (¬ ∃ r∈R, E z r))
    have hz' : ∀ z, z∈Z' ↔ z∈Z ∧ ¬ ∃ r∈R, E z r := by
      intro z; simp [Z',List.mem_filter]
    have hlen : A'.length+R.length=A.length := eraseMany_length A R hn hr sub
    have hlt : A'.length<A.length := by omega
    obtain ⟨S,hslen,hcov⟩ := pairSystemCover E sym claw noiso A' Z'
      (eraseMany_nodup A R hn) (pairAfterPeel E A Z R hn hs Z' hz')
    refine ⟨P++S,?_,?_⟩
    · rw [List.length_append]; omega
    · intro v hv
      have left : Covers E P v → Covers E (P++S) v := by
        rintro ⟨w,hw,he⟩; exact ⟨w,List.mem_append.2 (Or.inl hw),he⟩
      have right : Covers E S v → Covers E (P++S) v := by
        rintro ⟨w,hw,he⟩; exact ⟨w,List.mem_append.2 (Or.inr hw),he⟩
      rcases hv with hv|hv
      · by_cases h : v∈R
        · exact left (corecov v h)
        · exact right (hcov v (Or.inl ((mem_eraseMany A R hn v).2 ⟨hv,h⟩)))
      · by_cases h : ∃ r∈R, E v r
        · exact left (zerocov v hv h)
        · exact right (hcov v (Or.inr ((hz' v).2 ⟨hv,h⟩)))
termination_by A.length

end RomanPeel9
#print axioms RomanPeel9.highDegreeCover
#print axioms RomanPeel9.smallPeel
#print axioms RomanPeel9.eraseMany_length
#print axioms RomanPeel9.pairAfterPeel
#print axioms RomanPeel9.pairSystemCover
