import SpineRigidity30

namespace SpinePacking30
open SpineRigidity30

abbrev Pair := Code × Word

def Inc {α : Type} (x y : List α) : Prop := ¬ (x <+: y) ∧ ¬ (y <+: x)
def PF (S : Word → Prop) : Prop := ∀ x y, S x → S y → x ≠ y → Inc x y
def Tok (S : Word → Prop) (xs : Code) : Prop := ∀ x ∈ xs, S x

def RectSep (F : Pair → Prop) : Prop :=
  ∀ p q, F p → F q → p ≠ q → Inc p.1 q.1 ∨ Inc p.2 q.2

def pairWord (p : Pair) : Word := p.1.flatten ++ p.2

def Packed (F : Pair → Prop) (f : Pair → Word) : Prop :=
  (∀ p, F p → ∀ c, countLetter c (f p) = countLetter c (pairWord p)) ∧
  (∀ p q, F p → F q → p ≠ q → Inc (f p) (f q))

theorem pref_refl {α : Type} (x : List α) : x <+: x := ⟨[],by simp⟩
theorem pref_empty {α : Type} (x : List α) : [] <+: x := ⟨x,rfl⟩
theorem pref_append {α : Type} (x y : List α) : x <+: x++y := ⟨y,rfl⟩
theorem inc_symm {α : Type} {x y : List α} (h : Inc x y) : Inc y x := ⟨h.2,h.1⟩
theorem inc_cons {α : Type} {a : α} {x y : List α} (h : Inc x y) : Inc (a::x) (a::y) := by
  simpa [Inc] using h

theorem inc_uncons {α : Type} {a : α} {x y : List α} (h : Inc (a::x) (a::y)) : Inc x y := by
  simpa [Inc] using h

theorem inc_prepend {α : Type} (a : List α) {x y : List α} (h : Inc x y) : Inc (a++x) (a++y) := by
  induction a with
  | nil => exact h
  | cons c a ih => exact inc_cons ih

theorem inc_append {α : Type} {x y : List α} (h : Inc x y) (u v : List α) : Inc (x++u) (y++v) := by
  constructor
  · intro hp
    have hx := (pref_append x u).trans hp
    rcases List.prefix_or_prefix_of_prefix hx (pref_append y v) with hh|hh
    · exact h.1 hh
    · exact h.2 hh
  · intro hp
    have hy := (pref_append y v).trans hp
    rcases List.prefix_or_prefix_of_prefix (pref_append x u) hy with hh|hh
    · exact h.1 hh
    · exact h.2 hh

theorem inc_ne {α : Type} {x y : List α} (h : Inc x y) : x ≠ y := by
  intro e; exact h.1 (e ▸ pref_refl x)

theorem inc_empty_left {α : Type} (x : List α) : ¬ Inc [] x := fun h => h.1 (pref_empty x)
theorem inc_empty_right {α : Type} (x : List α) : ¬ Inc x [] := fun h => h.2 (pref_empty x)

theorem inc_letters {a b : Bool} (h : a ≠ b) : Inc [a] [b] := by
  constructor <;> intro hh
  · exact h (List.cons_prefix_cons.mp hh).1
  · exact h (List.cons_prefix_cons.mp hh).1.symm

