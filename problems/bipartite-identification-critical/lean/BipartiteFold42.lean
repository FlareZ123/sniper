import Std

namespace Fold42

abbrev Rel (V : Type) := V → V → Prop
abbrev Bag (V : Type) := V → Prop

def Connected {V : Type} (A : Rel V) (S : Bag V) : Prop :=
  (∃ x, S x) ∧ ∀ f : V → Bool,
    (∀ a b, S a → S b → A a b → f a = f b) →
    ∀ a b, S a → S b → f a = f b

structure Model {V I : Type} (A : Rel V) (B : I → Bag V) : Prop where
  conn : ∀ i, Connected A (B i)
  disj : ∀ i j x, B i x → B j x → i = j
  link : ∀ i j, i ≠ j → ∃ a b, B i a ∧ B j b ∧ A a b

-- The quotient uses u as representative and omits v. The extra a ≠ b
-- condition suppresses loops. In a model, exclusion of v is explicit.
def fold {V : Type} (A : Rel V) (u v : V) : Rel V := fun a b =>
  a ≠ v ∧ b ≠ v ∧ a ≠ b ∧
  (A a b ∨ (a = u ∧ A v b) ∨ (b = u ∧ A a v))

theorem fold_symm {V : Type} (A : Rel V)
    (sym : ∀ a b, A a b → A b a) (u v : V) :
    ∀ a b, fold A u v a b → fold A u v b a := by
  intro a b h
  rcases h with ⟨ha,hb,hab,h⟩
  refine ⟨hb,ha,Ne.symm hab,?_⟩
  rcases h with h | ⟨he,h⟩ | ⟨he,h⟩
  · exact Or.inl (sym a b h)
  · exact Or.inr (Or.inr ⟨he,sym v b h⟩)
  · exact Or.inr (Or.inl ⟨he,sym a v h⟩)

theorem fold_original {V : Type} {A : Rel V} {u v a b : V}
    (ha : a ≠ u) (hb : b ≠ u) (h : fold A u v a b) : A a b := by
  rcases h.2.2.2 with h | ⟨he,h⟩ | ⟨he,h⟩
  · exact h
  · exact False.elim (ha he)
  · exact False.elim (hb he)

theorem original_fold {V : Type} {A : Rel V} {u v a b : V}
    (ha : a ≠ v) (hb : b ≠ v) (hab : a ≠ b) (h : A a b) :
    fold A u v a b := ⟨ha,hb,hab,Or.inl h⟩

-- If a connected bag contains w and a different vertex, then w has
-- a neighbor within the bag. No cardinality/finite graph library needed.
theorem internal_neighbor {V : Type} {A : Rel V} {S : Bag V}
    (sym : ∀ a b, A a b → A b a) (hc : Connected A S)
    {w t : V} (hw : S w) (ht : S t) (htw : t ≠ w) :
    ∃ x, S x ∧ A w x := by
  classical
  apply Classical.byContradiction
  intro hn
  let f : V → Bool := fun x => decide (x = w)
  have he : ∀ a b, S a → S b → A a b → f a = f b := by
    intro a b ha hb hab
    by_cases haw : a = w
    · subst a
      exact False.elim (hn ⟨b,hb,hab⟩)
    by_cases hbw : b = w
    · subst b
      exact False.elim (hn ⟨a,ha,sym a w hab⟩)
    simp [f, haw, hbw]
  have h := hc.2 f he w t hw ht
  simp [f, htw] at h

-- All fold edges from the common neighbor go to the representative u
-- or to its sole possible third original neighbor x.
theorem folded_neighbor {V : Type} {A : Rel V} {u v w x y : V}
    (hwu : w ≠ u) (hcap : ∀ y, A w y → y = u ∨ y = v ∨ y = x)
    (h : fold A u v w y) : y = u ∨ y = x := by
  rcases h.2.2.2 with hA | ⟨he,_⟩ | ⟨he,_⟩
  · rcases hcap y hA with he | he | he
    · exact Or.inl he
    · exact False.elim (h.2.1 he)
    · exact Or.inr he
  · exact False.elim (hwu he)
  · exact Or.inl he

