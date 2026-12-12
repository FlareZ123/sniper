import Std

namespace CrossSpine26

abbrev Word := List Bool
abbrev Pair := List Word × Word

def Inc {α : Type} (x y : List α) : Prop := ¬ (x <+: y) ∧ ¬ (y <+: x)
def PF (S : Word → Prop) : Prop := ∀ x y, S x → S y → x ≠ y → Inc x y
def Tok (S : Word → Prop) (xs : List Word) : Prop := ∀ x ∈ xs, S x

def Cross (h : Word) (p q : Pair) : Prop :=
    p.1 <+: q.1 ∧ p.1 ≠ q.1 ∧ ∃ v, p.2 = q.2 ++ h ++ v

def Good (h : Word) (F : Pair → Prop) : Prop :=
  ∀ p q, F p → F q → p ≠ q → Inc p.1 q.1 ∨ Inc p.2 q.2 ∨ Cross h p q ∨ Cross h q p

def pairWord (p : Pair) : Word := p.1.flatten ++ p.2

def Packed (F : Pair → Prop) (f : Pair → Word) : Prop :=
  (∀ p, F p → ∀ c, (f p).count c = (pairWord p).count c) ∧
  (∀ p q, F p → F q → p ≠ q → Inc (f p) (f q))

theorem pref_empty {α : Type} (x : List α) : [] <+: x := ⟨x,rfl⟩
theorem pref_refl {α : Type} (x : List α) : x <+: x := ⟨[],by simp⟩
theorem pref_append {α : Type} (x y : List α) : x <+: x++y := ⟨y,rfl⟩
theorem inc_symm {α : Type} {x y : List α} (h : Inc x y) : Inc y x := ⟨h.2,h.1⟩
theorem inc_cons {α : Type} {a : α} {x y : List α} (h : Inc x y) : Inc (a::x) (a::y) := by simpa [Inc] using h
theorem inc_uncons {α : Type} {a : α} {x y : List α} (h : Inc (a::x) (a::y)) : Inc x y := by simpa [Inc] using h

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

theorem inc_letters {a b : Bool} (h : a ≠ b) : Inc [a] [b] := by
  constructor <;> intro hh
  · exact h (List.cons_prefix_cons.mp hh).1
  · exact h (List.cons_prefix_cons.mp hh).1.symm

theorem good_left (h : Word) (F : Pair → Prop) (hg : Good h F) (a : Word) :
    Good h (fun p => F (a::p.1,p.2)) := by
  intro p q hp hq hne
  have hne' : (a::p.1,p.2) ≠ (a::q.1,q.2) := by
    intro e; apply hne
    exact Prod.ext (List.cons.inj (Prod.mk.inj e).1).2 (Prod.mk.inj e).2
  rcases hg _ _ hp hq hne' with i|i|i|i
  · exact Or.inl (inc_uncons i)
  · exact Or.inr (Or.inl i)
  · exact Or.inr (Or.inr (Or.inl ⟨(List.cons_prefix_cons.mp i.1).2, fun e => i.2.1 (by rw [e]), i.2.2⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨(List.cons_prefix_cons.mp i.1).2, fun e => i.2.1 (by rw [e]), i.2.2⟩))

theorem good_right (h : Word) (F : Pair → Prop) (hg : Good h F) (a : Bool) :
    Good h (fun p => F (p.1,a::p.2)) := by
  intro p q hp hq hne
  have hne' : (p.1,a::p.2) ≠ (q.1,a::q.2) := by
    intro e; apply hne
    exact Prod.ext (Prod.mk.inj e).1 (List.cons.inj (Prod.mk.inj e).2).2
  rcases hg _ _ hp hq hne' with i|i|i|i
  · exact Or.inl i
  · exact Or.inr (Or.inl (inc_uncons i))
  · obtain ⟨hl,hn,v,hv⟩ := i
    exact Or.inr (Or.inr (Or.inl ⟨hl,hn,v,List.cons.inj (by simpa using hv : a::p.2 = a::(q.2++h++v)) |>.2⟩))
  · obtain ⟨hl,hn,v,hv⟩ := i
    exact Or.inr (Or.inr (Or.inr ⟨hl,hn,v,List.cons.inj (by simpa using hv : a::q.2 = a::(p.2++h++v)) |>.2⟩))

