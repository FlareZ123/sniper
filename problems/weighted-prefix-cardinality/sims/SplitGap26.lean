import Std

namespace SplitGap26

def PF {A : Type} (V : List A → Prop) : Prop :=
  ∀ x y, V x → V y → x <+: y → x=y

def clean {A : Type} (V : List A → Prop) (q : List A) : Prop :=
  ∀ v, V v → ¬ v <+: q

def valid {A : Type} (V : List A → Prop) (p : List (List A)) : Prop :=
  ∀ v ∈ p, V v

theorem prefix_partition_exists {A : Type} (V : List A → Prop)
    (hne : ∀ v, V v → v≠[]) (w : List A) :
    ∃ p q, valid V p ∧ clean V q ∧ w=p.flatten++q := by
  classical
  suffices h : ∀ n : Nat, ∀ w : List A, w.length ≤ n →
      ∃ p q, valid V p ∧ clean V q ∧ w=p.flatten++q by
    exact h w.length w (Nat.le_refl _)
  intro n
  induction n with
  | zero =>
    intro w hw
    have he : w=[] := List.length_eq_zero_iff.mp (by omega)
    subst w
    refine ⟨[],[],by simp [valid],?_,rfl⟩
    intro v hv hp
    have hlen := hp.length_le
    simp at hlen
    exact hne v hv hlen
  | succ n ih =>
    intro w hw
    by_cases h : ∃ v, V v ∧ v <+: w
    · obtain ⟨v,hv,rest,he⟩ := h
      have hl : 0 < v.length := by
        exact Nat.pos_of_ne_zero (fun hn => hne v hv (List.length_eq_zero_iff.mp hn))
      have hr : rest.length ≤ n := by
        rw [←he,List.length_append] at hw
        omega
      obtain ⟨p,q,hp,hq,hrest⟩ := ih rest hr
      refine ⟨v::p,q,?_,hq,?_⟩
      · intro t ht
        rcases List.mem_cons.mp ht with h|h
        · exact h ▸ hv
        · exact hp t h
      · simp [←he,hrest,List.flatten_cons,List.append_assoc]
    · refine ⟨[],w,by simp [valid],?_,by simp⟩
      intro v hv hp; exact h ⟨v,hv,hp⟩