-- A connected bag containing w with no u or v can only attach w
-- internally to x. If the clique model has two other bags besides i,i0,
-- this bag cannot be the singleton w.
theorem third_neighbor_in_bag {V I : Type} {A : Rel V} {u v w x : V}
    {B : I → Bag V} (M : Model (fold A u v) B)
    (sym : ∀ a b, A a b → A b a) (hwu : w ≠ u)
    (hcap : ∀ y, A w y → y = u ∨ y = v ∨ y = x)
    {i0 i : I} (hu : B i0 u) (hi : i ≠ i0) (hw : B i w)
    (hfour : ∀ p q : I, p ≠ q → ∃ j l,
      j ≠ p ∧ j ≠ q ∧ l ≠ p ∧ l ≠ q ∧ j ≠ l) :
    B i x ∧ x ≠ w ∧ A w x := by
  classical
  have hnu : ¬ B i u := fun h => hi (M.disj i i0 u h hu)
  have hother : ∃ t, B i t ∧ t ≠ w := by
    apply Classical.byContradiction
    intro hn
    have hall : ∀ t, B i t → t = w := by
      intro t ht
      apply Classical.byContradiction
      intro htw
      exact hn ⟨t,ht,htw⟩
    obtain ⟨j,l,hji,hji0,hli,hli0,hjl⟩ := hfour i i0 hi
    obtain ⟨a,b,ha,hb,hab⟩ := M.link i j (Ne.symm hji)
    obtain ⟨c,d,hc,hd,hcd⟩ := M.link i l (Ne.symm hli)
    have hb' : b = x := by
      have h' : fold A u v w b := (hall a ha) ▸ hab
      have hh := folded_neighbor hwu hcap h'
      rcases hh with he | he
      · exact False.elim (hji0 (M.disj j i0 u (he ▸ hb) hu))
      · exact he
    have hd' : d = x := by
      have h' : fold A u v w d := (hall c hc) ▸ hcd
      have hh := folded_neighbor hwu hcap h'
      rcases hh with he | he
      · exact False.elim (hli0 (M.disj l i0 u (he ▸ hd) hu))
      · exact he
    exact hjl (M.disj j l x (hb' ▸ hb) (hd' ▸ hd))
  obtain ⟨t,ht,htw⟩ := hother
  obtain ⟨y,hy,hwy⟩ := internal_neighbor (fold_symm A sym u v) (M.conn i) hw ht htw
  have hyx : y = x := by
    rcases folded_neighbor hwu hcap hwy with he | he
    · exact False.elim (hnu (he ▸ hy))
    · exact he
  subst y
  exact ⟨hy,Ne.symm hwy.2.2.1,fold_original hwu (fun e => hnu (e ▸ hy)) hwy⟩