theorem empty_pair_unique (h : Word) (hh : h ≠ []) (F : Pair → Prop) (hg : Good h F)
    (p q : Pair) (hp : F p) (hq : F q) (hl : p.1=[]) (hr : p.2=[]) : p=q := by
  classical
  apply Classical.byContradiction
  intro hn
  rcases hg p q hp hq hn with i|i|i|i
  · exact i.1 (hl ▸ pref_empty q.1)
  · exact i.1 (hr ▸ pref_empty q.2)
  · obtain ⟨_,_,v,hv⟩ := i
    have he : [] = q.2 ++ h ++ v := hr ▸ hv
    have e := congrArg List.length he
    simp at e
    exact hh (List.length_eq_zero_iff.mp (by omega))
  · obtain ⟨t,heq⟩ := i.1
    rw [hl] at heq
    have he : q.1=[] := by
      have le := congrArg List.length heq
      simp only [List.length_append, List.length_nil] at le
      exact List.length_eq_zero_iff.mp (by omega)
    exact i.2.1 (he.trans hl.symm)

theorem empty_left_separated (h : Word) (F : Pair → Prop) (hg : Good h F)
    (p q : Pair) (hp : F p) (hq : F q) (hn : p≠q)
    (hl : p.1=[]) (hl' : q.1=[]) : Inc p.2 q.2 := by
  rcases hg p q hp hq hn with i|i|i|i
  · exact False.elim (i.1 (hl ▸ pref_empty q.1))
  · exact i
  · exact False.elim (i.2.1 (hl.trans hl'.symm))
  · exact False.elim (i.2.1 (hl'.trans hl.symm))

theorem empty_left_starts_hole (h : Word) (hh : h ≠ []) (F : Pair → Prop) (hg : Good h F)
    (p q r : Pair) (hp : F p) (hq : F q) (hr : F r)
    (hl : p.1=[]) (hqr : q.2=[]) (hrl : r.1≠[]) : h <+: p.2 := by
  have hql : q.1≠[] := by
    intro eq
    have e := empty_pair_unique h hh F hg q r hq hr eq hqr
    exact hrl (e ▸ eq)
  have hne : p≠q := fun e => hql (e ▸ hl)
  rcases hg p q hp hq hne with i|i|i|i
  · exact False.elim (i.1 (hl ▸ pref_empty q.1))
  · exact False.elim (i.2 (hqr ▸ pref_empty p.2))
  · obtain ⟨_,_,v,hv⟩ := i
    rw [hqr,List.nil_append] at hv
    exact ⟨v,hv.symm⟩
  · obtain ⟨t,heq⟩ := i.1
    rw [hl] at heq
    have le := congrArg List.length heq
    simp only [List.length_append, List.length_nil] at le
    exact False.elim (hql (List.length_eq_zero_iff.mp (by omega)))

-- A strengthening of the ordinary separated-rectangle packing lemma:
-- overlaps are allowed, but only with strict opposite coordinate orientation
-- and a distinguished hole at the start of the right difference.
theorem cross_pack_exists (S : Word → Prop) (hS : PF S) (h : Word) (hh : h≠[])
    (hSH : ∀ s, S s → Inc s h) (n : Nat)
    (F : Pair → Prop) (hg : Good h F)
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
    exact False.elim (hne (empty_pair_unique h hh F hg p q hp hq p1 p2))
  | succ n ih =>
    by_cases hr : ∀ p, F p → p.2 ≠ []
    · let G (a : Bool) (p : Pair) := F (p.1,a::p.2)
      have hgt (a : Bool) : ∀ p, G a p → Tok S p.1 := fun p hp => ht (p.1,a::p.2) hp
      have hgn (a : Bool) : ∀ p, G a p → p.1.length+p.2.length ≤ n := by
        intro p hp; have h := hn _ hp; simp at h; omega
      let f (a : Bool) := Classical.choose (ih (G a) (good_right h F hg a) (hgt a) (hgn a))
      have hf (a : Bool) : Packed (G a) (f a) := Classical.choose_spec (ih (G a) (good_right h F hg a) (hgt a) (hgn a))
      let out (p : Pair) : Word := match p.2 with
        | [] => p.1.flatten
        | a::v => a::f a (p.1,v)
      refine ⟨out, ?_, ?_⟩
      · intro ⟨u,v⟩ hp c
        cases v with
        | nil => exact False.elim (hr _ hp rfl)
        | cons a v =>
          have he := (hf a).1 (u,v) hp c
          simp [out,pairWord,List.count_append,List.count_cons] at he ⊢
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
    · have ⟨r,hrr,hr0⟩ : ∃ r, F r ∧ r.2=[] := by
        apply Classical.byContradiction; intro hneg; apply hr; intro p hp he; exact hneg ⟨p,hp,he⟩
      let G (a : Word) (p : Pair) := F (a::p.1,p.2)
      have hgt (a : Word) : ∀ p, G a p → Tok S p.1 := by
        intro p hp w hw; exact ht _ hp w (List.mem_cons_of_mem _ hw)
      have hgn (a : Word) : ∀ p, G a p → p.1.length+p.2.length ≤ n := by
        intro p hp; have h := hn _ hp; simp at h; omega
      let f (a : Word) := Classical.choose (ih (G a) (good_left h F hg a) (hgt a) (hgn a))
      have hf (a : Word) : Packed (G a) (f a) := Classical.choose_spec (ih (G a) (good_left h F hg a) (hgt a) (hgn a))
      let out (p : Pair) : Word := match p.1 with
        | [] => p.2
        | a::u => a ++ f a (u,p.2)
      refine ⟨out, ?_, ?_⟩
      · intro ⟨u,v⟩ hp c
        cases u with
        | nil => simp [out,pairWord]
        | cons a u =>
          have he := (hf a).1 (u,v) hp c
          simp [out,pairWord,List.count_append,List.append_assoc] at he ⊢
          omega
      · intro ⟨u,v⟩ ⟨u',v'⟩ hp hq hne
        cases u with
        | nil =>
          cases u' with
          | nil => exact empty_left_separated h F hg ([],v) ([],v') hp hq hne rfl rfl
          | cons a u' =>
            have hx := empty_left_starts_hole h hh F hg ([],v) r (a::u',v') hp hrr hq rfl hr0 (by simp)
            obtain ⟨x,hx⟩ := hx
            have hi := inc_append (hSH a (ht _ hq a (by simp))) (f a (u',v')) x
            change Inc v (a++f a (u',v'))
            change h ++ x = v at hx
            rw [←hx]
            exact inc_symm hi
        | cons a u =>
          cases u' with
          | nil =>
            have hx := empty_left_starts_hole h hh F hg ([],v') r (a::u,v) hq hrr hp rfl hr0 (by simp)
            obtain ⟨x,hx⟩ := hx
            have hi := inc_append (hSH a (ht _ hp a (by simp))) (f a (u,v)) x
            change Inc (a++f a (u,v)) v'
            change h ++ x = v' at hx
            rw [←hx]
            exact hi
          | cons b u' =>
            change Inc (a++f a (u,v)) (b++f b (u',v'))
            by_cases e : a=b
            · subst b
              have hne' : (u,v) ≠ (u',v') := by intro e; cases e; exact hne rfl
              exact inc_prepend a ((hf a).2 _ _ hp hq hne')
            · exact inc_append (hS a b (ht _ hp a (by simp)) (ht _ hq b (by simp)) e) _ _

#print axioms cross_pack_exists

end CrossSpine26
