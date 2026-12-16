import Std

namespace CertifiedLeaf29

variable {V : Type} (a : V → V → Prop)
def Sym : Prop := ∀ x y, a x y → a y x
def Loopless : Prop := ∀ x, ¬ a x x
def LeafAt (l s : V) : Prop := a l s ∧ ∀ x, a l x → x = s
def Leaf (l : V) : Prop := ∃ s, LeafAt a l s
def Support (s : V) : Prop := ∃ l, LeafAt a l s
def Weak (s : V) : Prop := ∃ l, LeafAt a l s ∧ ∀ k, LeafAt a k s → k = l
def Residual (x : V) : Prop := ¬ Leaf a x ∧ ¬ Support a x
def Del (l : V) : V → V → Prop := fun x y => x ≠ l ∧ y ≠ l ∧ a x y
def HasTwo (s : V) : Prop := ∃ u v, u ≠ v ∧ a s u ∧ a s v
def Good : Prop := Sym a ∧ Loopless a ∧
  (∀ x, ∃ y, a x y) ∧ ∀ l s, LeafAt a l s → ¬ Leaf a s
def Mark (D : V → Prop) (s : V) : Prop := Weak a s ∧ ∀ x, a s x → ¬ Leaf a x → D x
def Valid (Active D : V → Prop) : Prop :=
  (∀ x, D x → Active x) ∧ (∀ s, Support a s → D s) ∧
  (∀ x, Leaf a x → ¬ D x) ∧
  (∀ x, Active x → ¬ D x → ∃ y, D y ∧ a x y)

def XRes (X : V → Prop) : Prop := ∀ x, X x → Residual a x
def OldSet (X : V → Prop) : V → Prop := fun x => Support a x ∨ X x
def OmitSet (s : V) (X : V → Prop) : V → Prop :=
  fun x => (Support a x ∧ x ≠ s) ∨ X x
def T (X : V → Prop) : Prop :=
  XRes a X ∧ ∀ x, Residual a x → ¬ X x → ∃ y, OldSet a X y ∧ a x y
def T0 (s : V) (X : V → Prop) : Prop :=
  XRes a X ∧ (∀ x, Residual a x → ¬ X x → ∃ y, OmitSet a s X y ∧ a x y) ∧
  ∃ y, OmitSet a s X y ∧ a s y