-- If w is a common neighbor of u and v, and all its other neighbors
-- lie in {x}, then every quotient clique model with >=4 bags lifts.
theorem lift_model {V I : Type} {A : Rel V} {u v w x : V}
    (sym : ∀ a b, A a b → A b a) (irr : ∀ a, ¬ A a a)
    (hwuA : A w u) (hwvA : A w v)
    (hcap : ∀ y, A w y → y = u ∨ y = v ∨ y = x)
    (B : I → Bag V) (M : Model (fold A u v) B)
    (hnv : ∀ i, ¬ B i v)
    (hfour : ∀ p q : I, p ≠ q → ∃ j l,
      j ≠ p ∧ j ≠ q ∧ l ≠ p ∧ l ≠ q ∧ j ≠ l) :
    ∃ B' : I → Bag V, Model A B' := by
  classical
  have hwu : w ≠ u := fun h => irr w (h ▸ hwuA)
  have hwv : w ≠ v := fun h => irr w (h ▸ hwvA)
  by_cases hex : ∃ i0, B i0 u
  · obtain ⟨i0,hu⟩ := hex
    let C : I → Bag V := fun i y =>
      if i = i0 then B i y ∨ y = v ∨ y = w else B i y ∧ y ≠ w
    have C0 : ∀ y, C i0 y ↔ B i0 y ∨ y = v ∨ y = w := by intro y; simp [C]
    have C1 : ∀ i, i ≠ i0 → ∀ y, C i y ↔ B i y ∧ y ≠ w := by
      intro i hi y; simp [C,hi]
    have hnu : ∀ i, i ≠ i0 → ¬ B i u := fun i hi h => hi (M.disj i i0 u h hu)
    have hthird : ∀ i, i ≠ i0 → B i w → B i x ∧ x ≠ w ∧ A w x :=
      fun i hi hw => third_neighbor_in_bag M sym hwu hcap hu hi hw hfour
    have hCu : C i0 u := (C0 u).2 (Or.inl hu)
    have hCv : C i0 v := (C0 v).2 (Or.inr (Or.inl rfl))
    have hCw : C i0 w := (C0 w).2 (Or.inr (Or.inr rfl))
    refine ⟨C,⟨?_,?_,?_⟩⟩
    · intro i
      by_cases hi : i = i0
      · subst i
        refine ⟨⟨u,hCu⟩,?_⟩
        intro f hf a b ha hb
        have h1 : f w = f u := hf w u hCw hCu hwuA
        have h2 : f w = f v := hf w v hCw hCv hwvA
        have hg : ∀ p q, B i0 p → B i0 q → fold A u v p q → f p = f q := by
          intro p q hp hq hpq
          have hCp := (C0 p).2 (Or.inl hp)
          have hCq := (C0 q).2 (Or.inl hq)
          rcases hpq.2.2.2 with hA | ⟨he,hA⟩ | ⟨he,hA⟩
          · exact hf p q hCp hCq hA
          · have hh := hf v q hCv hCq hA
            subst p
            exact h1.symm.trans (h2.trans hh)
          · have hh := hf p v hCp hCv hA
            subst q
            exact hh.trans (h2.symm.trans h1)
        have hall : ∀ y, C i0 y → f y = f u := by
          intro y hy
          rcases (C0 y).1 hy with hy | he | he
          · exact (M.conn i0).2 f hg y u hy hu
          · subst y; exact h2.symm.trans h1
          · subst y; exact h1
        exact (hall a ha).trans (hall b hb).symm
      · by_cases hw : B i w
        · obtain ⟨hx,hxw,hwx⟩ := hthird i hi hw
          refine ⟨⟨x,(C1 i hi x).2 ⟨hx,hxw⟩⟩,?_⟩
          intro f hf a b ha hb
          let f' : V → Bool := fun y => if y = w then f x else f y
          have fg : ∀ p q, B i p → B i q → fold A u v p q → f' p = f' q := by
            intro p q hp hq hpq
            have hA := fold_original (u := u) (v := v) (fun e => hnu i hi (e ▸ hp)) (fun e => hnu i hi (e ▸ hq)) hpq
            by_cases hpw : p = w
            · subst p
              have hqx : q = x := by
                rcases hcap q hA with he | he | he
                · exact False.elim (hnu i hi (he ▸ hq))
                · exact False.elim (hnv i (he ▸ hq))
                · exact he
              subst q
              simp [f']
            by_cases hqw : q = w
            · subst q
              have hpx : p = x := by
                rcases hcap p (sym p w hA) with he | he | he
                · exact False.elim (hnu i hi (he ▸ hp))
                · exact False.elim (hnv i (he ▸ hp))
                · exact he
              subst p
              simp [f']
            have hh := hf p q ((C1 i hi p).2 ⟨hp,hpw⟩) ((C1 i hi q).2 ⟨hq,hqw⟩) hA
            simpa [f',hpw,hqw] using hh
          have ha' := (C1 i hi a).1 ha
          have hb' := (C1 i hi b).1 hb
          have hh := (M.conn i).2 f' fg a b ha'.1 hb'.1
          simpa [f',ha'.2,hb'.2] using hh
        · obtain ⟨t,ht⟩ := (M.conn i).1
          refine ⟨⟨t,(C1 i hi t).2 ⟨ht,fun e => hw (e ▸ ht)⟩⟩,?_⟩
          intro f hf a b ha hb
          apply (M.conn i).2 f ?_ a b ((C1 i hi a).1 ha).1 ((C1 i hi b).1 hb).1
          intro p q hp hq hpq
          exact hf p q ((C1 i hi p).2 ⟨hp,fun e => hw (e ▸ hp)⟩)
            ((C1 i hi q).2 ⟨hq,fun e => hw (e ▸ hq)⟩)
            (fold_original (u := u) (v := v) (fun e => hnu i hi (e ▸ hp)) (fun e => hnu i hi (e ▸ hq)) hpq)
    · intro i j y hy hz
      by_cases hi : i = i0
      · subst i
        by_cases hj : j = i0
        · exact hj.symm
        have hz' := (C1 j hj y).1 hz
        rcases (C0 y).1 hy with h | e | e
        · exact M.disj i0 j y h hz'.1
        · exact False.elim (hnv j (e ▸ hz'.1))
        · exact False.elim (hz'.2 e)
      · by_cases hj : j = i0
        · subst j
          have hy' := (C1 i hi y).1 hy
          rcases (C0 y).1 hz with h | e | e
          · exact M.disj i i0 y hy'.1 h
          · exact False.elim (hnv i (e ▸ hy'.1))
          · exact False.elim (hy'.2 e)
        · exact M.disj i j y ((C1 i hi y).1 hy).1 ((C1 j hj y).1 hz).1
    · have hlink0 : ∀ j, j ≠ i0 → ∃ a b, C i0 a ∧ C j b ∧ A a b := by
        intro j hj
        obtain ⟨a,b,ha,hb,hab⟩ := M.link i0 j (Ne.symm hj)
        by_cases hbw : b = w
        · subst b
          obtain ⟨hx,hxw,hwx⟩ := hthird j hj hb
          exact ⟨w,x,hCw,(C1 j hj x).2 ⟨hx,hxw⟩,hwx⟩
        · have hb' := (C1 j hj b).2 ⟨hb,hbw⟩
          rcases hab.2.2.2 with hA | ⟨he,hA⟩ | ⟨he,hA⟩
          · exact ⟨a,b,(C0 a).2 (Or.inl ha),hb',hA⟩
          · exact ⟨v,b,hCv,hb',hA⟩
          · exact False.elim (hnu j hj (he ▸ hb))
      intro i j hij
      by_cases hi : i = i0
      · subst i; exact hlink0 j (Ne.symm hij)
      · by_cases hj : j = i0
        · subst j
          obtain ⟨a,b,ha,hb,hab⟩ := hlink0 i hi
          exact ⟨b,a,hb,ha,sym a b hab⟩
        · obtain ⟨a,b,ha,hb,hab⟩ := M.link i j hij
          have hA := fold_original (u := u) (v := v) (fun e => hnu i hi (e ▸ ha)) (fun e => hnu j hj (e ▸ hb)) hab
          have haw : a ≠ w := by
            intro he; subst a
            obtain ⟨hx,_,_⟩ := hthird i hi ha
            rcases hcap b hA with e | e | e
            · exact hnu j hj (e ▸ hb)
            · exact hnv j (e ▸ hb)
            · exact hij (M.disj i j x hx (e ▸ hb))
          have hbw : b ≠ w := by
            intro he; subst b
            obtain ⟨hx,_,_⟩ := hthird j hj hb
            rcases hcap a (sym a w hA) with e | e | e
            · exact hnu i hi (e ▸ ha)
            · exact hnv i (e ▸ ha)
            · exact hij (M.disj i j x (e ▸ ha) hx)
          exact ⟨a,b,(C1 i hi a).2 ⟨ha,haw⟩,(C1 j hj b).2 ⟨hb,hbw⟩,hA⟩
  · have hnu : ∀ i, ¬ B i u := fun i h => hex ⟨i,h⟩
    refine ⟨B,⟨?_,M.disj,?_⟩⟩
    · intro i
      refine ⟨(M.conn i).1,?_⟩
      intro f hf a b ha hb
      apply (M.conn i).2 f ?_ a b ha hb
      intro p q hp hq hpq
      exact hf p q hp hq (fold_original (u := u) (v := v) (fun e => hnu i (e ▸ hp)) (fun e => hnu i (e ▸ hq)) hpq)
    · intro i j hij
      obtain ⟨a,b,ha,hb,hab⟩ := M.link i j hij
      exact ⟨a,b,ha,hb,fold_original (u := u) (v := v) (fun e => hnu i (e ▸ ha)) (fun e => hnu j (e ▸ hb)) hab⟩

-- Standard indexed form: the abstract index hypothesis holds for Fin k, k >= 4.
theorem four_fin (k : Nat) (hk : 4 ≤ k) (p q : Fin k) (_hpq : p ≠ q) :
    ∃ j l : Fin k, j ≠ p ∧ j ≠ q ∧ l ≠ p ∧ l ≠ q ∧ j ≠ l := by
  have h01 : 0 < k := by omega
  have h12 : 1 < k := by omega
  have h23 : 2 < k := by omega
  have h34 : 3 < k := by omega
  let j : Fin k := if p.val ≠ 0 ∧ q.val ≠ 0 then ⟨0,h01⟩
    else if p.val ≠ 1 ∧ q.val ≠ 1 then ⟨1,h12⟩ else ⟨2,h23⟩
  have hjp : j.val ≠ p.val := by
    dsimp [j]; split <;> rename_i h
    · simpa using Ne.symm h.1
    · split <;> rename_i h'
      · simpa using Ne.symm h'.1
      · simp at *; omega
  have hjq : j.val ≠ q.val := by
    dsimp [j]; split <;> rename_i h
    · simpa using Ne.symm h.2
    · split <;> rename_i h'
      · simpa using Ne.symm h'.2
      · simp at *; omega
  let l : Fin k := if p.val ≠ 0 ∧ q.val ≠ 0 ∧ j.val ≠ 0 then ⟨0,h01⟩
    else if p.val ≠ 1 ∧ q.val ≠ 1 ∧ j.val ≠ 1 then ⟨1,h12⟩
    else if p.val ≠ 2 ∧ q.val ≠ 2 ∧ j.val ≠ 2 then ⟨2,h23⟩ else ⟨3,h34⟩
  have hl : l.val ≠ p.val ∧ l.val ≠ q.val ∧ l.val ≠ j.val := by
    dsimp [l]
    split <;> rename_i h
    · simp only; exact ⟨Ne.symm h.1,Ne.symm h.2.1,Ne.symm h.2.2⟩
    · split <;> rename_i h'
      · simp only; exact ⟨Ne.symm h'.1,Ne.symm h'.2.1,Ne.symm h'.2.2⟩
      · split <;> rename_i h''
        · simp only; exact ⟨Ne.symm h''.1,Ne.symm h''.2.1,Ne.symm h''.2.2⟩
        · simp at *; omega
  exact ⟨j,l,fun h => hjp (congrArg Fin.val h),fun h => hjq (congrArg Fin.val h),
    fun h => hl.1 (congrArg Fin.val h),fun h => hl.2.1 (congrArg Fin.val h),
    fun h => hl.2.2 (congrArg Fin.val h.symm)⟩

theorem lift_clique {V : Type} {A : Rel V} {u v w x : V}
    (sym : ∀ a b, A a b → A b a) (irr : ∀ a, ¬ A a a)
    (hwu : A w u) (hwv : A w v)
    (hcap : ∀ y, A w y → y = u ∨ y = v ∨ y = x)
    (k : Nat) (hk : 4 ≤ k)
    (B : Fin k → Bag V) (M : Model (fold A u v) B) (hnv : ∀ i, ¬ B i v) :
    ∃ B' : Fin k → Bag V, Model A B' :=
  lift_model sym irr hwu hwv hcap B M hnv (four_fin k hk)

#print axioms lift_model
#print axioms lift_clique

end Fold42