theorem prefix_partition_unique {A : Type} (V : List A → Prop) (hV : PF V)
    (p p' : List (List A)) (q q' : List A)
    (hp : valid V p) (hp' : valid V p') (hq : clean V q) (hq' : clean V q')
    (he : p.flatten++q=p'.flatten++q') : p=p' ∧ q=q' := by
  induction p generalizing p' with
  | nil =>
    cases p' with
    | nil => exact ⟨rfl,by simpa using he⟩
    | cons t ts =>
      have h : t <+: q := ⟨ts.flatten++q',by simpa [List.flatten_cons,List.append_assoc] using he.symm⟩
      exact False.elim (hq t (hp' t (by simp)) h)
  | cons s ss ih =>
    cases p' with
    | nil =>
      have h : s <+: q' := ⟨ss.flatten++q,by simpa [List.flatten_cons,List.append_assoc] using he⟩
      exact False.elim (hq' s (hp s (by simp)) h)
    | cons t ts =>
      have hleft : s <+: s++(ss.flatten++q) := ⟨_,rfl⟩
      have hright : t <+: s++(ss.flatten++q) :=
        ⟨ts.flatten++q',by simpa [List.flatten_cons,List.append_assoc] using he.symm⟩
      have hst : s=t := by
        rcases List.prefix_or_prefix_of_prefix hleft hright with h|h
        · exact hV s t (hp s (by simp)) (hp' t (by simp)) h
        · exact (hV t s (hp' t (by simp)) (hp s (by simp)) h).symm
      subst t
      have hrest := List.append_cancel_left (by simpa [List.flatten_cons,List.append_assoc] using he : s++(ss.flatten++q)=s++(ts.flatten++q'))
      obtain ⟨hss,hqq⟩ := ih ts (fun v hv => hp v (by simp [hv])) (fun v hv => hp' v (by simp [hv])) hrest
      exact ⟨by rw [hss],hqq⟩

abbrev W (A T : Type) := List (Sum A T)
abbrev Block (A T : Type) := List A × W A T × List A

def singles {A T : Type} (w : List A) : List (W A T) := w.map (fun x => [Sum.inl x])
def nonfree {A T : Type} (w : W A T) : Prop := ∀ a : A, w≠[Sum.inl a]
def factors {A T : Type} (b : Block A T) : List (W A T) := singles b.1 ++ [b.2.1] ++ singles b.2.2
def flattenBlocks {A T : Type} (bs : List (Block A T)) : List (W A T) := (bs.map factors).flatten

theorem singles_append {A T : Type} (x y : List A) : singles (T:=T) (x++y)=singles x++singles y := by simp [singles]

theorem leading_free_unique {A T : Type} (x y : List A) (p q : List (W A T))
    (hp : p=[] ∨ ∃ w V, p=w::V ∧ nonfree w)
    (hq : q=[] ∨ ∃ w V, q=w::V ∧ nonfree w)
    (he : singles x++p=singles y++q) : x=y ∧ p=q := by
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => exact ⟨rfl,by simpa [singles] using he⟩
    | cons b y =>
      rcases hp with h|⟨w,V,h,hn⟩
      · simp [singles,h] at he
      · have hh := List.cons.inj (by simpa [singles,h] using he : w::V = [Sum.inl b] :: (singles y++q))
        exact False.elim (hn b hh.1)
  | cons a x ih =>
    cases y with
    | nil =>
      rcases hq with h|⟨w,V,h,hn⟩
      · simp [singles,h] at he
      · have hh := List.cons.inj (by simpa [singles,h] using he : [Sum.inl a]::(singles x++p)=w::V)
        exact False.elim (hn a hh.1.symm)
    | cons b y =>
      have hh := List.cons.inj (by simpa [singles] using he : [Sum.inl a]::(singles x++p)=[Sum.inl b]::(singles y++q))
      have hab : a=b := by simpa using hh.1
      obtain ⟨hxy,hpq⟩ := ih y hh.2
      exact ⟨by rw [hab,hxy],hpq⟩

def validBlocks {A T : Type} (P Q : List A → Prop) (bs : List (Block A T)) : Prop :=
  ∀ b ∈ bs, P b.1 ∧ nonfree b.2.1 ∧ Q b.2.2

theorem flatten_cons {A T : Type} (b : Block A T) (bs : List (Block A T)) :
    flattenBlocks (b::bs) = singles b.1 ++ (b.2.1 :: (singles b.2.2 ++ flattenBlocks bs)) := by
  simp [flattenBlocks,factors,List.flatten_cons,List.append_assoc]

theorem split_regroup_injective {A T : Type} (P Q : List A → Prop)
    (split : ∀ r l r' l', Q r → P l → Q r' → P l' → r++l=r'++l' → r=r' ∧ l=l')
    (p q : List (Block A T)) (r r' : List A)
    (hp : validBlocks P Q p) (hq : validBlocks P Q q) (hr : Q r) (hr' : Q r')
    (he : singles r++flattenBlocks p=singles r'++flattenBlocks q) : r=r' ∧ p=q := by
  induction p generalizing q r r' with
  | nil =>
    cases q with
    | nil =>
      have h : singles (T:=T) r = singles r' := by simpa [flattenBlocks] using he
      exact ⟨(leading_free_unique r r' [] [] (Or.inl rfl) (Or.inl rfl) (by simpa using h)).1,rfl⟩
    | cons b bs =>
      have h := hq b (by simp)
      rw [flatten_cons,←List.append_assoc,←singles_append] at he
      have h' : singles r++[] = singles (r'++b.1)++(b.2.1::(singles b.2.2++flattenBlocks bs)) := by
        simpa [flattenBlocks] using he
      have hh := (leading_free_unique r (r'++b.1) [] _ (Or.inl rfl) (Or.inr ⟨_,_,rfl,h.2.1⟩) h').2
      simp at hh
  | cons a as ih =>
    cases q with
    | nil =>
      have h := hp a (by simp)
      rw [flatten_cons,←List.append_assoc,←singles_append] at he
      have h' : singles r'++[] = singles (r++a.1)++(a.2.1::(singles a.2.2++flattenBlocks as)) := by
        simpa [flattenBlocks] using he.symm
      have hh := (leading_free_unique r' (r++a.1) [] _ (Or.inl rfl) (Or.inr ⟨_,_,rfl,h.2.1⟩) h').2
      simp at hh
    | cons b bs =>
      have ha := hp a (by simp)
      have hb := hq b (by simp)
      rw [flatten_cons,flatten_cons,←List.append_assoc,←List.append_assoc,←singles_append,←singles_append] at he
      obtain ⟨hfront,hrest⟩ := leading_free_unique (r++a.1) (r'++b.1) _ _
        (Or.inr ⟨_,_,rfl,ha.2.1⟩) (Or.inr ⟨_,_,rfl,hb.2.1⟩) he
      obtain ⟨hrr,hlab⟩ := split r a.1 r' b.1 hr ha.1 hr' hb.1 hfront
      have hcores := List.cons.inj hrest
      obtain ⟨hrab,habs⟩ := ih bs a.2.2 b.2.2
        (fun v hv => hp v (by simp [hv])) (fun v hv => hq v (by simp [hv])) ha.2.2 hb.2.2 hcores.2
      have hab : a=b := Prod.ext hlab (Prod.ext hcores.1 hrab)
      exact ⟨hrr,by rw [hab,habs]⟩

abbrev Macro (A T : Type) := List A × T × List A

def macroBlock {A T : Type} (g : Macro A T) : Block A T :=
  (g.1,[Sum.inr g.2.1],g.2.2)

def validMacro {A T : Type} (P Q : List A → Prop) (gs : List (Macro A T)) : Prop :=
  ∀ g ∈ gs, P g.1 ∧ Q g.2.2

def macroExpand {A T : Type} (gs : List (Macro A T)) : W A T :=
  (flattenBlocks (gs.map macroBlock)).flatten

theorem flattenBlocks_append {A T : Type} (p q : List (Block A T)) :
    flattenBlocks (p++q)=flattenBlocks p++flattenBlocks q := by
  simp [flattenBlocks,List.flatten_append]

theorem macro_expand_append {A T : Type} (p q : List (Macro A T)) :
    macroExpand (p++q)=macroExpand p++macroExpand q := by
  simp [macroExpand,flattenBlocks_append,List.flatten_append]

theorem macro_single_factors {A T : Type} (gs : List (Macro A T)) :
    ∀ w ∈ flattenBlocks (gs.map macroBlock), ∃ x : Sum A T, w=[x] := by
  induction gs with
  | nil => simp [flattenBlocks]
  | cons g gs ih =>
    intro w hw
    simp only [List.map_cons,flatten_cons,macroBlock,List.mem_append,List.mem_cons] at hw
    rcases hw with h|(h|h|h)
    · simp [singles] at h
      obtain ⟨a,_,he⟩ := h
      exact ⟨Sum.inl a,he.symm⟩
    · exact ⟨Sum.inr g.2.1,h⟩
    · simp [singles] at h
      obtain ⟨a,_,he⟩ := h
      exact ⟨Sum.inl a,he.symm⟩
    · exact ih w h

theorem singleton_flatten_injective {A : Type} (p q : List (List A))
    (hp : ∀ w ∈ p, ∃ a : A, w=[a]) (hq : ∀ w ∈ q, ∃ a : A, w=[a])
    (he : p.flatten=q.flatten) : p=q := by
  induction p generalizing q with
  | nil =>
    cases q with
    | nil => rfl
    | cons b q =>
      obtain ⟨x,hx⟩ := hq b (by simp)
      simp [hx,List.flatten_cons] at he
  | cons a p ih =>
    obtain ⟨x,hx⟩ := hp a (by simp)
    cases q with
    | nil => simp [hx,List.flatten_cons] at he
    | cons b q =>
      obtain ⟨y,hy⟩ := hq b (by simp)
      have h := List.cons.inj (by simpa [hx,hy,List.flatten_cons] using he : x::p.flatten=y::q.flatten)
      rw [hx,hy,h.1,ih q (fun v hv => hp v (by simp [hv])) (fun v hv => hq v (by simp [hv])) h.2]

theorem macroBlock_injective {A T : Type} (p q : Macro A T) (he : macroBlock p=macroBlock q) : p=q := by
  have h := Prod.mk.inj he
  have hh := Prod.mk.inj h.2
  have ht := Sum.inr.inj (List.cons.inj hh.1).1
  exact Prod.ext h.1 (Prod.ext ht hh.2)

theorem macro_map_injective {A T : Type} (p q : List (Macro A T))
    (he : p.map macroBlock=q.map macroBlock) : p=q := by
  induction p generalizing q with
  | nil => cases q <;> simp at he ⊢
  | cons a p ih =>
    cases q with
    | nil => simp at he
    | cons b q =>
      have h := List.cons.inj he
      rw [macroBlock_injective _ _ h.1,ih q h.2]

theorem macro_expand_injective {A T : Type} (P Q : List A → Prop)
    (split : ∀ r l r' l', Q r → P l → Q r' → P l' → r++l=r'++l' → r=r' ∧ l=l')
    (hQ0 : Q []) (p q : List (Macro A T)) (hp : validMacro P Q p) (hq : validMacro P Q q)
    (he : macroExpand p=macroExpand q) : p=q := by
  have hflat := singleton_flatten_injective _ _ (macro_single_factors p) (macro_single_factors q) he
  have hb : ∀ p : List (Macro A T), validMacro P Q p → validBlocks P Q (p.map macroBlock) := by
    intro p hp b hb
    obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hb
    have h := hp g hg
    exact ⟨h.1,by intro a; simp [macroBlock],h.2⟩
  have hm := split_regroup_injective P Q split (p.map macroBlock) (q.map macroBlock) [] []
      (hb p hp) (hb q hq) hQ0 hQ0 (by simpa [singles] using hflat)
  exact macro_map_injective _ _ hm.2

def UD {A : Type} (C : List A → Prop) : Prop :=
  ∀ p q : List (List A), (∀ w ∈ p, C w) → (∀ w ∈ q, C w) → p.flatten=q.flatten → p=q

theorem macro_expand_flatten {A T : Type} (p : List (List (Macro A T))) :
    macroExpand p.flatten=(p.map macroExpand).flatten := by
  induction p with
  | nil => rfl
  | cons a p ih => simp [List.flatten_cons,macro_expand_append,ih]

theorem split_gap_UD {A T : Type} (P Q : List A → Prop)
    (split : ∀ r l r' l', Q r → P l → Q r' → P l' → r++l=r'++l' → r=r' ∧ l=l')
    (hQ0 : Q []) (C : W A T → Prop) (hC : UD C) (hS : ∀ a : A, C [Sum.inl a])
    (E : List (Macro A T) → Prop) (d : List (Macro A T) → Block A T)
    (hd : ∀ w, E w → P (d w).1 ∧ Q (d w).2.2 ∧ nonfree (d w).2.1 ∧ C (d w).2.1 ∧
          macroExpand w=(factors (d w)).flatten ∧ validMacro P Q w) : UD E := by
  have hb : ∀ p : List (List (Macro A T)), (∀ w ∈ p, E w) → validBlocks P Q (p.map d) := by
    intro p hp b hb
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hb
    have h := hd w (hp w hw)
    exact ⟨h.1,h.2.2.1,h.2.1⟩
  have hvalid : ∀ p : List (List (Macro A T)), (∀ w ∈ p, E w) → ∀ v ∈ flattenBlocks (p.map d), C v := by
    intro p hp v hv
    simp only [flattenBlocks,List.mem_flatten,List.mem_map] at hv
    obtain ⟨block,⟨b,⟨w,hw,rfl⟩,rfl⟩,hv⟩ := hv
    have h := hd w (hp w hw)
    simp [factors,singles] at hv
    rcases hv with ⟨a,_,he⟩|he|⟨a,_,he⟩
    · exact he ▸ hS a
    · exact he ▸ h.2.2.2.1
    · exact he ▸ hS a
  have hlit : ∀ p : List (List (Macro A T)), (∀ w ∈ p, E w) →
      (flattenBlocks (p.map d)).flatten=macroExpand p.flatten := by
    intro p hp
    induction p with
    | nil => rfl
    | cons a p ih =>
      have h := hd a (hp a (by simp))
      simp only [List.map_cons,List.flatten_cons,macro_expand_append]
      rw [h.2.2.2.2.1,←ih (fun w hw => hp w (by simp [hw]))]
      simp [flattenBlocks,List.flatten_cons,List.flatten_append]
  intro p q hp hq he
  have he' : (flattenBlocks (p.map d)).flatten=(flattenBlocks (q.map d)).flatten := by rw [hlit p hp,hlit q hq,he]
  have hf := hC _ _ (hvalid p hp) (hvalid q hq) he'
  have hm := split_regroup_injective P Q split (p.map d) (q.map d) [] [] (hb p hp) (hb q hq) hQ0 hQ0 (by simpa [singles] using hf)
  have hdecode : ∀ p q : List (List (Macro A T)), (∀ w ∈ p, E w) → (∀ w ∈ q, E w) → p.map d=q.map d → p=q := by
    intro p q hp hq he
    induction p generalizing q with
    | nil => cases q <;> simp at he ⊢
    | cons a p ih =>
      cases q with
      | nil => simp at he
      | cons b q =>
        have h := List.cons.inj he
        have ha := hd a (hp a (by simp))
        have hb := hd b (hq b (by simp))
        have hab : macroExpand a=macroExpand b := by rw [ha.2.2.2.2.1,h.1,hb.2.2.2.2.1]
        have hab' := macro_expand_injective P Q split hQ0 a b ha.2.2.2.2.2 hb.2.2.2.2.2 hab
        rw [hab',ih q (fun w hw => hp w (by simp [hw])) (fun w hw => hq w (by simp [hw])) h.2]
  exact hdecode p q hp hq hm.2

def SF {A : Type} (V : List A → Prop) : Prop :=
  ∀ x y, V x → V y → x <:+ y → x=y

def suffixClean {A : Type} (V : List A → Prop) (q : List A) : Prop :=
  ∀ v, V v → ¬ v <:+ q

def stable {A : Type} (V : List A → Prop) (r : List A) : Prop :=
  ∀ q, suffixClean V q → suffixClean V (r++q)

theorem stable_iff_no_crossing {A : Type} (V : List A → Prop) (hV : SF V) (r : List A) :
    stable V r ↔ ∀ s v, s≠[] → s <:+ r → V v → ¬ s <+: v := by
  constructor
  · intro h s v hs ⟨x,hx⟩ hv ⟨q,hq⟩
    have hclean : suffixClean V q := by
      intro u hu hus
      have huv : u <:+ v := hus.trans (show q <:+ v from ⟨s,hq⟩)
      have he := hV u v hu hv huv
      subst u
      have hl := hus.length_le
      rw [←hq,List.length_append] at hl
      exact hs (List.length_eq_zero_iff.mp (by omega))
    exact h q hclean v hv ⟨x,by rw [←hx,←hq,List.append_assoc]⟩
  · intro h q hq v hv hvs
    rcases List.suffix_or_suffix_of_suffix hvs (List.suffix_append r q) with hc|hc
    · exact hq v hv hc
    · obtain ⟨s,hs⟩ := hc
      have hne : s≠[] := by
        intro he; subst s; simp at hs
        exact hq v hv ⟨[],by simpa using hs.symm⟩
      obtain ⟨x,hx⟩ := hvs
      have hsr : s <:+ r := ⟨x,List.append_cancel_right (by simpa [←hs,List.append_assoc] using hx : (x++s)++q=r++q)⟩
      exact h s v hne hsr hv ⟨q,hs⟩

theorem prefix_hits_token {A : Type} (s : List A) (ts : List (List A))
    (hne : s≠[]) (hp : s <+: ts.flatten) :
    ∃ v ∈ ts, ∃ t, t≠[] ∧ t <+: v ∧ t <:+ s := by
  induction ts generalizing s with
  | nil =>
    have hl := hp.length_le
    simp at hl
    exact False.elim (hne hl)
  | cons v ts ih =>
    have hv : v <+: (v::ts).flatten := ⟨ts.flatten,by simp [List.flatten_cons]⟩
    rcases List.prefix_or_prefix_of_prefix hp hv with h|h
    · exact ⟨v,by simp,s,hne,h,⟨[],by simp⟩⟩
    · obtain ⟨t,ht⟩ := h
      by_cases h0 : t=[]
      · subst t
        simp at ht
        subst v
        exact ⟨s,by simp,s,hne,⟨[],by simp⟩,⟨[],by simp⟩⟩
      · obtain ⟨u,hu⟩ := hp
        have htail : t <+: ts.flatten := ⟨u,List.append_cancel_left (by simpa [←ht,List.flatten_cons,List.append_assoc] using hu : v++(t++u)=v++ts.flatten)⟩
        obtain ⟨w,hw,z,hz,hzw,hzt⟩ := ih t h0 htail
        exact ⟨w,by simp [hw],z,hz,hzw,hzt.trans ⟨v,ht⟩⟩

#print axioms stable_iff_no_crossing
#print axioms prefix_hits_token
#print axioms macro_expand_injective
#print axioms split_gap_UD
#print axioms prefix_partition_exists
#print axioms prefix_partition_unique
#print axioms split_regroup_injective

end SplitGap26