theorem leaf_unique {l s t : V} (h : LeafAt a l s) (h' : LeafAt a l t) : t = s := h.2 t h'.1

theorem support_nonleaf (hg : Good a) {s : V} (hs : Support a s) : ¬ Leaf a s := by
  obtain ⟨l,hl⟩ := hs
  exact hg.2.2.2 l s hl

theorem two_nonleaf {s : V} (h : HasTwo a s) : ¬ Leaf a s := by
  rintro ⟨w,hw⟩
  obtain ⟨u,v,hn,hu,hv⟩ := h
  exact hn ((hw.2 u hu).trans (hw.2 v hv).symm)

theorem leaf_del_other (hsym : Sym a) {l s x : V}
    (hls : LeafAt a l s) (hxl : x ≠ l) (hxs : x ≠ s) :
    ∀ y, Del a l x y ↔ a x y := by
  intro y
  constructor
  · exact fun h => h.2.2
  · intro h
    refine ⟨hxl,?_,h⟩
    intro hy
    subst y
    exact hxs (hls.2 x (hsym x l h))

theorem leafAt_del_many (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (hremain : HasTwo (Del a l) s) (x y : V) :
    LeafAt (Del a l) x y ↔ LeafAt a x y ∧ x ≠ l := by
  have hns : ¬ Leaf a s := support_nonleaf a hg ⟨l,hls⟩
  have hnds : ¬ Leaf (Del a l) s := two_nonleaf _ hremain
  by_cases hxl : x = l
  · subst x
    simp [LeafAt,Del]
  by_cases hxs : x = s
  · subst x
    exact ⟨fun h => False.elim (hnds ⟨y,h⟩), fun h => False.elim (hns ⟨y,h.1⟩)⟩
  have he := leaf_del_other a hg.1 hls hxl hxs
  simp only [LeafAt, he]
  exact ⟨fun h => ⟨h,hxl⟩,And.left⟩

theorem leaf_del_many (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (hremain : HasTwo (Del a l) s) (x : V) :
    Leaf (Del a l) x ↔ Leaf a x ∧ x ≠ l := by
  simp only [Leaf,leafAt_del_many a hg hls hremain]
  constructor
  · rintro ⟨t,ht,hn⟩
    exact ⟨⟨t,ht⟩,hn⟩
  · rintro ⟨⟨t,ht⟩,hn⟩
    exact ⟨t,ht,hn⟩

theorem support_del_many (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (hremain : HasTwo (Del a l) s) (x : V) :
    Support (Del a l) x ↔ ∃ t, LeafAt a t x ∧ t ≠ l := by
  simp only [Support,leafAt_del_many a hg hls hremain]

theorem support_del_weak (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (huniq : ∀ t, LeafAt a t s → t = l)
    (hremain : HasTwo (Del a l) s) (x : V) :
    Support (Del a l) x ↔ Support a x ∧ x ≠ s := by
  rw [support_del_many a hg hls hremain]
  constructor
  · rintro ⟨t,ht,htl⟩
    refine ⟨⟨t,ht⟩,?_⟩
    intro h
    subst x
    exact htl (huniq t ht)
  · rintro ⟨⟨t,ht⟩,hn⟩
    refine ⟨t,ht,?_⟩
    intro h
    subst t
    exact hn (leaf_unique a hls ht)

theorem weak_del_weak (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (huniq : ∀ t, LeafAt a t s → t = l)
    (hremain : HasTwo (Del a l) s) (x : V) :
    Weak (Del a l) x ↔ Weak a x ∧ x ≠ s := by
  have hh := leafAt_del_many a hg hls hremain
  constructor
  · rintro ⟨t,ht,hall⟩
    have hS : Support (Del a l) x := ⟨t,ht⟩
    have hns := ((support_del_weak a hg hls huniq hremain x).mp hS).2
    have ht' := (hh t x).mp ht
    refine ⟨⟨t,ht'.1,?_⟩,hns⟩
    intro k hk
    have hkl : k ≠ l := by
      intro he
      subst k
      exact hns (leaf_unique a hls hk)
    exact hall k ((hh k x).mpr ⟨hk,hkl⟩)
  · rintro ⟨⟨t,ht,hall⟩,hns⟩
    have htl : t ≠ l := by
      intro he
      subst t
      exact hns (leaf_unique a hls ht)
    exact ⟨t,(hh t x).mpr ⟨ht,htl⟩,fun k hk => hall k ((hh k x).mp hk).1⟩

theorem oldset_valid (hg : Good a) {X : V → Prop} (hT : T a X) :
    Valid a (fun _ => True) (OldSet a X) := by
  refine ⟨fun _ _ => trivial,fun _ h => Or.inl h,?_,?_⟩
  · intro x hl hs
    rcases hs with hs | hx
    · exact support_nonleaf a hg hs hl
    · exact (hT.1 x hx).1 hl
  · intro x _ hx
    by_cases hL : Leaf a x
    · obtain ⟨s,hls⟩ := hL
      exact ⟨s,Or.inl ⟨x,hls⟩,hls.1⟩
    · exact hT.2 x ⟨hL,fun hs => hx (Or.inl hs)⟩ (fun hx' => hx (Or.inr hx'))

theorem oldset_nonleaf (hg : Good a) {X : V → Prop} (hX : XRes a X) :
    ∀ x, Leaf a x → ¬ OldSet a X x := by
  intro x hl hx
  rcases hx with hs | hx
  · exact support_nonleaf a hg hs hl
  · exact (hX x hx).1 hl

theorem omit_nonleaf (hg : Good a) {s : V} {X : V → Prop} (hX : XRes a X) :
    ∀ x, Leaf a x → ¬ OmitSet a s X x := by
  intro x hl hx
  exact oldset_nonleaf a hg hX x hl (hx.elim (fun h => Or.inl h.1) Or.inr)

theorem omit_s {s : V} {X : V → Prop} (hs : Support a s) (hX : XRes a X) :
    ¬ OmitSet a s X s := by
  rintro (h|h)
  · exact h.2 rfl
  · exact (hX s h).2 hs

theorem omit_other {s x : V} {X : V → Prop} (hxs : x ≠ s) :
    OmitSet a s X x ↔ OldSet a X x := by
  simp [OmitSet,OldSet,hxs]

-- The selected-s branch of the weak degree>=3 leaf deletion.
theorem weak_keep_valid (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (huniq : ∀ t, LeafAt a t s → t = l)
    (hremain : HasTwo (Del a l) s) {X : V → Prop} (hX : XRes a X) :
    Valid (Del a l) (fun x => x ≠ l) (OldSet a X) ↔ T a X := by
  have hL : Leaf a l := ⟨s,hls⟩
  have hs : Support a s := ⟨l,hls⟩
  have hno := oldset_nonleaf a hg hX
  constructor
  · intro hv
    refine ⟨hX,?_⟩
    intro x hR hx
    have hxl : x ≠ l := fun e => hR.1 (e ▸ hL)
    obtain ⟨y,hy,hedge⟩ := hv.2.2.2 x hxl (fun ho => ho.elim hR.2 hx)
    exact ⟨y,hy,hedge.2.2⟩
  · intro hT
    have hv := oldset_valid a hg hT
    refine ⟨?_,?_,?_,?_⟩
    · intro x hx he
      exact hno l hL (he ▸ hx)
    · intro x h
      exact Or.inl ((support_del_weak a hg hls huniq hremain x).mp h).1
    · intro x h
      exact hno x ((leaf_del_many a hg hls hremain x).mp h).1
    · intro x hxl hx
      obtain ⟨y,hy,he⟩ := hv.2.2.2 x trivial hx
      exact ⟨y,hy,hxl,fun e => hno l hL (e ▸ hy),he⟩

-- The omitted-s branch; the second constraint on T0 is domination of s.
theorem weak_omit_valid (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (huniq : ∀ t, LeafAt a t s → t = l)
    (hremain : HasTwo (Del a l) s) {X : V → Prop} (hX : XRes a X) :
    Valid (Del a l) (fun x => x ≠ l) (OmitSet a s X) ↔ T0 a s X := by
  have hL : Leaf a l := ⟨s,hls⟩
  have hs : Support a s := ⟨l,hls⟩
  have hsl : s ≠ l := fun e => hg.2.1 l (e ▸ hls.1)
  have hno := omit_nonleaf a hg (s:=s) hX
  constructor
  · intro hv
    refine ⟨hX,?_,?_⟩
    · intro x hR hx
      have hxl : x ≠ l := fun e => hR.1 (e ▸ hL)
      obtain ⟨y,hy,he⟩ := hv.2.2.2 x hxl (fun ho => ho.elim (fun h => hR.2 h.1) hx)
      exact ⟨y,hy,he.2.2⟩
    · obtain ⟨y,hy,he⟩ := hv.2.2.2 s hsl (omit_s a hs hX)
      exact ⟨y,hy,he.2.2⟩
  · rintro ⟨_,hcov,hsdom⟩
    refine ⟨?_,?_,?_,?_⟩
    · intro x hx he
      exact hno l hL (he ▸ hx)
    · intro x h
      exact Or.inl ((support_del_weak a hg hls huniq hremain x).mp h)
    · intro x h
      exact hno x ((leaf_del_many a hg hls hremain x).mp h).1
    · intro x hxl hx
      have hdom : ∃ y, OmitSet a s X y ∧ a x y := by
        by_cases hxs : x = s
        · exact hxs.symm ▸ hsdom
        by_cases hleaf : Leaf a x
        · obtain ⟨y,hxy⟩ := hleaf
          have hys : y ≠ s := by
            intro he
            subst y
            exact hxl (huniq x hxy)
          exact ⟨y,Or.inl ⟨⟨x,hxy⟩,hys⟩,hxy.1⟩
        · exact hcov x ⟨hleaf,fun h => hx (Or.inl ⟨h,hxs⟩)⟩ (fun h => hx (Or.inr h))
      obtain ⟨y,hy,he⟩ := hdom
      exact ⟨y,hy,hxl,fun e => hno l hL (e ▸ hy),he⟩

-- Marks of all other weak supports are unchanged when s is retained.
theorem weak_keep_mark (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (huniq : ∀ t, LeafAt a t s → t = l)
    (hremain : HasTwo (Del a l) s) (D : V → Prop) (w : V) :
    Mark (Del a l) D w ↔ Mark a D w ∧ w ≠ s := by
  have hW := weak_del_weak a hg hls huniq hremain w
  have hL : Leaf a l := ⟨s,hls⟩
  constructor
  · rintro ⟨hw,hm⟩
    obtain ⟨hw',hws⟩ := hW.mp hw
    refine ⟨⟨hw',?_⟩,hws⟩
    intro x hwe hnl
    have hxl : x ≠ l := fun e => hnl (e ▸ hL)
    have hwS : Support a w := by
      obtain ⟨t,ht,_⟩ := hw'
      exact ⟨t,ht⟩
    have hwl : w ≠ l := fun e => support_nonleaf a hg hwS (e ▸ hL)
    exact hm x ⟨hwl,hxl,hwe⟩ (fun h => hnl ((leaf_del_many a hg hls hremain x).mp h).1)
  · rintro ⟨⟨hw,hm⟩,hws⟩
    refine ⟨hW.mpr ⟨hw,hws⟩,?_⟩
    intro x he hn
    exact hm x he.2.2 (fun h => hn ((leaf_del_many a hg hls hremain x).mpr ⟨h,he.2.1⟩))

-- Omitting s kills precisely the marks of its adjacent weak supports.
theorem weak_omit_mark (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (huniq : ∀ t, LeafAt a t s → t = l)
    (hremain : HasTwo (Del a l) s) {X : V → Prop} (hX : XRes a X) (w : V) :
    Mark (Del a l) (OmitSet a s X) w ↔
      Mark a (OldSet a X) w ∧ w ≠ s ∧ ¬ a w s := by
  rw [weak_keep_mark a hg hls huniq hremain]
  have hs : Support a s := ⟨l,hls⟩
  have hsN := support_nonleaf a hg hs
  constructor
  · rintro ⟨⟨hw,hm⟩,hne⟩
    refine ⟨⟨hw,?_⟩,hne,?_⟩
    · intro x he hn
      rcases hm x he hn with h | h
      · exact Or.inl h.1
      · exact Or.inr h
    · intro he
      exact omit_s a hs hX (hm s he hsN)
  · rintro ⟨⟨hw,hm⟩,hne,hns⟩
    refine ⟨⟨hw,?_⟩,hne⟩
    intro x he hn
    have hxs : x ≠ s := fun e => hns (e ▸ he)
    exact (omit_other a hxs).mpr (hm x he hn)

-- Every new relaxed feasible set in the weak degree>=3 case comes
-- from one of the two branches, with the original residual variables.
theorem weak_branch_exhaustive (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (huniq : ∀ t, LeafAt a t s → t = l)
    (hremain : HasTwo (Del a l) s) {D : V → Prop}
    (hv : Valid (Del a l) (fun x => x ≠ l) D) :
    ∃ X, XRes a X ∧
      ((T a X ∧ ∀ x, D x ↔ OldSet a X x) ∨
       (T0 a s X ∧ ∀ x, D x ↔ OmitSet a s X x)) := by
  let X : V → Prop := fun x => D x ∧ Residual a x
  have hX : XRes a X := fun _ h => h.2
  have hs : Support a s := ⟨l,hls⟩
  have hsN := support_nonleaf a hg hs
  have hL : Leaf a l := ⟨s,hls⟩
  have hDnotL : ∀ x, Leaf a x → ¬ D x := by
    intro x hl hd
    by_cases hxl : x = l
    · exact hv.1 x hd hxl
    · exact hv.2.2.1 x ((leaf_del_many a hg hls hremain x).mpr ⟨hl,hxl⟩) hd
  refine ⟨X,hX,?_⟩
  by_cases hDs : D s
  · left
    have he : ∀ x, D x ↔ OldSet a X x := by
      intro x
      constructor
      · intro hd
        by_cases hS : Support a x
        · exact Or.inl hS
        · exact Or.inr ⟨hd,fun h => hDnotL x h hd,hS⟩
      · rintro (hS | hx)
        · by_cases hxs : x = s
          · exact hxs.symm ▸ hDs
          · exact hv.2.1 x ((support_del_weak a hg hls huniq hremain x).mpr ⟨hS,hxs⟩)
        · exact hx.1
    have heq : D = OldSet a X := funext (fun x => propext (he x))
    exact ⟨(weak_keep_valid a hg hls huniq hremain hX).mp (heq ▸ hv),he⟩
  · right
    have he : ∀ x, D x ↔ OmitSet a s X x := by
      intro x
      constructor
      · intro hd
        by_cases hS : Support a x
        · exact Or.inl ⟨hS,fun e => hDs (e ▸ hd)⟩
        · exact Or.inr ⟨hd,fun h => hDnotL x h hd,hS⟩
      · rintro (hS | hx)
        · exact hv.2.1 x ((support_del_weak a hg hls huniq hremain x).mpr hS)
        · exact hx.1
    have heq : D = OmitSet a s X := funext (fun x => propext (he x))
    exact ⟨(weak_omit_valid a hg hls huniq hremain hX).mp (heq ▸ hv),he⟩

open Classical
noncomputable def card (vs : List V) (P : V → Prop) : Nat :=
  (vs.filter (fun x => decide (P x))).length

theorem card_cons (x : V) (vs : List V) (P : V → Prop) :
    card (x::vs) P = card vs P + (if P x then 1 else 0) := by
  by_cases hx : P x <;> simp [card,hx]

theorem card_congr (vs : List V) {P Q : V → Prop} (h : ∀ x, P x ↔ Q x) :
    card vs P = card vs Q := by
  have he : P = Q := funext (fun x => propext (h x))
  rw [he]

theorem card_split (vs : List V) (P Q : V → Prop) :
    card vs P = card vs (fun x => P x ∧ Q x) + card vs (fun x => P x ∧ ¬ Q x) := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih =>
    rw [card_cons,card_cons,card_cons]
    by_cases hp : P x <;> by_cases hq : Q x <;> simp [hp,hq] <;> omega

theorem card_empty (vs : List V) {P : V → Prop} (h : ∀ x, ¬ P x) :
    card vs P = 0 := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih => rw [card_cons,ih]; simp [h x]


theorem card_no_mem (vs : List V) {P : V → Prop} (h : ∀ x, x ∈ vs → ¬ P x) :
    card vs P = 0 := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih =>
    rw [card_cons,ih (fun y hy => h y (List.mem_cons.mpr (Or.inr hy)))]
    simp [h x (List.mem_cons.mpr (Or.inl rfl))]

theorem card_singleton (vs : List V) (hn : vs.Nodup) {s : V} (hs : s ∈ vs) :
    card vs (fun x => x = s) = 1 := by
  induction vs with
  | nil => simp at hs
  | cons x xs ih =>
    rw [card_cons]
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hs with he | hm
    · subst x
      have hzero := card_no_mem xs (P := fun x => x = s) (fun y hy he => hx (he ▸ hy))
      simp [hzero]
    · have hne : x ≠ s := fun e => hx (e.symm ▸ hm)
      simp [hne,ih hn' hm]

theorem card_at (vs : List V) (hn : vs.Nodup) {s : V} (hs : s ∈ vs) (P : V → Prop) :
    card vs (fun x => P x ∧ x = s) = if P s then 1 else 0 := by
  by_cases hp : P s
  · have he := card_congr vs (P := fun x => P x ∧ x = s) (Q := fun x => x = s)
      (fun x => ⟨And.right,fun e => ⟨e.symm ▸ hp,e⟩⟩)
    simp [hp,he,card_singleton vs hn hs]
  · have he := card_empty vs (P := fun x => P x ∧ x = s) (fun x h => hp (h.2 ▸ h.1))
    simp [hp,he]

noncomputable def Score (vs : List V) (D : V → Prop) : Nat :=
  card vs D + card vs (Mark a D)

-- Numerical identities in natural-number additive form (no truncated
-- subtraction). Together with branch exhaustion these prove the two
-- minima in the author's weak-degree>=3 leaf formula.
theorem weak_keep_score (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (huniq : ∀ t, LeafAt a t s → t = l)
    (hremain : HasTwo (Del a l) s) (vs : List V) (hn : vs.Nodup) (hs : s ∈ vs)
    (D : V → Prop) :
    Score (Del a l) vs D + (if Mark a D s then 1 else 0) = Score a vs D := by
  have he := card_congr vs (weak_keep_mark a hg hls huniq hremain D)
  have hsplit := card_split vs (Mark a D) (fun x => x = s)
  rw [card_at vs hn hs] at hsplit
  unfold Score
  rw [he]
  simp only [ne_eq] at *
  omega

theorem weak_omit_score (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (huniq : ∀ t, LeafAt a t s → t = l)
    (hremain : HasTwo (Del a l) s) (vs : List V) (hn : vs.Nodup) (hsm : s ∈ vs)
    {X : V → Prop} (hX : XRes a X) :
    Score (Del a l) vs (OmitSet a s X) + 1 +
      (if Mark a (OldSet a X) s then 1 else 0) +
      card vs (fun w => Mark a (OldSet a X) w ∧ a w s) =
      Score a vs (OldSet a X) := by
  let D := OldSet a X
  have hs : Support a s := ⟨l,hls⟩
  have heO : ∀ x, OmitSet a s X x ↔ D x ∧ x ≠ s := by
    intro x
    by_cases he : x = s
    · subst x
      exact ⟨fun h => False.elim (omit_s a hs hX h),fun h => False.elim (h.2 rfl)⟩
    · simp [omit_other a he,D,he]
  have hO := card_congr vs heO
  have hDsplit := card_split vs D (fun x => x = s)
  rw [card_at vs hn hsm] at hDsplit
  have hDs : D s := Or.inl hs
  simp only [hDs,ite_true] at hDsplit
  have hM := card_congr vs (weak_omit_mark a hg hls huniq hremain hX)
  have hMsplit := card_split vs (Mark a D) (fun x => x = s)
  rw [card_at vs hn hsm] at hMsplit
  have h2 := card_split vs (fun x => Mark a D x ∧ x ≠ s) (fun x => a x s)
  have h3 := card_congr vs (P := fun x => (Mark a D x ∧ x ≠ s) ∧ a x s)
    (Q := fun x => Mark a D x ∧ a x s) (by
      intro x
      constructor
      · exact fun h => ⟨h.1.1,h.2⟩
      · intro h
        have hne : x ≠ s := fun e => hg.2.1 s (e ▸ h.2)
        exact ⟨⟨h.1,hne⟩,h.2⟩)
  have h4 := card_congr vs (P := fun x => (Mark a D x ∧ x ≠ s) ∧ ¬ a x s)
    (Q := fun x => Mark a D x ∧ x ≠ s ∧ ¬ a x s) (fun _ => and_assoc)
  rw [h3,h4] at h2
  unfold Score
  change card vs (OmitSet a s X) + card vs (Mark (Del a l) (OmitSet a s X)) + 1 +
    (if Mark a D s then 1 else 0) + card vs (fun w => Mark a D w ∧ a w s) =
    card vs D + card vs (Mark a D)
  rw [hO,hM]
  simp only [ne_eq] at *
  change card vs D = 1 + card vs (fun x => D x ∧ ¬x = s) at hDsplit
  change card vs (fun x => D x ∧ ¬ x = s) +
    card vs (fun x => Mark a D x ∧ ¬ x = s ∧ ¬ a x s) + 1 +
    (if Mark a D s then 1 else 0) + card vs (fun w => Mark a D w ∧ a w s) =
      card vs D + card vs (Mark a D)
  omega

-- Strong support: there is at least one other old leaf and the support
-- has not itself become a leaf (the exceptional P3 is handled separately).
theorem strong_support_del (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (hother : ∃ t, LeafAt a t s ∧ t ≠ l)
    (hremain : HasTwo (Del a l) s) (x : V) :
    Support (Del a l) x ↔ Support a x := by
  rw [support_del_many a hg hls hremain]
  constructor
  · rintro ⟨t,ht,_⟩
    exact ⟨t,ht⟩
  · rintro ⟨t,ht⟩
    by_cases htl : t = l
    · subst t
      have hxs := leaf_unique a hls ht
      exact hxs.symm ▸ hother
    · exact ⟨t,ht,htl⟩

theorem weak_del_other (hg : Good a) {l s x : V}
    (hls : LeafAt a l s) (hremain : HasTwo (Del a l) s) (hxs : x ≠ s) :
    Weak (Del a l) x ↔ Weak a x := by
  have hh := leafAt_del_many a hg hls hremain
  have he : ∀ t, LeafAt a t x → t ≠ l := by
    intro t ht he
    subst t
    exact hxs (leaf_unique a hls ht)
  constructor
  · rintro ⟨t,ht,hall⟩
    exact ⟨t,((hh t x).mp ht).1,fun k hk => hall k ((hh k x).mpr ⟨hk,he k hk⟩)⟩
  · rintro ⟨t,ht,hall⟩
    exact ⟨t,(hh t x).mpr ⟨ht,he t ht⟩,fun k hk => hall k ((hh k x).mp hk).1⟩

theorem strong_valid (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (hother : ∃ t, LeafAt a t s ∧ t ≠ l)
    (hremain : HasTwo (Del a l) s) (D : V → Prop) :
    Valid (Del a l) (fun x => x ≠ l) D ↔ Valid a (fun _ => True) D := by
  have hL : Leaf a l := ⟨s,hls⟩
  constructor
  · intro h
    refine ⟨fun _ _ => trivial,fun x hs => h.2.1 x ((strong_support_del a hg hls hother hremain x).mpr hs),?_,?_⟩
    · intro x hl hd
      by_cases he : x = l
      · exact h.1 x hd he
      · exact h.2.2.1 x ((leaf_del_many a hg hls hremain x).mpr ⟨hl,he⟩) hd
    · intro x _ hD
      by_cases he : x = l
      · subst x
        exact ⟨s,h.2.1 s ((strong_support_del a hg hls hother hremain s).mpr ⟨l,hls⟩),hls.1⟩
      · obtain ⟨y,hy,hedge⟩ := h.2.2.2 x he hD
        exact ⟨y,hy,hedge.2.2⟩
  · intro h
    refine ⟨?_,fun x hs => h.2.1 x ((strong_support_del a hg hls hother hremain x).mp hs),?_,?_⟩
    · intro x hd he
      exact h.2.2.1 l hL (he ▸ hd)
    · intro x hl hd
      exact h.2.2.1 x ((leaf_del_many a hg hls hremain x).mp hl).1 hd
    · intro x he hd
      obtain ⟨y,hy,hedge⟩ := h.2.2.2 x trivial hd
      exact ⟨y,hy,he,fun ey => h.2.2.1 l hL (ey ▸ hy),hedge⟩

theorem strong_mark_other (hg : Good a) {l s w : V}
    (hls : LeafAt a l s) (hremain : HasTwo (Del a l) s) (hws : w ≠ s)
    (D : V → Prop) :
    Mark (Del a l) D w ↔ Mark a D w := by
  have hw := weak_del_other a hg hls hremain hws
  have hL : Leaf a l := ⟨s,hls⟩
  constructor
  · rintro ⟨hw',hm⟩
    have hw' := hw.mp hw'
    have hwS : Support a w := by
      obtain ⟨t,ht,_⟩ := hw'
      exact ⟨t,ht⟩
    have hwl : w ≠ l := fun e => support_nonleaf a hg hwS (e ▸ hL)
    refine ⟨hw',?_⟩
    intro x he hn
    have hxl : x ≠ l := fun e => hn (e ▸ hL)
    exact hm x ⟨hwl,hxl,he⟩ (fun h => hn ((leaf_del_many a hg hls hremain x).mp h).1)
  · rintro ⟨hw',hm⟩
    refine ⟨hw.mpr hw',?_⟩
    intro x he hn
    exact hm x he.2.2 (fun h => hn ((leaf_del_many a hg hls hremain x).mpr ⟨h,he.2.1⟩))

theorem strong_mark_s (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (hremain : HasTwo (Del a l) s) (D : V → Prop) :
    Mark (Del a l) D s ↔
      (∃ t, LeafAt a t s ∧ t ≠ l ∧
        ∀ k, LeafAt a k s → k ≠ l → k = t) ∧
        (∀ x, a s x → ¬ Leaf a x → D x) := by
  have hh := leafAt_del_many a hg hls hremain
  have hL : Leaf a l := ⟨s,hls⟩
  have hsl : s ≠ l := fun e => hg.2.1 l (e ▸ hls.1)
  constructor
  · rintro ⟨⟨t,ht,hall⟩,hm⟩
    obtain ⟨ht,htl⟩ := (hh t s).mp ht
    refine ⟨⟨t,ht,htl,fun k hk hkl => hall k ((hh k s).mpr ⟨hk,hkl⟩)⟩,?_⟩
    intro x he hn
    exact hm x ⟨hsl,fun e => hn (e ▸ hL),he⟩
      (fun h => hn ((leaf_del_many a hg hls hremain x).mp h).1)
  · rintro ⟨⟨t,ht,htl,hall⟩,hm⟩
    refine ⟨⟨t,(hh t s).mpr ⟨ht,htl⟩,fun k hk =>
      hall k ((hh k s).mp hk).1 ((hh k s).mp hk).2⟩,?_⟩
    intro x he hn
    exact hm x he.2.2 (fun h => hn ((leaf_del_many a hg hls hremain x).mpr ⟨h,he.2.1⟩))

theorem strong_score (hg : Good a) {l s : V}
    (hls : LeafAt a l s) (hother : ∃ t, LeafAt a t s ∧ t ≠ l)
    (hremain : HasTwo (Del a l) s) (vs : List V) (hn : vs.Nodup) (hs : s ∈ vs)
    (D : V → Prop) :
    Score (Del a l) vs D = Score a vs D + (if Mark (Del a l) D s then 1 else 0) := by
  have hnot : ¬ Mark a D s := by
    rintro ⟨⟨t,ht,hu⟩,_⟩
    obtain ⟨k,hk,hkn⟩ := hother
    exact hkn ((hu k hk).trans (hu l hls).symm)
  have he := card_congr vs (P := fun x => Mark (Del a l) D x ∧ x ≠ s)
    (Q := Mark a D) (by
      intro x
      by_cases hxs : x = s
      · subst x
        exact ⟨fun h => False.elim (h.2 rfl),fun h => False.elim (hnot h)⟩
      · exact ⟨fun h => (strong_mark_other a hg hls hremain hxs D).mp h.1,
        fun h => ⟨(strong_mark_other a hg hls hremain hxs D).mpr h,hxs⟩⟩)
  have hsplit := card_split vs (Mark (Del a l) D) (fun x => x = s)
  rw [card_at vs hn hs] at hsplit
  unfold Score
  simp only [ne_eq] at *
  omega

-- Weak support of old degree two.  In addition to its old unique leaf,
-- after deletion it is a leaf at t; this is exactly the degree-two case.
theorem degree_two_leafAt (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hst : LeafAt (Del a l) s t) (x y : V) :
    LeafAt (Del a l) x y ↔ (x = s ∧ y = t) ∨ (LeafAt a x y ∧ x ≠ l) := by
  have hsN := support_nonleaf a hg (s:=s) ⟨l,hls⟩
  have hsl := hst.1.1
  by_cases hxl : x = l
  · subst x
    have hls' : l ≠ s := Ne.symm hsl
    simp [LeafAt,Del,hls']
  by_cases hxs : x = s
  · subst x
    constructor
    · intro h
      exact Or.inl ⟨rfl,leaf_unique (Del a l) hst h⟩
    · rintro (⟨_,h⟩|⟨h,_⟩)
      · exact h.symm ▸ hst
      · exact False.elim (hsN ⟨y,h⟩)
  have he := leaf_del_other a hg.1 hls hxl hxs
  simp only [LeafAt,he]
  exact ⟨fun h => Or.inr ⟨h,hxl⟩,fun h => h.elim (fun h => False.elim (hxs h.1)) And.left⟩

theorem degree_two_leaf (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hst : LeafAt (Del a l) s t) (x : V) :
    Leaf (Del a l) x ↔ x = s ∨ (Leaf a x ∧ x ≠ l) := by
  simp only [Leaf,degree_two_leafAt a hg hls hst]
  constructor
  · rintro ⟨y,h⟩
    rcases h with h | h
    · exact Or.inl h.1
    · exact Or.inr ⟨⟨y,h.1⟩,h.2⟩
  · rintro (h|⟨⟨y,hy⟩,hn⟩)
    · exact ⟨t,Or.inl ⟨h,rfl⟩⟩
    · exact ⟨y,Or.inr ⟨hy,hn⟩⟩

theorem degree_two_support (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hu : ∀ k, LeafAt a k s → k = l)
    (hst : LeafAt (Del a l) s t) (x : V) :
    Support (Del a l) x ↔ x = t ∨ (Support a x ∧ x ≠ s) := by
  simp only [Support,degree_two_leafAt a hg hls hst]
  constructor
  · rintro ⟨y,h⟩
    rcases h with h | h
    · exact Or.inl h.2
    · exact Or.inr ⟨⟨y,h.1⟩,fun e => h.2 (hu y (e ▸ h.1))⟩
  · rintro (h|⟨⟨y,hy⟩,hn⟩)
    · exact ⟨s,Or.inl ⟨rfl,h⟩⟩
    · refine ⟨y,Or.inr ⟨hy,?_⟩⟩
      intro e
      subst y
      exact hn (leaf_unique a hls hy)

theorem degree_two_t_nonleaf (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hu : ∀ k, LeafAt a k s → k = l)
    (hst : LeafAt (Del a l) s t) : ¬ Leaf a t := by
  rintro ⟨w,hw⟩
  have hws := hw.2 s (hg.1 s t hst.1.2.2)
  have htl := hu t (hws ▸ hw)
  exact hst.1.2.1 htl

theorem degree_two_neighbors (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hst : LeafAt (Del a l) s t) (x : V) (he : a s x) :
    x = l ∨ x = t := by
  by_cases hxl : x = l
  · exact Or.inl hxl
  · exact Or.inr (hst.2 x ⟨hst.1.1,hxl,he⟩)

def Erase (D : V → Prop) (s : V) : V → Prop := fun x => D x ∧ x ≠ s
def Insert (D : V → Prop) (s : V) : V → Prop := fun x => D x ∨ x = s

theorem degree_two_valid (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hu : ∀ k, LeafAt a k s → k = l)
    (hst : LeafAt (Del a l) s t) {D : V → Prop}
    (hv : Valid a (fun _ => True) D) (htD : D t) :
    Valid (Del a l) (fun x => x ≠ l) (Erase D s) := by
  have hL : Leaf a l := ⟨s,hls⟩
  have hts : t ≠ s := fun e => hg.2.1 s (e ▸ hst.1.2.2)
  have htE : Erase D s t := ⟨htD,hts⟩
  refine ⟨?_,?_,?_,?_⟩
  · intro x hx he
    exact hv.2.2.1 l hL (he ▸ hx.1)
  · intro x h
    rcases (degree_two_support a hg hls hu hst x).mp h with h | h
    · exact h.symm ▸ htE
    · exact ⟨hv.2.1 x h.1,h.2⟩
  · intro x h hx
    rcases (degree_two_leaf a hg hls hst x).mp h with h | h
    · exact hx.2 h
    · exact hv.2.2.1 x h.1 hx.1
  · intro x hxl hx
    by_cases hxs : x = s
    · subst x
      exact ⟨t,htE,hst.1⟩
    · have hnotD : ¬ D x := fun hd => hx ⟨hd,hxs⟩
      obtain ⟨y,hy,hedge⟩ := hv.2.2.2 x trivial hnotD
      have hys : y ≠ s := by
        intro he
        subst y
        rcases degree_two_neighbors a hg hls hst x (hg.1 x s hedge) with h | h
        · exact hxl h
        · exact hnotD (h.symm ▸ htD)
      exact ⟨y,⟨hy,hys⟩,hxl,fun e => hv.2.2.1 l hL (e ▸ hy),hedge⟩

theorem degree_two_inverse (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hu : ∀ k, LeafAt a k s → k = l)
    (hst : LeafAt (Del a l) s t) {E : V → Prop}
    (hv : Valid (Del a l) (fun x => x ≠ l) E) :
    Valid a (fun _ => True) (Insert E s) ∧ Insert E s t ∧
      (∀ x, E x ↔ Erase (Insert E s) s x) := by
  have hsS : Support a s := ⟨l,hls⟩
  have hsN := support_nonleaf a hg hsS
  have hsE : ¬ E s := hv.2.2.1 s ⟨t,hst⟩
  have htE : E t := hv.2.1 t ⟨s,hst⟩
  refine ⟨⟨fun _ _ => trivial,?_,?_,?_⟩,Or.inl htE,?_⟩
  · intro x hx
    by_cases hxs : x = s
    · exact Or.inr hxs
    · exact Or.inl (hv.2.1 x ((degree_two_support a hg hls hu hst x).mpr (Or.inr ⟨hx,hxs⟩)))
  · intro x hx hD
    rcases hD with he | he
    · by_cases hxl : x = l
      · exact hv.1 x he hxl
      · exact hv.2.2.1 x ((degree_two_leaf a hg hls hst x).mpr (Or.inr ⟨hx,hxl⟩)) he
    · exact hsN (he ▸ hx)
  · intro x _ hx
    by_cases hxl : x = l
    · subst x
      exact ⟨s,Or.inr rfl,hls.1⟩
    · obtain ⟨y,hy,he⟩ := hv.2.2.2 x hxl (fun h => hx (Or.inl h))
      exact ⟨y,Or.inl hy,he.2.2⟩
  · intro x
    constructor
    · intro hx
      exact ⟨Or.inl hx,fun e => hsE (e ▸ hx)⟩
    · rintro ⟨hx,hxs⟩
      exact hx.elim id (fun e => False.elim (hxs e))

theorem degree_two_weak_other (hg : Good a) {l s t w : V}
    (hls : LeafAt a l s) (hst : LeafAt (Del a l) s t)
    (hws : w ≠ s) (hwt : w ≠ t) :
    Weak (Del a l) w ↔ Weak a w := by
  have he : ∀ x, LeafAt (Del a l) x w ↔ LeafAt a x w := by
    intro x
    rw [degree_two_leafAt a hg hls hst]
    constructor
    · rintro (h|h)
      · exact False.elim (hwt h.2)
      · exact h.1
    · intro h
      refine Or.inr ⟨h,?_⟩
      intro hx
      subst x
      exact hws (leaf_unique a hls h)
  simp only [Weak,he]

theorem degree_two_mark_other (hg : Good a) {l s t w : V}
    (hls : LeafAt a l s) (hst : LeafAt (Del a l) s t)
    (hws : w ≠ s) (hwt : w ≠ t) (D : V → Prop) :
    Mark (Del a l) (Erase D s) w ↔ Mark a D w := by
  have hW := degree_two_weak_other a hg hls hst hws hwt
  have hL : Leaf a l := ⟨s,hls⟩
  have hw_nos : w ≠ l → ¬ a w s := by
    intro hwl h
    rcases degree_two_neighbors a hg hls hst w (hg.1 w s h) with h | h
    · exact hwl h
    · exact hwt h
  constructor
  · rintro ⟨hw,hm⟩
    have hw' := hW.mp hw
    have hwS : Support a w := by
      obtain ⟨k,hk,_⟩ := hw'
      exact ⟨k,hk⟩
    have hwl : w ≠ l := fun e => support_nonleaf a hg hwS (e ▸ hL)
    refine ⟨hw',?_⟩
    intro x he hn
    have hxl : x ≠ l := fun e => hn (e ▸ hL)
    have hxs : x ≠ s := fun e => hw_nos hwl (e ▸ he)
    exact (hm x ⟨hwl,hxl,he⟩
      (fun h => ((degree_two_leaf a hg hls hst x).mp h).elim hxs (fun h => hn h.1))).1
  · rintro ⟨hw,hm⟩
    refine ⟨hW.mpr hw,?_⟩
    intro x he hn
    have hxs : x ≠ s := fun e => hn ((degree_two_leaf a hg hls hst x).mpr (Or.inl e))
    exact ⟨hm x he.2.2 (fun h => hn ((degree_two_leaf a hg hls hst x).mpr (Or.inr ⟨h,he.2.1⟩))),hxs⟩

theorem degree_two_not_weak_s (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hu : ∀ k, LeafAt a k s → k = l)
    (hst : LeafAt (Del a l) s t) : ¬ Weak (Del a l) s := by
  rintro ⟨k,hk,_⟩
  have he := (degree_two_support a hg hls hu hst s).mp ⟨k,hk⟩
  rcases he with he | he
  · exact hg.2.1 s (he.symm ▸ hst.1.2.2)
  · exact he.2 rfl

theorem degree_two_weak_t (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hst : LeafAt (Del a l) s t) :
    Weak (Del a l) t ↔ ¬ Support a t := by
  have hts : t ≠ s := fun e => hg.2.1 s (e ▸ hst.1.2.2)
  have he := degree_two_leafAt a hg hls hst
  constructor
  · rintro ⟨k,hk,hu⟩ ⟨x,hx⟩
    have hxl : x ≠ l := by
      intro e
      subst x
      exact hts (leaf_unique a hls hx)
    have hxs : x ≠ s := fun e => support_nonleaf a hg (s:=s) ⟨l,hls⟩ ⟨t,e ▸ hx⟩
    exact hxs ((hu x ((he x t).mpr (Or.inr ⟨hx,hxl⟩))).trans (hu s hst).symm)
  · intro hn
    refine ⟨s,hst,?_⟩
    intro x hx
    rcases (he x t).mp hx with h|h
    · exact h.1
    · exact False.elim (hn ⟨x,h.1⟩)

theorem degree_two_mark_s (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hu : ∀ k, LeafAt a k s → k = l)
    (hst : LeafAt (Del a l) s t) {D : V → Prop} (ht : D t) :
    Mark a D s := by
  refine ⟨⟨l,hls,hu⟩,?_⟩
  intro x he hn
  rcases degree_two_neighbors a hg hls hst x he with h|h
  · exact False.elim (hn (h.symm ▸ (show Leaf a l from ⟨s,hls⟩)))
  · exact h.symm ▸ ht

theorem degree_two_mark_t (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hst : LeafAt (Del a l) s t)
    {D : V → Prop} (hsD : D s) :
    Mark (Del a l) (Erase D s) t ↔
      ¬ Support a t ∧ (∀ x, a t x → ¬ Leaf a x → D x) := by
  rw [Mark,degree_two_weak_t a hg hls hst]
  have hts : t ≠ s := fun e => hg.2.1 s (e ▸ hst.1.2.2)
  have htl : t ≠ l := hst.1.2.1
  have hL : Leaf a l := ⟨s,hls⟩
  constructor
  · rintro ⟨hnt,hm⟩
    refine ⟨hnt,?_⟩
    intro x he hn
    by_cases hxs : x = s
    · exact hxs.symm ▸ hsD
    · have hxl : x ≠ l := fun e => hn (e ▸ hL)
      have hdnl : ¬ Leaf (Del a l) x := fun h =>
        ((degree_two_leaf a hg hls hst x).mp h).elim hxs (fun h => hn h.1)
      exact (hm x ⟨htl,hxl,he⟩ hdnl).1
  · rintro ⟨hnt,hm⟩
    refine ⟨hnt,?_⟩
    intro x he hn
    have hxs : x ≠ s := fun e => hn ((degree_two_leaf a hg hls hst x).mpr (Or.inl e))
    have hnl : ¬ Leaf a x := fun h => hn ((degree_two_leaf a hg hls hst x).mpr (Or.inr ⟨h,he.2.1⟩))
    exact ⟨hm x he.2.2 hnl,hxs⟩

theorem degree_two_score (hg : Good a) {l s t : V}
    (hls : LeafAt a l s) (hu : ∀ k, LeafAt a k s → k = l)
    (hst : LeafAt (Del a l) s t) (vs : List V) (hn : vs.Nodup)
    (hsm : s ∈ vs) (htm : t ∈ vs) {D : V → Prop}
    (hsD : D s) (htD : D t) :
    Score (Del a l) vs (Erase D s) + 2 + (if Mark a D t then 1 else 0) =
      Score a vs D + (if Mark (Del a l) (Erase D s) t then 1 else 0) := by
  let M := Mark a D
  let M' := Mark (Del a l) (Erase D s)
  have hts : t ≠ s := fun e => hg.2.1 s (e ▸ hst.1.2.2)
  have hsM : M s := degree_two_mark_s a hg hls hu hst htD
  have hsM' : ¬ M' s := fun h => degree_two_not_weak_s a hg hls hu hst h.1
  have hD := card_split vs D (fun x => x = s)
  rw [card_at vs hn hsm D] at hD
  simp only [hsD,ite_true] at hD
  have hM := card_split vs M (fun x => x = s)
  rw [card_at vs hn hsm M] at hM
  simp only [hsM,ite_true] at hM
  have hM' := card_split vs M' (fun x => x = s)
  rw [card_at vs hn hsm M'] at hM'
  simp only [hsM',ite_false,Nat.zero_add] at hM'
  have h2 := card_split vs (fun x => M x ∧ x ≠ s) (fun x => x = t)
  rw [card_at vs hn htm] at h2
  try simp only [hts,and_true] at h2
  have h2' := card_split vs (fun x => M' x ∧ x ≠ s) (fun x => x = t)
  rw [card_at vs hn htm] at h2'
  try simp only [hts,and_true] at h2'
  have hrest := card_congr vs (P := fun x => (M x ∧ x ≠ s) ∧ x ≠ t)
    (Q := fun x => (M' x ∧ x ≠ s) ∧ x ≠ t) (by
      intro x
      constructor
      · intro h
        exact ⟨⟨(degree_two_mark_other a hg hls hst h.1.2 h.2 D).mpr h.1.1,h.1.2⟩,h.2⟩
      · intro h
        exact ⟨⟨(degree_two_mark_other a hg hls hst h.1.2 h.2 D).mp h.1.1,h.1.2⟩,h.2⟩)
  unfold Score Erase
  change card vs (fun x => D x ∧ x ≠ s) + card vs M' + 2 + (if M t then 1 else 0) =
    card vs D + card vs M + (if M' t then 1 else 0)
  simp only [ne_eq] at *
  have hts' : ¬ t = s := hts
  simp [hts'] at h2 h2'
  omega

#print axioms weak_keep_valid
#print axioms weak_omit_valid
#print axioms weak_branch_exhaustive
#print axioms weak_keep_score
#print axioms weak_omit_score
#print axioms strong_valid
#print axioms strong_score
#print axioms strong_mark_s
#print axioms degree_two_valid
#print axioms degree_two_inverse
#print axioms degree_two_score
#print axioms degree_two_mark_t

-- The residual hypergraph conditions in the manuscript: only vertices
-- without a support neighbor impose a closed-neighborhood hitting test.
def T_hyper (X : V → Prop) : Prop :=
  XRes a X ∧ ∀ x, Residual a x → (∀ s, Support a s → ¬ a x s) →
    X x ∨ ∃ y, X y ∧ a x y

theorem transversal_equiv (X : V → Prop) : T a X ↔ T_hyper a X := by
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro x hR hN
    by_cases hx : X x
    · exact Or.inl hx
    · obtain ⟨y,hy,he⟩ := h.2 x hR hx
      rcases hy with hs | hX
      · exact False.elim (hN y hs he)
      · exact Or.inr ⟨y,hX,he⟩
  · intro h
    refine ⟨h.1,?_⟩
    intro x hR hx
    by_cases hS : ∃ y, Support a y ∧ a x y
    · obtain ⟨y,hy,he⟩ := hS
      exact ⟨y,Or.inl hy,he⟩
    · rcases h.2 x hR (fun s hs he => hS ⟨s,hs,he⟩) with hX|⟨y,hy,he⟩
      · exact False.elim (hx hX)
      · exact ⟨y,Or.inr hy,he⟩

-- Omit branch: residual coverage using S\\{s} and the new requirement
-- that s itself be dominated; T0 implies the old T.
def T0_hyper (s : V) (X : V → Prop) : Prop :=
  T_hyper a X ∧
  (∀ x, Residual a x → (∀ w, Support a w → w ≠ s → ¬ a x w) →
    X x ∨ ∃ y, X y ∧ a x y) ∧
  ∃ y, OmitSet a s X y ∧ a s y

theorem transversal_omit_equiv (s : V) (X : V → Prop) :
    T0 a s X ↔ T0_hyper a s X := by
  constructor
  · rintro ⟨hX,hcov,hs⟩
    have hT : T a X := by
      refine ⟨hX,?_⟩
      intro x hx hn
      obtain ⟨y,hy,he⟩ := hcov x hx hn
      exact ⟨y,hy.elim (fun h => Or.inl h.1) Or.inr,he⟩
    refine ⟨(transversal_equiv a X).mp hT,?_,hs⟩
    intro x hx hn
    by_cases h : X x
    · exact Or.inl h
    · obtain ⟨y,hy,he⟩ := hcov x hx h
      rcases hy with hy|hy
      · exact False.elim (hn y hy.1 hy.2 he)
      · exact Or.inr ⟨y,hy,he⟩
  · rintro ⟨hT,hcov,hs⟩
    refine ⟨hT.1,?_,hs⟩
    intro x hx hn
    by_cases he : ∃ y, Support a y ∧ y ≠ s ∧ a x y
    · obtain ⟨y,hy,hn',he⟩ := he
      exact ⟨y,Or.inl ⟨hy,hn'⟩,he⟩
    · rcases hcov x hx (fun w hw hn' h => he ⟨w,hw,hn',h⟩) with hX|⟨y,hy,hedge⟩
      · exact False.elim (hn hX)
      · exact ⟨y,Or.inr hy,hedge⟩

def ResidualMark (X : V → Prop) (s : V) : Prop :=
  Weak a s ∧ ∀ x, Residual a x → a s x → X x

theorem mark_residual_equiv {X : V → Prop} (hX : XRes a X) (s : V) :
    Mark a (OldSet a X) s ↔ ResidualMark a X s := by
  constructor
  · rintro ⟨hw,hm⟩
    refine ⟨hw,?_⟩
    intro x hR he
    rcases hm x he hR.1 with hS|h
    · exact False.elim (hR.2 hS)
    · exact h
  · rintro ⟨hw,hm⟩
    refine ⟨hw,?_⟩
    intro x he hn
    by_cases hS : Support a x
    · exact Or.inl hS
    · exact Or.inr (hm x ⟨hn,hS⟩ he)

theorem card_union (vs : List V) (P Q : V → Prop) (h : ∀ x, P x → ¬ Q x) :
    card vs (fun x => P x ∨ Q x) = card vs P + card vs Q := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih =>
    rw [card_cons,card_cons,card_cons,ih]
    by_cases hp : P x
    · simp [hp,h x hp]; omega
    · by_cases hq : Q x <;> simp [hp,hq] <;> omega

theorem original_score (vs : List V) {X : V → Prop} (hX : XRes a X) :
    Score a vs (OldSet a X) = card vs (Support a) + card vs X +
      card vs (ResidualMark a X) := by
  unfold Score OldSet
  rw [card_union vs (Support a) X (fun x hS hx => (hX x hx).2 hS)]
  have he := card_congr vs (mark_residual_equiv a hX)
  change card vs (Support a) + card vs X + card vs (Mark a (OldSet a X)) = _
  rw [he]

theorem old_valid_exhaustive {D : V → Prop} (hv : Valid a (fun _ => True) D) :
    ∃ X, T a X ∧ ∀ x, D x ↔ OldSet a X x := by
  let X : V → Prop := fun x => D x ∧ Residual a x
  have he : ∀ x, D x ↔ OldSet a X x := by
    intro x
    constructor
    · intro hd
      by_cases hS : Support a x
      · exact Or.inl hS
      · exact Or.inr ⟨hd,fun h => hv.2.2.1 x h hd,hS⟩
    · exact fun h => h.elim (hv.2.1 x) And.left
  refine ⟨X,⟨fun _ h => h.2,?_⟩,he⟩
  intro x hx hX
  obtain ⟨y,hy,hedge⟩ := hv.2.2.2 x trivial (fun h => hX ⟨h,hx⟩)
  exact ⟨y,(he y).mp hy,hedge⟩

-- Induced deletion graph, with actual vertex type {x // x≠l}.
def SubAdj (l : V) : {x : V // x ≠ l} → {x : V // x ≠ l} → Prop :=
  fun x y => a x.val y.val

theorem sub_leafAt (l : V) (x y : {x : V // x ≠ l}) :
    LeafAt (SubAdj a l) x y ↔ LeafAt (Del a l) x.val y.val := by
  constructor
  · rintro ⟨he,hu⟩
    refine ⟨⟨x.property,y.property,he⟩,?_⟩
    intro z hz
    exact congrArg Subtype.val (hu ⟨z,hz.2.1⟩ hz.2.2)
  · rintro ⟨he,hu⟩
    refine ⟨he.2.2,?_⟩
    intro z hz
    exact Subtype.ext (hu z.val ⟨x.property,z.property,hz⟩)

theorem sub_leaf (l : V) (x : {x : V // x ≠ l}) :
    Leaf (SubAdj a l) x ↔ Leaf (Del a l) x.val := by
  constructor
  · rintro ⟨y,hy⟩
    exact ⟨y.val,(sub_leafAt a l x y).mp hy⟩
  · rintro ⟨y,hy⟩
    exact ⟨⟨y,hy.1.2.1⟩,(sub_leafAt a l x ⟨y,hy.1.2.1⟩).mpr hy⟩

theorem sub_support (l : V) (x : {x : V // x ≠ l}) :
    Support (SubAdj a l) x ↔ Support (Del a l) x.val := by
  constructor
  · rintro ⟨y,hy⟩
    exact ⟨y.val,(sub_leafAt a l y x).mp hy⟩
  · rintro ⟨y,hy⟩
    exact ⟨⟨y,hy.1.1⟩,(sub_leafAt a l ⟨y,hy.1.1⟩ x).mpr hy⟩

theorem sub_weak (l : V) (x : {x : V // x ≠ l}) :
    Weak (SubAdj a l) x ↔ Weak (Del a l) x.val := by
  constructor
  · rintro ⟨y,hy,hu⟩
    refine ⟨y.val,(sub_leafAt a l y x).mp hy,?_⟩
    intro z hz
    exact congrArg Subtype.val (hu ⟨z,hz.1.1⟩ ((sub_leafAt a l ⟨z,hz.1.1⟩ x).mpr hz))
  · rintro ⟨y,hy,hu⟩
    refine ⟨⟨y,hy.1.1⟩,(sub_leafAt a l ⟨y,hy.1.1⟩ x).mpr hy,?_⟩
    intro z hz
    exact Subtype.ext (hu z.val ((sub_leafAt a l z x).mp hz))

theorem sub_mark (l : V) (D : V → Prop) (x : {x : V // x ≠ l}) :
    Mark (SubAdj a l) (fun y => D y.val) x ↔ Mark (Del a l) D x.val := by
  constructor
  · rintro ⟨hw,hm⟩
    refine ⟨(sub_weak a l x).mp hw,?_⟩
    intro y he hn
    exact hm ⟨y,he.2.1⟩ he.2.2 (fun h => hn ((sub_leaf a l ⟨y,he.2.1⟩).mp h))
  · rintro ⟨hw,hm⟩
    refine ⟨(sub_weak a l x).mpr hw,?_⟩
    intro y he hn
    exact hm y.val ⟨x.property,y.property,he⟩ (fun h => hn ((sub_leaf a l y).mpr h))

theorem sub_valid (l : V) (D : V → Prop) :
    Valid (Del a l) (fun x => x ≠ l) D ↔
      ¬ D l ∧ Valid (SubAdj a l) (fun _ => True) (fun x => D x.val) := by
  constructor
  · intro hv
    refine ⟨fun h => hv.1 l h rfl,fun _ _ => trivial,?_,?_,?_⟩
    · intro x hs
      exact hv.2.1 x.val ((sub_support a l x).mp hs)
    · intro x hl
      exact hv.2.2.1 x.val ((sub_leaf a l x).mp hl)
    · intro x _ hx
      obtain ⟨y,hy,he⟩ := hv.2.2.2 x.val x.property hx
      exact ⟨⟨y,he.2.1⟩,hy,he.2.2⟩
  · rintro ⟨hD,hv⟩
    refine ⟨fun x hx he => hD (he ▸ hx),?_,?_,?_⟩
    · intro x hs
      obtain ⟨y,hy⟩ := hs
      exact hv.2.1 ⟨x,hy.1.2.1⟩ ((sub_support a l ⟨x,hy.1.2.1⟩).mpr ⟨y,hy⟩)
    · intro x hl
      obtain ⟨y,hy⟩ := hl
      exact hv.2.2.1 ⟨x,hy.1.1⟩ ((sub_leaf a l ⟨x,hy.1.1⟩).mpr ⟨y,hy⟩)
    · intro x hx hn
      obtain ⟨y,hy,he⟩ := hv.2.2.2 ⟨x,hx⟩ trivial hn
      exact ⟨y.val,hy,hx,y.property,he⟩

noncomputable def subVerts (vs : List V) (l : V) : List {x : V // x ≠ l} :=
  vs.filterMap (fun x => if h : x ≠ l then some ⟨x,h⟩ else none)

theorem sub_card (vs : List V) (l : V) (D : V → Prop) (hD : ¬ D l) :
    card (subVerts vs l) (fun x => D x.val) = card vs D := by
  induction vs with
  | nil => simp [subVerts,card]
  | cons x xs ih =>
    rw [card_cons]
    by_cases he : x = l
    · subst x
      simp [subVerts,hD] at ih ⊢
      exact ih
    · have hcons : subVerts (x::xs) l = ⟨x,he⟩ :: subVerts xs l := by
        simp [subVerts,he]
      rw [hcons,card_cons,ih]

theorem sub_score (vs : List V) (l : V) (D : V → Prop) (hD : ¬ D l) :
    Score (SubAdj a l) (subVerts vs l) (fun x => D x.val) =
      Score (Del a l) vs D := by
  have hm : ¬ Mark (Del a l) D l := by
    rintro ⟨⟨x,hx,_⟩,_⟩
    exact hx.1.2.1 rfl
  unfold Score
  rw [sub_card vs l D hD]
  have he := card_congr (subVerts vs l) (sub_mark a l D)
  rw [he,sub_card vs l (Mark (Del a l) D) hm]

#print axioms transversal_equiv
#print axioms transversal_omit_equiv
#print axioms original_score
#print axioms old_valid_exhaustive
#print axioms sub_valid
#print axioms sub_score

end CertifiedLeaf29