-- Mixed-coordinate rectangle packing: left coordinate is a list of words
-- from any prefix-free dictionary, right coordinate is literal binary.
-- Tokens, rather than their individual letters, are prepended in a left step.
theorem pack_exists (S : Word → Prop) (hS : PF S) (n : Nat)
    (F : Pair → Prop) (hs : RectSep F)
    (ht : ∀ p, F p → Tok S p.1)
    (hn : ∀ p, F p → p.1.length + p.2.length ≤ n) :
    ∃ f : Pair → Word, Packed F f := by
  classical
  induction n generalizing F with
  | zero =>
    refine ⟨pairWord, fun p hp c => rfl, ?_⟩
    intro p q hp hq hne
    have hp' := hn p hp; have hq' := hn q hq
    have p1 : p.1=[] := List.length_eq_zero_iff.mp (by omega)
    have p2 : p.2=[] := List.length_eq_zero_iff.mp (by omega)
    have q1 : q.1=[] := List.length_eq_zero_iff.mp (by omega)
    have q2 : q.2=[] := List.length_eq_zero_iff.mp (by omega)
    exact False.elim (hne (Prod.ext (p1.trans q1.symm) (p2.trans q2.symm)))
  | succ n ih =>
    by_cases hl : ∀ p, F p → p.1 ≠ []
    · let G (a : Word) (p : Pair) := F (a::p.1,p.2)
      have hg (a : Word) : RectSep (G a) := by
        intro p q hp hq hne
        have hne' : (a::p.1,p.2) ≠ (a::q.1,q.2) := by
          intro e; apply hne
          have e1 := (Prod.mk.inj e).1
          have e2 := (Prod.mk.inj e).2
          exact Prod.ext (List.cons.inj e1).2 e2
        rcases hs _ _ hp hq hne' with h|h
        · exact Or.inl (inc_uncons h)
        · exact Or.inr h
      have hgt (a : Word) : ∀ p, G a p → Tok S p.1 := by
        intro p hp w hw; exact ht _ hp w (List.mem_cons_of_mem _ hw)
      have hgn (a : Word) : ∀ p, G a p → p.1.length+p.2.length ≤ n := by
        intro p hp; have h := hn _ hp; simp at h; omega
      let f (a : Word) := Classical.choose (ih (G a) (hg a) (hgt a) (hgn a))
      have hf (a : Word) : Packed (G a) (f a) := Classical.choose_spec (ih (G a) (hg a) (hgt a) (hgn a))
      let out (p : Pair) : Word := match p.1 with
        | [] => p.2
        | a::u => a ++ f a (u,p.2)
      refine ⟨out, ?_, ?_⟩
      · intro ⟨u,v⟩ hp c
        cases u with
        | nil => exact False.elim (hl _ hp rfl)
        | cons a u =>
          have h := (hf a).1 (u,v) hp c
          simp [out,pairWord,cnt_append,List.append_assoc] at h ⊢
          omega
      · intro ⟨u,v⟩ ⟨u',v'⟩ hp hq hne
        cases u with
        | nil => exact False.elim (hl _ hp rfl)
        | cons a u =>
          cases u' with
          | nil => exact False.elim (hl _ hq rfl)
          | cons b u' =>
            change Inc (a++f a (u,v)) (b++f b (u',v'))
            by_cases e : a=b
            · subst b
              have hne' : (u,v) ≠ (u',v') := by intro e; cases e; exact hne rfl
              exact inc_prepend a ((hf a).2 _ _ hp hq hne')
            · exact inc_append (hS a b (ht _ hp a (by simp)) (ht _ hq b (by simp)) e) _ _
    · by_cases hr : ∀ p, F p → p.2 ≠ []
      · let G (a : Bool) (p : Pair) := F (p.1,a::p.2)
        have hg (a : Bool) : RectSep (G a) := by
          intro p q hp hq hne
          have hne' : (p.1,a::p.2) ≠ (q.1,a::q.2) := by
            intro e; apply hne
            have e1 := (Prod.mk.inj e).1
            have e2 := (Prod.mk.inj e).2
            exact Prod.ext e1 (List.cons.inj e2).2
          rcases hs _ _ hp hq hne' with h|h
          · exact Or.inl h
          · exact Or.inr (inc_uncons h)
        have hgt (a : Bool) : ∀ p, G a p → Tok S p.1 := fun p hp => ht (p.1,a::p.2) hp
        have hgn (a : Bool) : ∀ p, G a p → p.1.length+p.2.length ≤ n := by
          intro p hp; have h := hn _ hp; simp at h; omega
        let f (a : Bool) := Classical.choose (ih (G a) (hg a) (hgt a) (hgn a))
        have hf (a : Bool) : Packed (G a) (f a) := Classical.choose_spec (ih (G a) (hg a) (hgt a) (hgn a))
        let out (p : Pair) : Word := match p.2 with
          | [] => p.1.flatten
          | a::v => a::f a (p.1,v)
        refine ⟨out, ?_, ?_⟩
        · intro ⟨u,v⟩ hp c
          cases v with
          | nil => exact False.elim (hr _ hp rfl)
          | cons a v =>
            have h := (hf a).1 (u,v) hp c
            simp [out,pairWord,cnt_append,countLetter] at h ⊢
            omega
        · intro ⟨u,v⟩ ⟨u',v'⟩ hp hq hne
          cases v with
          | nil => exact False.elim (hr _ hp rfl)
          | cons a v =>
            cases v' with
            | nil => exact False.elim (hr _ hq rfl)
            | cons b v' =>
              change Inc (a::f a (u,v)) (b::f b (u',v'))
              by_cases e : a=b
              · subst b
                have hne' : (u,v) ≠ (u',v') := by intro e; cases e; exact hne rfl
                exact inc_cons ((hf a).2 _ _ hp hq hne')
              · exact inc_append (inc_letters e) _ _
      · have ⟨p,hp,hp0⟩ : ∃ p, F p ∧ p.1=[] := by
          apply Classical.byContradiction; intro h; apply hl; intro p hp he; exact h ⟨p,hp,he⟩
        have ⟨q,hq,hq0⟩ : ∃ q, F q ∧ q.2=[] := by
          apply Classical.byContradiction; intro h; apply hr; intro q hq he; exact h ⟨q,hq,he⟩
        have he : p=q := by
          apply Classical.byContradiction; intro hne
          rcases hs p q hp hq hne with h|h
          · exact inc_empty_left q.1 (hp0 ▸ h)
          · exact inc_empty_right p.2 (hq0 ▸ h)
        have hp2 : p.2=[] := he.symm ▸ hq0
        have unique (r : Pair) (h : F r) : p=r := by
          apply Classical.byContradiction; intro hne
          rcases hs p r hp h hne with hh|hh
          · exact inc_empty_left r.1 (hp0 ▸ hh)
          · exact inc_empty_left r.2 (hp2 ▸ hh)
        refine ⟨pairWord, fun _ _ _ => rfl, ?_⟩
        intro x y hx hy hne
        exact False.elim (hne ((unique x hx).symm.trans (unique y hy)))


def Completion (S : Code) (r : Word) : Prop :=
  ∃ x y : Code, factors S x ∧ factors S y ∧ r ++ x.flatten = y.flatten

def Contains (S C : Code) : Prop := ∀ w ∈ S, w ∈ C

theorem factors_mono {S C : Code} (h : Contains S C) {x : Code} (hx : factors S x) : factors C x :=
  fun w hw => h w (hx w hw)

theorem factors_app {C x y : Code} (hx : factors C x) (hy : factors C y) : factors C (x++y) := by
  intro w hw; rcases List.mem_append.mp hw with h|h
  · exact hx w h
  · exact hy w h

theorem factors_rev {C x : Code} (h : factors C x) : factors C x.reverse := by
  intro w hw; exact h w (by simpa using hw)

theorem cnt_flatten_rev (c : Bool) (x : Code) : countLetter c x.reverse.flatten = countLetter c x.flatten := by
  induction x with
  | nil => rfl
  | cons w x ih => simp [List.reverse_cons,List.flatten_append,cnt_append,ih,Nat.add_comm]

def decoded (h : Word) (p : Pair) : Word := p.1.reverse.flatten ++ h ++ p.2

theorem count_decoded (c : Bool) (h : Word) (p : Pair) :
    countLetter c (decoded h p) = countLetter c h + countLetter c (pairWord p) := by
  simp [decoded,pairWord,cnt_append,cnt_flatten_rev]
  omega

-- A difference of comparable right suffixes can be aligned by products of S.
-- Comparable reversed token prefixes align by prepending an S-product.
-- The resulting two C-factorizations are distinct at their first non-S word.
theorem ordered_collision (C S : Code) (hSC : Contains S C) (hud : UD C)
    (hole : Word) (p q : Pair) (_hp : factors S p.1) (hq : factors S q.1)
    (wp : decoded hole p ∈ C) (wq : decoded hole q ∈ C)
    (_np : decoded hole p ∉ S) (nq : decoded hole q ∉ S)
    (hne : decoded hole p ≠ decoded hole q)
    (hl : p.1 <+: q.1)
    (hr : ∀ t, (p.2++t=q.2 ∨ q.2++t=p.2) → Completion S t)
    (comp : p.2 <+: q.2 ∨ q.2 <+: p.2) : False := by
  obtain ⟨u,hu⟩ := hl
  have huS : factors S u.reverse := by
    apply factors_rev
    intro w hw; exact hq w (hu ▸ List.mem_append.mpr (Or.inr hw))
  have distinct (x y : Code) : decoded hole q :: x ≠ u.reverse ++ decoded hole p :: y := by
    intro e
    cases h : u.reverse with
    | nil =>
      rw [h] at e; simp at e
      exact hne e.1.symm
    | cons v vs =>
      rw [h] at e
      have he := (List.cons.inj e).1
      exact nq (he ▸ huS v (by simp [h]))
  rcases comp with ⟨t,ht⟩|⟨t,ht⟩
  · obtain ⟨x,y,hx,hy,hxy⟩ := hr t (Or.inl ht)
    have he : (decoded hole q :: x).flatten = (u.reverse ++ decoded hole p :: y).flatten := by
      simp [decoded,←hu,←ht,List.reverse_append,List.flatten_append,List.append_assoc,hxy]
    exact distinct x y (hud _ _ (factors_cons C _ _ wq (factors_mono hSC hx))
      (factors_app (factors_mono hSC huS) (factors_cons C _ _ wp (factors_mono hSC hy))) he)
  · obtain ⟨x,y,hx,hy,hxy⟩ := hr t (Or.inr ht)
    have he : (decoded hole q :: y).flatten = (u.reverse ++ decoded hole p :: x).flatten := by
      simp [decoded,←hu,←ht,List.reverse_append,List.flatten_append,List.append_assoc,hxy]
    exact distinct y x (hud _ _ (factors_cons C _ _ wq (factors_mono hSC hy))
      (factors_app (factors_mono hSC huS) (factors_cons C _ _ wp (factors_mono hSC hx))) he)

-- General relative packing. S is a retained prefix dictionary and H is
-- a family of disjoint hole prefixes, incomparable with every S-token.
-- Each new source word chooses one hole decomposition whose right remainder
-- can be completed in S after cancellation against any comparable remainder.
theorem relative_packing (C S : Code) (H : Word → Prop) (hSC : Contains S C)
    (hud : UD C) (hS : PF (fun w => w∈S)) (hH : PF H)
    (hSH : ∀ s h, s∈S → H h → Inc s h)
    (R : Word → Prop) (n : Nat) (hc : ∀ t : Word, R t → Completion S t)
    (hright : ∀ x t : Word, R (x++t) → R t)
    (decomp : ∀ w ∈ C, w ∉ S → ∃ h p, H h ∧ factors S p.1 ∧
      w=decoded h p ∧ R p.2 ∧ p.1.length+p.2.length≤n) :
    ∃ g : Word → Word,
      (∀ w ∈ C, ∀ c, countLetter c (g w)=countLetter c w) ∧
      (∀ w ∈ S, g w=w) ∧
      (∀ w ∈ C, w∉S → ∃ h, H h ∧ h <+: g w) ∧
      (∀ w ∈ C, ∀ v ∈ C, w≠v → Inc (g w) (g v)) := by
  classical
  let valid (w : Word) := w∈C ∧ w∉S
  let h (w : Word) : Word := if hv : valid w then Classical.choose (decomp w hv.1 hv.2) else []
  let p (w : Word) : Pair := if hv : valid w then Classical.choose (Classical.choose_spec (decomp w hv.1 hv.2)) else ([],[])
  have hp (w : Word) (hv : valid w) : H (h w) ∧ factors S (p w).1 ∧ w=decoded (h w) (p w) ∧
      R (p w).2 ∧ (p w).1.length+(p w).2.length≤n := by
    simp only [h,p,dite_eq_left hv]; exact Classical.choose_spec (Classical.choose_spec (decomp w hv.1 hv.2))
  let F (a : Word) (r : Pair) := ∃ w, valid w ∧ h w=a ∧ p w=r
  have hF (a : Word) : RectSep (F a) := by
    intro r s hr hs hne
    obtain ⟨w,hw,ha,hr⟩ := hr
    obtain ⟨v,hv,hb,hs⟩ := hs
    have wp := hp w hw; have vp := hp v hv
    rw [ha,hr] at wp; rw [hb,hs] at vp
    have wv : w≠v := by intro e; exact hne (hr.symm.trans (e ▸ hs))
    apply Classical.byContradiction; intro hneg
    have cl : r.1 <+: s.1 ∨ s.1 <+: r.1 := by
      by_cases hh : r.1 <+: s.1
      · exact Or.inl hh
      · apply Or.inr; apply Classical.byContradiction; intro hhh; exact hneg (Or.inl ⟨hh,hhh⟩)
    have cr : r.2 <+: s.2 ∨ s.2 <+: r.2 := by
      by_cases hh : r.2 <+: s.2
      · exact Or.inl hh
      · apply Or.inr; apply Classical.byContradiction; intro hhh; exact hneg (Or.inr ⟨hh,hhh⟩)
    have comp (t : Word) (ht : r.2++t=s.2 ∨ s.2++t=r.2) : Completion S t := by
      apply hc
      rcases ht with ht|ht
      · exact hright r.2 t (ht.symm ▸ vp.2.2.2.1)
      · exact hright s.2 t (ht.symm ▸ wp.2.2.2.1)
    have wr : decoded a r ∈ C := wp.2.2.1 ▸ hw.1
    have vs : decoded a s ∈ C := vp.2.2.1 ▸ hv.1
    have nr : decoded a r ∉ S := wp.2.2.1 ▸ hw.2
    have ns : decoded a s ∉ S := vp.2.2.1 ▸ hv.2
    have diff : decoded a r ≠ decoded a s := by intro e; exact wv (wp.2.2.1.trans (e.trans vp.2.2.1.symm))
    rcases cl with cl|cl
    · exact ordered_collision C S hSC hud a r s wp.2.1 vp.2.1 wr vs nr ns diff cl comp cr
    · exact ordered_collision C S hSC hud a s r vp.2.1 wp.2.1 vs wr ns nr diff.symm cl
        (fun t ht => comp t (ht.elim Or.inr Or.inl)) (cr.elim Or.inr Or.inl)
  have hT (a : Word) : ∀ r, F a r → Tok (fun w => w∈S) r.1 := by
    intro r ⟨w,hw,ha,hr⟩; rw [←hr]; exact (hp w hw).2.1
  have hN (a : Word) : ∀ r, F a r → r.1.length+r.2.length≤n := by
    intro r ⟨w,hw,ha,hr⟩; rw [←hr]; exact (hp w hw).2.2.2.2
  let f (a : Word) := Classical.choose (pack_exists (fun w => w∈S) hS n (F a) (hF a) (hT a) (hN a))
  have hf (a : Word) : Packed (F a) (f a) := Classical.choose_spec (pack_exists (fun w => w∈S) hS n (F a) (hF a) (hT a) (hN a))
  let g (w : Word) := if w∈S then w else h w ++ f (h w) (p w)
  have validF (w : Word) (hw : valid w) : F (h w) (p w) := ⟨w,hw,rfl,rfl⟩
  refine ⟨g, ?_, ?_, ?_, ?_⟩
  · intro w hw c; by_cases hs : w∈S
    · simp [g,hs]
    · have hV : valid w := ⟨hw,hs⟩
      have eq := (hf (h w)).1 (p w) (validF w hV) c
      simp [g,hs,cnt_append,eq,←count_decoded,←(hp w hV).2.2.1]
  · intro w hw; simp [g,hw]
  · intro w hw hs; exact ⟨h w,(hp w ⟨hw,hs⟩).1,by simp [g,hs]⟩
  · intro w hw v hv hne
    by_cases ws : w∈S <;> by_cases vs : v∈S
    · simpa [g,ws,vs] using hS w v ws vs hne
    · simp [g,ws,vs]; simpa only [List.append_nil] using (inc_append (hSH w (h v) ws (hp v ⟨hv,vs⟩).1) [] (f (h v) (p v)))
    · simp [g,ws,vs]; exact inc_symm (by simpa using inc_append (hSH v (h w) vs (hp w ⟨hw,ws⟩).1) [] (f (h w) (p w)))
    · have wv : valid w := ⟨hw,ws⟩
      have vv : valid v := ⟨hv,vs⟩
      simp [g,ws,vs]
      by_cases he : h w=h v
      · rw [←he]
        have pd : p w≠p v := by
          intro e; apply hne; rw [(hp w wv).2.2.1,(hp v vv).2.2.1,he,e]
        have hvF : F (h w) (p v) := ⟨v,vv,he.symm,rfl⟩
        exact inc_prepend _ ((hf (h w)).2 _ _ (validF w wv) hvF pd)
      · exact inc_append (hH _ _ (hp w wv).1 (hp v vv).1 he) _ _

#print axioms pack_exists
#print axioms ordered_collision
#print axioms relative_packing

def spineCode (A B : Nat) : Code :=
  ((List.range A).map (fun i => aSpine (i+1))) ++
  ((List.range B).map (fun i => bSpine (i+1)))

def Holes (A B : Nat) (w : Word) : Prop :=
  w=List.replicate (A+1) false ∨ w=List.replicate (B+1) true

theorem spineCode_mem {A B : Nat} {w : Word} : w∈spineCode A B ↔
    (∃ i, 1≤i ∧ i≤A ∧ w=aSpine i) ∨ (∃ i, 1≤i ∧ i≤B ∧ w=bSpine i) := by
  simp only [spineCode,List.mem_append,List.mem_map,List.mem_range]
  constructor
  · intro h; rcases h with ⟨i,hi,e⟩|⟨i,hi,e⟩
    · exact Or.inl ⟨i+1,by omega,by omega,e.symm⟩
    · exact Or.inr ⟨i+1,by omega,by omega,e.symm⟩
  · intro h; rcases h with ⟨i,hi,hl,e⟩|⟨i,hi,hl,e⟩
    · exact Or.inl ⟨i-1,by omega,by rw [show i-1+1=i by omega,e]⟩
    · exact Or.inr ⟨i-1,by omega,by rw [show i-1+1=i by omega,e]⟩

theorem spineCode_spines (A B : Nat) : spines (spineCode A B) A B :=
  ⟨fun i hi hA => spineCode_mem.mpr (Or.inl ⟨i,hi,hA,rfl⟩),
    fun i hi hB => spineCode_mem.mpr (Or.inr ⟨i,hi,hB,rfl⟩)⟩

theorem spineCode_contains {A B : Nat} {C : Code} (h : spines C A B) :
    Contains (spineCode A B) C := by
  intro w hw; rcases spineCode_mem.mp hw with ⟨i,hi,hl,e⟩|⟨i,hi,hl,e⟩
  · exact e.symm ▸ h.1 i hi hl
  · exact e.symm ▸ h.2 i hi hl

theorem inc_heads {a b : Bool} (h : a≠b) (x y : Word) : Inc (a::x) (b::y) :=
  inc_append (inc_letters h) x y

theorem inc_run (c : Bool) (i j : Nat) (h : i≠j) :
    Inc (List.replicate i c++[!c]) (List.replicate j c++[!c]) := by
  induction i generalizing j with
  | zero =>
    cases j with
    | zero => exact False.elim (h rfl)
    | succ j => simp only [List.replicate_zero,List.nil_append,List.replicate_succ,List.cons_append]
                exact inc_heads (by cases c <;> decide) [] (List.replicate j c ++ [!c])
  | succ i ih =>
    cases j with
    | zero =>
      simp only [List.replicate_zero,List.nil_append,List.replicate_succ,List.cons_append]
      exact inc_heads (by cases c <;> decide) _ []
    | succ j =>
      simp only [List.replicate_succ,List.cons_append]
      exact inc_cons (ih j (by omega))

theorem inc_run_hole (c : Bool) (i j : Nat) (h : i<j) :
    Inc (List.replicate i c++[!c]) (List.replicate j c) := by
  induction i generalizing j with
  | zero =>
    cases j with
    | zero => omega
    | succ j =>
      simp only [List.replicate_zero,List.nil_append,List.replicate_succ]
      exact inc_heads (by cases c <;> decide) [] _
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j =>
      simp only [List.replicate_succ,List.cons_append]
      exact inc_cons (ih j (by omega))

theorem inc_spines_other (i j : Nat) (hi : 1≤i) (hj : 1≤j) : Inc (aSpine i) (bSpine j) := by
  obtain ⟨i,rfl⟩ : ∃ k,i=k+1 := ⟨i-1,by omega⟩
  obtain ⟨j,rfl⟩ : ∃ k,j=k+1 := ⟨j-1,by omega⟩
  simp only [aSpine,bSpine,List.replicate_succ,List.cons_append]
  exact inc_heads (by decide) _ _

theorem spineCode_PF (A B : Nat) : PF (fun w => w∈spineCode A B) := by
  intro x y hx hy hne
  rcases spineCode_mem.mp hx with ⟨i,hi,hiA,rfl⟩|⟨i,hi,hiB,rfl⟩ <;>
    rcases spineCode_mem.mp hy with ⟨j,hj,hjA,rfl⟩|⟨j,hj,hjB,rfl⟩
  · exact inc_run false i j (fun e => hne (e ▸ rfl))
  · exact inc_spines_other i j hi hj
  · exact inc_symm (inc_spines_other j i hj hi)
  · exact inc_run true i j (fun e => hne (e ▸ rfl))

theorem holes_PF (A B : Nat) : PF (Holes A B) := by
  intro x y hx hy hne
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
  · exact False.elim (hne rfl)
  · simp only [List.replicate_succ]; exact inc_heads (by decide) _ _
  · simp only [List.replicate_succ]; exact inc_heads (by decide) _ _
  · exact False.elim (hne rfl)

theorem spine_holes_inc (A B : Nat) (s h : Word) (hs : s∈spineCode A B) (hh : Holes A B h) : Inc s h := by
  rcases spineCode_mem.mp hs with ⟨i,hi,hl,rfl⟩|⟨i,hi,hl,rfl⟩ <;> rcases hh with rfl|rfl
  · exact inc_run_hole false i (A+1) (by omega)
  · obtain ⟨i,rfl⟩ : ∃ k,i=k+1 := ⟨i-1,by omega⟩
    simp only [aSpine,List.replicate_succ,List.cons_append]; exact inc_heads (by decide) _ _
  · obtain ⟨i,rfl⟩ : ∃ k,i=k+1 := ⟨i-1,by omega⟩
    simp only [bSpine,List.replicate_succ,List.cons_append]; exact inc_heads (by decide) _ _
  · exact inc_run_hole true i (B+1) (by omega)

theorem complete_cnt (A B : Nat) (hA : 2≤A) (hB : 2≤B) (w : Word)
    (ha : countLetter false w≤A) (hb : countLetter true w≤B) : Completion (spineCode A B) w :=
  complete (spineCode A B) A B (spineCode_spines A B) hA hB w ha hb

theorem completion_prefix {S : Code} {s w : Word} (hs : s∈S) (hw : Completion S w) : Completion S (s++w) := by
  obtain ⟨x,y,hx,hy,e⟩ := hw
  exact ⟨x,s::y,hx,factors_cons S s y hs hy,by simp [List.append_assoc,e]⟩

def HoleParse (A B : Nat) (w : Word) : Prop :=
  ∃ h p, Holes A B h ∧ factors (spineCode A B) p.1 ∧ w=decoded h p

theorem holeParse_prefix {A B : Nat} {s w : Word} (hs : s∈spineCode A B) (hw : HoleParse A B w) :
    HoleParse A B (s++w) := by
  obtain ⟨h,p,hh,hp,e⟩ := hw
  refine ⟨h,(p.1++[s],p.2),hh,factors_app hp (factors_cons _ _ _ hs (factors_nil _)),?_⟩
  simp [decoded,List.reverse_append,e,List.append_assoc]

theorem replicate_sum (c : Bool) (i j : Nat) : List.replicate (i+j) c = List.replicate i c ++ List.replicate j c := by
  induction i with
  | zero => simp
  | succ i ih => rw [show i+1+j=i+j+1 by omega,List.replicate_succ,List.replicate_succ,ih]; rfl

theorem parse_spine (A B : Nat) (hA : 2≤A) (hB : 2≤B) (w : Word) :
    Completion (spineCode A B) w ∨ HoleParse A B w := by
  cases w with
  | nil => exact Or.inl ⟨[],[],factors_nil _,factors_nil _,rfl⟩
  | cons c w =>
    obtain ⟨i,t,hi,e,ht⟩ := split_nonempty_run c w
    cases c with
    | false =>
      by_cases hl : A+1≤i
      · apply Or.inr
        refine ⟨List.replicate (A+1) false,([],List.replicate (i-(A+1)) false++t),Or.inl rfl,factors_nil _,?_⟩
        simp only [decoded,List.reverse_nil,List.flatten_nil,List.nil_append]
        rw [←List.append_assoc,←replicate_sum,show A+1+(i-(A+1))=i by omega]
        exact e
      · have hiA : i≤A := by omega
        rcases ht with ht|⟨u,ht⟩
        · apply Or.inl; rw [e,ht,List.append_nil]
          exact complete_cnt A B hA hB _ (by simpa [cnt_replicate] using hiA)
            (by simp [cnt_replicate_other])
        · have e' : false::w=aSpine i++u := by simpa [ht,aSpine,List.append_assoc] using e
          have hs := (spineCode_spines A B).1 i hi hiA
          have hlen : u.length < (false::w).length := by rw [e',List.length_append,aSpine_len]; omega
          rcases parse_spine A B hA hB u with h|h
          · exact Or.inl (e'.symm ▸ completion_prefix hs h)
          · exact Or.inr (e'.symm ▸ holeParse_prefix hs h)
    | true =>
      by_cases hl : B+1≤i
      · apply Or.inr
        refine ⟨List.replicate (B+1) true,([],List.replicate (i-(B+1)) true++t),Or.inr rfl,factors_nil _,?_⟩
        simp only [decoded,List.reverse_nil,List.flatten_nil,List.nil_append]
        rw [←List.append_assoc,←replicate_sum,show B+1+(i-(B+1))=i by omega]
        exact e
      · have hiB : i≤B := by omega
        rcases ht with ht|⟨u,ht⟩
        · apply Or.inl; rw [e,ht,List.append_nil]
          exact complete_cnt A B hA hB _ (by simp [cnt_replicate_other])
            (by simpa [cnt_replicate] using hiB)
        · have e' : true::w=bSpine i++u := by simpa [ht,bSpine,List.append_assoc] using e
          have hs := (spineCode_spines A B).2 i hi hiB
          have hlen : u.length < (true::w).length := by rw [e',List.length_append,bSpine_len]; omega
          rcases parse_spine A B hA hB u with h|h
          · exact Or.inl (e'.symm ▸ completion_prefix hs h)
          · exact Or.inr (e'.symm ▸ holeParse_prefix hs h)
termination_by w.length

theorem completion_no_new {C S : Code} (hSC : Contains S C) (hud : UD C) {w : Word}
    (hw : w∈C) (hws : w∉S) (hc : Completion S w) : False := by
  obtain ⟨x,y,hx,hy,e⟩ := hc
  have he : w::x=y := hud _ _ (factors_cons C w x hw (factors_mono hSC hx)) (factors_mono hSC hy) e
  exact hws (hy w (by rw [←he]; simp))

theorem spine_parse_new (A B : Nat) (hA : 2≤A) (hB : 2≤B) (C : Code)
    (hs : spines C A B) (hud : UD C) (w : Word) (hw : w∈C) (hn : w∉spineCode A B) : HoleParse A B w := by
  rcases parse_spine A B hA hB w with h|h
  · exact False.elim (completion_no_new (spineCode_contains hs) hud hw hn h)
  · exact h

theorem spine_token_nonempty {A B : Nat} {w : Word} (h : w∈spineCode A B) : 1≤w.length := by
  rcases spineCode_mem.mp h with ⟨i,hi,hl,rfl⟩|⟨i,hi,hl,rfl⟩
  · rw [aSpine_len]; omega
  · rw [bSpine_len]; omega

theorem token_count_bound (S : Code) (hs : ∀ w∈S, 1≤w.length) (x : Code) (hx : factors S x) :
    x.length≤x.flatten.length := by
  induction x with
  | nil => simp
  | cons w x ih =>
    have hw := hs w (hx w (by simp))
    have hfx : factors S x := fun v hv => hx v (List.mem_cons_of_mem _ hv)
    have h := ih hfx
    change x.length+1≤(w++x.flatten).length
    rw [List.length_append]
    omega

theorem decoded_length (h : Word) (p : Pair) :
    (decoded h p).length = p.1.reverse.flatten.length + h.length + p.2.length := by
  simp [decoded,Nat.add_assoc]

theorem spine_pair_bound (A B K : Nat) (w h : Word) (p : Pair) (hp : factors (spineCode A B) p.1)
    (e : w=decoded h p) (hK : w.length≤K) : p.1.length+p.2.length≤K := by
  have hb := token_count_bound _ (fun _ hw => spine_token_nonempty hw) p.1.reverse (factors_rev hp)
  rw [List.length_reverse] at hb
  rw [e,decoded_length] at hK
  omega

theorem hole_min_length (A B : Nat) (h : Word) (hh : Holes A B h) : min A B+1≤h.length := by
  rcases hh with rfl|rfl <;> simp only [List.length_replicate]
  · exact Nat.add_le_add_right (Nat.min_le_left A B) 1
  · exact Nat.add_le_add_right (Nat.min_le_right A B) 1

-- All spine codes whose maximum length is at most twice the shorter
-- spine height plus one admit exact, cardinality-preserving replacement.
theorem spine_exact_packing (C : Code) (A B K : Nat) (hA : 2≤A) (hB : 2≤B)
    (hs : spines C A B) (hud : UD C) (hK : ∀ w∈C, w.length≤K) (hbound : K≤2*min A B+1) :
    ∃ g : Word → Word,
      (∀ w∈C, ∀ c, countLetter c (g w)=countLetter c w) ∧
      (∀ w∈spineCode A B, g w=w) ∧
      (∀ w∈C, w∉spineCode A B → ∃ h, Holes A B h ∧ h <+: g w) ∧
      (∀ w∈C, ∀ v∈C, w≠v → Inc (g w) (g v)) := by
  apply relative_packing C (spineCode A B) (Holes A B) (spineCode_contains hs) hud
    (spineCode_PF A B) (holes_PF A B) (spine_holes_inc A B)
    (fun t => countLetter false t≤A ∧ countLetter true t≤B) K
  · intro t ht; exact complete_cnt A B hA hB t ht.1 ht.2
  · intro x t ht; exact ⟨Nat.le_trans (cnt_suffix_le false x t) ht.1,Nat.le_trans (cnt_suffix_le true x t) ht.2⟩
  · intro w hw hn
    obtain ⟨h,p,hh,hp,e⟩ := spine_parse_new A B hA hB C hs hud w hw hn
    have hl := hK w hw; rw [e,decoded_length] at hl
    have hm := hole_min_length A B h hh
    have hb : p.2.length≤min A B := by omega
    exact ⟨h,p,hh,hp,e,⟨Nat.le_trans (cnt_le_len _ _) (Nat.le_trans hb (Nat.min_le_left _ _)),
      Nat.le_trans (cnt_le_len _ _) (Nat.le_trans hb (Nat.min_le_right _ _))⟩,
      spine_pair_bound A B K w h p hp e (hK w hw)⟩

#print axioms spine_exact_packing


theorem hole_a_impossible (K : Nat) (w : Word) (p : Pair)
    (e : w=decoded (List.replicate K false) p) (hK : w.length≤K)
    (hm : 0<countLetter true w) : False := by
  have h := hK; rw [e,decoded_length,List.length_replicate] at h
  have hl : p.1.reverse.flatten=[] := List.length_eq_zero_iff.mp (by omega)
  have hr : p.2=[] := List.length_eq_zero_iff.mp (by omega)
  rw [e,decoded,hl,hr,List.nil_append,List.append_nil,cnt_replicate_other true false K (by decide)] at hm
  omega

theorem reserve_a_inc (K B N : Nat) (hK : 1≤K) (hN : K≤N) (s : Word)
    (hs : s∈spineCode (K-1) B) : Inc s (List.replicate N false) := by
  have h := spine_holes_inc (K-1) B s (List.replicate ((K-1)+1) false) hs (Or.inl rfl)
  rw [show K-1+1=K by omega] at h
  have e : List.replicate N false=List.replicate K false++List.replicate (N-K) false := by
    rw [←replicate_sum,show K+(N-K)=N by omega]
  rw [e]
  simpa only [List.append_nil] using inc_append h [] (List.replicate (N-K) false)

theorem full_a_spine_marker (C : Code) (K B N : Nat) (hK : 3≤K) (hB : 2≤B) (hN : K≤N)
    (hs : spines C (K-1) B) (hud : UD C)
    (hlen : ∀ w∈C, w.length≤K) (hm : ∀ w∈C, 0<countLetter true w)
    (hb : ∀ w∈C, countLetter true w≤2*B+1) :
    ∃ g : Word → Word,
      (∀ w∈C, ∀ c, countLetter c (g w)=countLetter c w) ∧
      (∀ w∈spineCode (K-1) B, g w=w) ∧
      (∀ w∈C, w∉spineCode (K-1) B → List.replicate (B+1) true <+: g w) ∧
      (∀ w∈C, ∀ v∈C, w≠v → Inc (g w) (g v)) ∧
      (∀ w∈C, Inc (g w) (List.replicate N false)) := by
  have hA : 2≤K-1 := by omega
  let S := spineCode (K-1) B
  let H : Word→Prop := fun h => h=List.replicate (B+1) true
  have hH : PF H := by intro x y hx hy hn; exact False.elim (hn (hx.trans hy.symm))
  have hSH : ∀ s h, s∈S → H h → Inc s h := by
    intro s h hs hh; exact spine_holes_inc (K-1) B s h hs (Or.inr hh)
  have hc : ∀ t : Word, countLetter false t≤K-1 ∧ countLetter true t≤B → Completion S t := by
    intro t ht; exact complete_cnt _ _ hA hB t ht.1 ht.2
  have hr : ∀ x t : Word, (countLetter false (x++t)≤K-1 ∧ countLetter true (x++t)≤B) →
      countLetter false t≤K-1 ∧ countLetter true t≤B := by
    intro x t ht; exact ⟨Nat.le_trans (cnt_suffix_le _ _ _) ht.1,Nat.le_trans (cnt_suffix_le _ _ _) ht.2⟩
  have decomp : ∀ w∈C, w∉S → ∃ h p, H h ∧ factors S p.1 ∧ w=decoded h p ∧
      (countLetter false p.2≤K-1 ∧ countLetter true p.2≤B) ∧ p.1.length+p.2.length≤K := by
    intro w hw hn
    obtain ⟨h,p,hh,hp,e⟩ := spine_parse_new (K-1) B hA hB C hs hud w hw hn
    have hl := hlen w hw
    have hht : h=List.replicate (B+1) true := by
      rcases hh with hh|hh
      · have hk : (K-1)+1=K := by omega
        rw [hh,hk] at e
        exact False.elim (hole_a_impossible K w p e hl (hm w hw))
      · exact hh
    have hlf := hl; rw [e,decoded_length,hht,List.length_replicate] at hlf
    have hpa : countLetter false p.2≤K-1 := by have h := cnt_le_len false p.2; omega
    have hpb := hb w hw
    rw [e,decoded,cnt_append,cnt_append,hht,cnt_replicate] at hpb
    have hpt : countLetter true p.2≤B := by omega
    exact ⟨h,p,hht,hp,e,⟨hpa,hpt⟩,spine_pair_bound _ _ K w h p hp e hl⟩
  obtain ⟨g,hg,hfix,hholes,hinc⟩ := relative_packing C S H (spineCode_contains hs) hud
    (spineCode_PF _ _) hH hSH (fun t => countLetter false t≤K-1 ∧ countLetter true t≤B) K hc hr decomp
  have hh : ∀ w∈C, w∉S → List.replicate (B+1) true <+: g w := by
    intro w hw hn; obtain ⟨h,hh,hp⟩ := hholes w hw hn; exact hh ▸ hp
  refine ⟨g,hg,hfix,hh,hinc,?_⟩
  intro w hw
  by_cases h : w∈S
  · rw [hfix w h]; exact reserve_a_inc K B N (by omega) hN w h
  · obtain ⟨r,e⟩ := hh w hw h
    rw [←e]
    obtain ⟨n,rfl⟩ : ∃ n,N=n+1 := ⟨N-1,by omega⟩
    simp only [List.replicate_succ,List.cons_append]
    exact inc_heads (by decide) _ _

-- Preserve the actual number of symbols, length and the weight 2^(#a).
theorem counts_length_weight (w v : Word) (h : ∀ c, countLetter c w=countLetter c v) :
    w.length=v.length ∧ weight w=weight v := by
  constructor
  · rw [←cnt_sum_len w,←cnt_sum_len v,h false,h true]
  · simp [weight,h false]

#print axioms full_a_spine_marker
#print axioms counts_length_weight


-- The suffix budget can be geometric (no long monochromatic factor),
-- rather than a bound on total letter counts.
def AvoidRun (c : Bool) (n : Nat) (w : Word) : Prop :=
  ¬ ∃ x y : Word, w=x++List.replicate n c++y

theorem avoid_suffix {c : Bool} {n : Nat} {x t : Word} (h : AvoidRun c n (x++t)) : AvoidRun c n t := by
  intro ⟨u,v,e⟩
  exact h ⟨x++u,v,by rw [e]; simp [List.append_assoc]⟩

theorem no_hole_if_avoid {A B : Nat} {w : Word} (ha : AvoidRun false (A+1) w)
    (hb : AvoidRun true (B+1) w) (h : HoleParse A B w) : False := by
  obtain ⟨hole,p,hh,hp,e⟩ := h
  rcases hh with hh|hh
  · exact ha ⟨p.1.reverse.flatten,p.2,by simpa [decoded,hh] using e⟩
  · exact hb ⟨p.1.reverse.flatten,p.2,by simpa [decoded,hh] using e⟩

theorem complete_avoid (A B : Nat) (hA : 2≤A) (hB : 2≤B) (w : Word)
    (ha : AvoidRun false (A+1) w) (hb : AvoidRun true (B+1) w) : Completion (spineCode A B) w := by
  rcases parse_spine A B hA hB w with h|h
  · exact h
  · exact False.elim (no_hole_if_avoid ha hb h)

theorem avoid_of_length_lt (c : Bool) (n : Nat) (w : Word) (hl : w.length<n) : AvoidRun c n w := by
  intro ⟨x,y,e⟩
  rw [e,List.length_append,List.length_append,List.length_replicate] at hl
  omega

-- A second marker theorem: an arbitrary number of short b-runs and
-- arbitrary b-count are allowed, as long as the chosen right remainder
-- after the first b-hole has no factor b^(B+1). The a-run bound is automatic.
theorem full_a_spine_marker_runs (C : Code) (K B N : Nat) (hK : 3≤K) (hB : 2≤B) (hN : K≤N)
    (hs : spines C (K-1) B) (hud : UD C)
    (hlen : ∀ w∈C, w.length≤K) (hm : ∀ w∈C, 0<countLetter true w)
    (hrem : ∀ w∈C, w∉spineCode (K-1) B → ∀ p : Pair,
      factors (spineCode (K-1) B) p.1 → w=decoded (List.replicate (B+1) true) p →
      AvoidRun true (B+1) p.2) :
    ∃ g : Word → Word,
      (∀ w∈C, ∀ c, countLetter c (g w)=countLetter c w) ∧
      (∀ w∈spineCode (K-1) B, g w=w) ∧
      (∀ w∈C, w∉spineCode (K-1) B → List.replicate (B+1) true <+: g w) ∧
      (∀ w∈C, ∀ v∈C, w≠v → Inc (g w) (g v)) ∧
      (∀ w∈C, Inc (g w) (List.replicate N false)) := by
  have hA : 2≤K-1 := by omega
  let S := spineCode (K-1) B
  let H : Word→Prop := fun h => h=List.replicate (B+1) true
  have hH : PF H := by intro x y hx hy hn; exact False.elim (hn (hx.trans hy.symm))
  have hSH : ∀ s h, s∈S → H h → Inc s h := by
    intro s h hs hh; exact spine_holes_inc (K-1) B s h hs (Or.inr hh)
  let R (t : Word) := AvoidRun false K t ∧ AvoidRun true (B+1) t
  have hc : ∀ t : Word, R t → Completion S t := by
    intro t ht
    have ha := ht.1
    have hk : K-1+1=K := by omega
    exact complete_avoid _ _ hA hB t (hk.symm ▸ ha) ht.2
  have hr : ∀ x t : Word, R (x++t) → R t := by
    intro x t ht; exact ⟨avoid_suffix ht.1,avoid_suffix ht.2⟩
  have decomp : ∀ w∈C, w∉S → ∃ h p, H h ∧ factors S p.1 ∧ w=decoded h p ∧
      R p.2 ∧ p.1.length+p.2.length≤K := by
    intro w hw hn
    obtain ⟨h,p,hh,hp,e⟩ := spine_parse_new (K-1) B hA hB C hs hud w hw hn
    have hl := hlen w hw
    have hht : h=List.replicate (B+1) true := by
      rcases hh with hh|hh
      · have hk : (K-1)+1=K := by omega
        rw [hh,hk] at e
        exact False.elim (hole_a_impossible K w p e hl (hm w hw))
      · exact hh
    have hlf := hl; rw [e,decoded_length,hht,List.length_replicate] at hlf
    have hpa : AvoidRun false K p.2 := avoid_of_length_lt _ _ _ (by omega)
    have hpb := hrem w hw hn p hp (hht ▸ e)
    exact ⟨h,p,hht,hp,e,⟨hpa,hpb⟩,spine_pair_bound _ _ K w h p hp e hl⟩
  obtain ⟨g,hg,hfix,hholes,hinc⟩ := relative_packing C S H (spineCode_contains hs) hud
    (spineCode_PF _ _) hH hSH R K hc hr decomp
  have hh : ∀ w∈C, w∉S → List.replicate (B+1) true <+: g w := by
    intro w hw hn; obtain ⟨h,hh,hp⟩ := hholes w hw hn; exact hh ▸ hp
  refine ⟨g,hg,hfix,hh,hinc,?_⟩
  intro w hw
  by_cases h : w∈S
  · rw [hfix w h]; exact reserve_a_inc K B N (by omega) hN w h
  · obtain ⟨r,e⟩ := hh w hw h
    rw [←e]
    obtain ⟨n,rfl⟩ : ∃ n,N=n+1 := ⟨N-1,by omega⟩
    simp only [List.replicate_succ,List.cons_append]
    exact inc_heads (by decide) _ _

#print axioms full_a_spine_marker_runs

end SpinePacking30
