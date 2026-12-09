import Std

/-! Exact schedule semantics for a nontrivial connected lexicographic base.
The product distance formula is the graph shortest-path formula: between
fibers use the base distance; inside one fiber use 0,1,2.  The kernel proves the shortest-walk formula from adjacency and the
existence of a base neighbor, the actual propagation semantics, and
schedule and terminal-witness transfer. -/
set_option linter.unusedSectionVars false

namespace FixedBaseSpectrum

variable {G H K : Type} [DecidableEq G] [DecidableEq H] [DecidableEq K]

def lexDist (d : G → G → Nat) (adj : H → H → Bool) (x y : G × H) : Nat :=
  if x.1 = y.1 then
    if x.2 = y.2 then 0 else if adj x.2 y.2 then 1 else 2
  else d x.1 y.1

def Legal {A : Type} (d : A → A → Nat) (s : Nat → A) (e : Nat) : Prop :=
  ∀ i j, i < j → j < e → j + 1 ≤ i + d (s i) (s j)

def Witness {A : Type} (d : A → A → Nat) (s : Nat → A) (e : Nat) (w : A) : Prop :=
  ∀ i, i < e → e ≤ i + d (s i) w

def Manual {A : Type} (d : A → A → Nat) (e : Nat) : Prop :=
  ∃ s : Nat → A, Legal d s e

def Tail {A : Type} (d : A → A → Nat) (e : Nat) : Prop :=
  0 < e ∧ ∃ s : Nat → A, Legal d s e ∧ ∃ w, Witness d s e w

def ManualMax {A : Type} (d : A → A → Nat) (m : Nat) : Prop :=
  Manual d m ∧ ∀ e, Manual d e → e ≤ m

def Rounds {A : Type} (d : A → A → Nat) (c : Nat) : Prop :=
  Manual d c ∨ ∃ e, e + 1 = c ∧ Tail d e

def CoolingMax {A : Type} (d : A → A → Nat) (c : Nat) : Prop :=
  Rounds d c ∧ ∀ r, Rounds d r → r ≤ c

theorem coolingMax_unique {A : Type} {d : A → A → Nat} {a b : Nat}
    (ha : CoolingMax d a) (hb : CoolingMax d b) : a = b :=
  Nat.le_antisymm (hb.2 a ha.1) (ha.2 b hb.1)

theorem cooling_cases {A : Type} {d : A → A → Nat} {m c : Nat}
    (hm : ManualMax d m) (hc : CoolingMax d c) : c = m ∨ c = m+1 := by
  have low := hc.2 m (Or.inl hm.1)
  have high : c ≤ m+1 := by
    rcases hc.1 with h | ⟨e, he, ht⟩
    · have h' := hm.2 c h; omega
    · obtain ⟨_, s, hs, w, hw⟩ := ht
      have h' := hm.2 e ⟨s,hs⟩; omega
  omega

theorem cooling_of_tail {A : Type} {d : A → A → Nat} {m : Nat}
    (hm : ManualMax d m) (ht : Tail d m) : CoolingMax d (m+1) := by
  constructor
  · exact Or.inr ⟨m, rfl, ht⟩
  · intro r hr
    rcases hr with h | ⟨e,he,h⟩
    · have := hm.2 r h; omega
    · obtain ⟨_,s,hs,w,hw⟩ := h
      have := hm.2 e ⟨s,hs⟩; omega

theorem cooling_succ_iff_tail {A : Type} {d : A → A → Nat} {m : Nat}
    (hm : ManualMax d m) : CoolingMax d (m+1) ↔ Tail d m := by
  constructor
  · intro hc
    rcases hc.1 with h | ⟨e,he,ht⟩
    · have := hm.2 (m+1) h; omega
    · have : e=m := by omega
      subst e; exact ht
  · exact cooling_of_tail hm

variable {d : G → G → Nat} {adj : H → H → Bool} {adj' : K → K → Bool}

theorem same_le_two {x y : G×H} (h : x.1=y.1) : lexDist d adj x y ≤ 2 := by
  unfold lexDist
  simp only [h, ↓reduceIte]
  split <;> try omega
  split <;> omega

theorem different_distance {x y : G×H} (h : x.1≠y.1) :
    lexDist d adj x y = d x.1 y.1 := by simp [lexDist,h]

theorem same_distance_two {x y : G×H} (h : x.1=y.1)
    (ht : 2 ≤ lexDist d adj x y) : x.2≠y.2 ∧ adj x.2 y.2=false := by
  by_cases he : x.2=y.2
  · simp [lexDist,h,he] at ht
  · by_cases ha : adj x.2 y.2 = true
    · simp [lexDist,h,he,ha] at ht
    · exact ⟨he, Bool.eq_false_iff.mpr ha⟩

theorem repeated_pair {s : Nat→G×H} {e i j : Nat}
    (hs : Legal (lexDist d adj) s e) (hij : i<j) (hje : j<e)
    (hb : (s i).1=(s j).1) : j=i+1 ∧ (s i).2≠(s j).2 ∧ adj (s i).2 (s j).2=false := by
  have hd := hs i j hij hje
  have hu := same_le_two (d:=d) (adj:=adj) hb
  have h2 : 2 ≤ lexDist d adj (s i) (s j) := by omega
  exact ⟨by omega,same_distance_two hb h2⟩

def second {A B : Type} [DecidableEq A] (s : Nat→A×B) (i : Nat) : Prop :=
  0<i ∧ (s (i-1)).1=(s i).1

instance {A B : Type} [DecidableEq A] (s : Nat→A×B) (i : Nat) : Decidable (second s i) :=
  inferInstanceAs (Decidable (0<i ∧ (s (i-1)).1=(s i).1))

def recolor (s : Nat→G×H) (p q : K) (i : Nat) : G×K :=
  ((s i).1, if second s i then q else p)

@[simp] theorem recolor_base (s : Nat→G×H) (p q : K) (i : Nat) :
    (recolor s p q i).1 = (s i).1 := rfl

theorem repeat_first_not_second {s : Nat→G×H} {e i j : Nat}
    (hs : Legal (lexDist d adj) s e) (hij : i<j) (hje : j<e)
    (hb : (s i).1=(s j).1) : ¬ second s i := by
  intro h
  obtain ⟨hi,hprev⟩ := h
  have hp : (s (i-1)).1=(s j).1 := hprev.trans hb
  have hg := (repeated_pair hs (by omega : i-1<j) hje hp).1
  omega

theorem repeat_second {s : Nat→G×H} {e i j : Nat}
    (hs : Legal (lexDist d adj) s e) (hij : i<j) (hje : j<e)
    (hb : (s i).1=(s j).1) : second s j := by
  have hj := (repeated_pair hs hij hje hb).1
  unfold second
  constructor
  · omega
  · have hprev : j-1=i := by omega
    rwa [hprev]

theorem transfer_legal {s : Nat→G×H} {e : Nat} {p q : K}
    (hpq : p≠q) (hna : adj' p q=false)
    (hs : Legal (lexDist d adj) s e) : Legal (lexDist d adj') (recolor s p q) e := by
  intro i j hij hje
  by_cases hb : (s i).1=(s j).1
  · have hj := (repeated_pair hs hij hje hb).1
    have hi0 := repeat_first_not_second hs hij hje hb
    have hj1 := repeat_second hs hij hje hb
    simp [recolor, hi0, hj1, lexDist, hb, hpq, hna]
    omega
  · simpa [lexDist,recolor,hb] using hs i j hij hje

theorem transfer_manual {p q : K} (hpq : p≠q) (hna : adj' p q=false) {e : Nat}
    (hm : Manual (lexDist d adj) e) : Manual (lexDist d adj') e := by
  obtain ⟨s,hs⟩ := hm
  exact ⟨recolor s p q,transfer_legal hpq hna hs⟩

theorem manual_noncomplete_iff {p q : H} {p' q' : K}
    (hpq : p≠q) (hna : adj p q=false) (hpq' : p'≠q') (hna' : adj' p' q'=false)
    {e : Nat} : Manual (lexDist d adj) e ↔ Manual (lexDist d adj') e :=
  ⟨transfer_manual hpq' hna',transfer_manual hpq hna⟩

theorem manual_max_noncomplete {p q : H} {p' q' : K}
    (hpq : p≠q) (hna : adj p q=false) (hpq' : p'≠q') (hna' : adj' p' q'=false)
    {m : Nat} (hm : ManualMax (lexDist d adj) m) : ManualMax (lexDist d adj') m := by
  constructor
  · exact (manual_noncomplete_iff hpq hna hpq' hna').mp hm.1
  · intro e he
    exact hm.2 e ((manual_noncomplete_iff hpq hna hpq' hna').mpr he)


theorem tail_single {s : Nat→G×H} {e : Nat} {p q : K}
    (hpq : p≠q) (hna : adj' p q=false) (he : 0<e)
    (hs : Legal (lexDist d adj) s e) (hS : ¬ second s (e-1)) :
    Tail (lexDist d adj') e := by
  refine ⟨he,recolor s p q,transfer_legal hpq hna hs,((s (e-1)).1,q),?_⟩
  intro i hi
  by_cases hl : i=e-1
  · subst i
    simp [recolor,hS,lexDist,hpq,hna]
    omega
  · have hlt : i<e-1 := by omega
    have hb : (s i).1≠(s (e-1)).1 := by
      intro h
      exact hS (repeat_second hs hlt (by omega) h)
    have h := hs i (e-1) hlt (by omega)
    simpa [lexDist,recolor,hb,Nat.sub_add_cancel (by omega : 1≤e)] using h

theorem tail_rich {s : Nat→G×H} {e : Nat} {p q r : K}
    (hpq : p≠q) (hpr : p≠r) (hqr : q≠r)
    (hnq : adj' p q=false) (hnr : adj' p r=false)
    (he : 0<e) (hs : Legal (lexDist d adj) s e) : Tail (lexDist d adj') e := by
  by_cases hd : second s (e-1)
  · have he2 : 2≤e := by have := hd.1; omega
    have hb : (s (e-2)).1=(s (e-1)).1 := by
      have h := hd.2
      have hx : e-1-1=e-2 := by omega
      rwa [hx] at h
    have hfirst : ¬ second s (e-2) := repeat_first_not_second hs (by omega) (by omega) hb
    refine ⟨he,recolor s p q,transfer_legal hpq hnq hs,((s (e-1)).1,r),?_⟩
    intro i hi
    by_cases hlast : i=e-1
    · subst i
      simp only [recolor,hd,↓reduceIte,lexDist,hqr]
      split <;> omega
    · by_cases hf : i=e-2
      · subst i
        simp [recolor,hfirst,lexDist,hb,hpr,hnr]
        omega
      · have hb' : (s i).1≠(s (e-1)).1 := by
          intro h
          have hj := (repeated_pair hs (by omega : i<e-1) (by omega) h).1
          omega
        have h := hs i (e-1) (by omega) (by omega)
        simpa [lexDist,recolor,hb',Nat.sub_add_cancel (by omega : 1≤e)] using h
  · exact tail_single hpq hnq he hs hd

def Matching (adj : H→H→Bool) : Prop :=
  ∀ p q r, p≠q → p≠r → adj p q=false → adj p r=false → q=r

theorem tail_matching_transfer {p q : K} (hpq : p≠q) (hna : adj' p q=false)
    (hmatch : Matching adj) {e : Nat} (ht : Tail (lexDist d adj) e) :
    Tail (lexDist d adj') e := by
  obtain ⟨he,s,hs,w,hw⟩ := ht
  by_cases hd : second s (e-1)
  · have he2 : 2≤e := by have := hd.1; omega
    have hbase : (s (e-2)).1=(s (e-1)).1 := by
      have h := hd.2
      have hx : e-1-1=e-2 := by omega
      rwa [hx] at h
    have hnotlast : (s (e-1)).1≠w.1 := by
      intro hb
      have hb' := hbase.trans hb
      have hx := hw (e-2) (by omega)
      have h2 : 2≤lexDist d adj (s (e-2)) w := by omega
      have ⟨hn1,hn2⟩ := same_distance_two hb' h2
      have ⟨_,hneq,hna0⟩ := repeated_pair hs (by omega : e-2<e-1) (by omega) hbase
      have hsame := hmatch (s (e-2)).2 (s (e-1)).2 w.2 hneq hn1 hna0 hn2
      have hy := hw (e-1) (by omega)
      simp [lexDist,hb,hsame] at hy
      omega
    have hnotall : ∀ i, i<e → (s i).1≠w.1 := by
      intro i hi hb
      by_cases hl : i=e-1
      · subst i; exact hnotlast hb
      · by_cases hf : i=e-2
        · subst i; exact hnotlast (hbase.symm.trans hb)
        · have hu := same_le_two (d:=d) (adj:=adj) hb
          have h := hw i hi
          omega
    refine ⟨he,recolor s p q,transfer_legal hpq hna hs,(w.1,p),?_⟩
    intro i hi
    have hb := hnotall i hi
    simpa [lexDist,recolor,hb] using hw i hi
  · exact tail_single hpq hna he hs hd

theorem tail_matching_iff {p q : H} {p' q' : K}
    (hpq : p≠q) (hna : adj p q=false) (hpq' : p'≠q') (hna' : adj' p' q'=false)
    (hm : Matching adj) (hm' : Matching adj') {e : Nat} :
    Tail (lexDist d adj) e ↔ Tail (lexDist d adj') e :=
  ⟨tail_matching_transfer hpq' hna' hm,tail_matching_transfer hpq hna hm'⟩

def Clique (adj : H→H→Bool) : Prop := ∀ p q, p≠q → adj p q=true

theorem project_clique {s : Nat→G×H} {e : Nat}
    (hC : Clique adj) (hs : Legal (lexDist d adj) s e) :
    Legal d (fun i => (s i).1) e := by
  intro i j hij hje
  have hb : (s i).1≠(s j).1 := by
    intro h
    have ⟨_,hn,hna⟩ := repeated_pair hs hij hje h
    have ha := hC (s i).2 (s j).2 hn
    rw [ha] at hna
    contradiction
  simpa [lexDist,hb] using hs i j hij hje

theorem lift_base (hdiag : ∀ x, d x x=0) {s : Nat→G} {e : Nat} (p : H)
    (hs : Legal d s e) : Legal (lexDist d adj) (fun i => (s i,p)) e := by
  intro i j hij hje
  have hb : s i≠s j := by
    intro h
    have hx := hs i j hij hje
    rw [← h,hdiag] at hx
    omega
  simpa [lexDist,hb] using hs i j hij hje

theorem manual_clique_iff (hdiag : ∀ x, d x x=0) (p : H)
    (hC : Clique adj) {e : Nat} : Manual (lexDist d adj) e ↔ Manual d e := by
  constructor
  · rintro ⟨s,hs⟩
    exact ⟨fun i => (s i).1,project_clique hC hs⟩
  · rintro ⟨s,hs⟩
    exact ⟨fun i => (s i,p),lift_base hdiag p hs⟩

theorem manual_max_clique (hdiag : ∀ x, d x x=0) (p : H)
    (hC : Clique adj) {m : Nat} (hm : ManualMax d m) : ManualMax (lexDist d adj) m := by
  constructor
  · exact (manual_clique_iff hdiag p hC).mpr hm.1
  · intro e he
    exact hm.2 e ((manual_clique_iff hdiag p hC).mp he)

theorem clique_tail (hdiag : ∀ x, d x x=0) {p q : H} (hpq : p≠q)
    {e : Nat} (he : 0<e) (hm : Manual d e) : Tail (lexDist d adj) e := by
  obtain ⟨s,hs⟩ := hm
  refine ⟨he,fun i => (s i,p),lift_base hdiag p hs,(s (e-1),q),?_⟩
  intro i hi
  by_cases hl : i=e-1
  · subst i
    simp [lexDist,hpq]
    split <;> omega
  · have h := hs i (e-1) (by omega) (by omega)
    have hb : s i≠s (e-1) := by
      intro heq
      rw [← heq,hdiag] at h
      omega
    simpa [lexDist,hb,Nat.sub_add_cancel (by omega : 1≤e)] using h

theorem singleton_dist (hdiag : ∀ x, d x x=0) (hS : ∀ p q : H,p=q) (x y : G×H) :
    lexDist d adj x y = d x.1 y.1 := by
  by_cases hb : x.1=y.1
  · simp [lexDist,hb,hS x.2 y.2,hdiag]
  · simp [lexDist,hb]

theorem singleton_manual_iff (hdiag : ∀ x,d x x=0) (p : H) (hS : ∀ p q : H,p=q) {e : Nat} :
    Manual (lexDist d adj) e ↔ Manual d e := by
  constructor
  · rintro ⟨s,hs⟩
    refine ⟨fun i => (s i).1,?_⟩
    intro i j hij hje
    simpa only [singleton_dist hdiag hS] using hs i j hij hje
  · rintro ⟨s,hs⟩
    exact ⟨fun i => (s i,p),lift_base hdiag p hs⟩

theorem singleton_tail_iff (hdiag : ∀ x,d x x=0) (p : H) (hS : ∀ p q : H,p=q) {e : Nat} :
    Tail (lexDist d adj) e ↔ Tail d e := by
  constructor
  · rintro ⟨he,s,hs,w,hw⟩
    refine ⟨he,fun i => (s i).1,?_,w.1,?_⟩
    · intro i j hij hje
      simpa only [singleton_dist hdiag hS] using hs i j hij hje
    · intro i hi
      simpa only [singleton_dist hdiag hS] using hw i hi
  · rintro ⟨he,s,hs,w,hw⟩
    refine ⟨he,fun i => (s i,p),lift_base hdiag p hs,(w,p),?_⟩
    intro i hi
    simpa only [singleton_dist hdiag hS] using hw i hi

theorem singleton_cooling_iff (hdiag : ∀ x,d x x=0) (p : H) (hS : ∀ p q : H,p=q) {n : Nat} :
    CoolingMax (lexDist d adj) n ↔ CoolingMax d n := by
  have hround : ∀ r, Rounds (lexDist d adj) r ↔ Rounds d r := by
    intro r
    simp only [Rounds,singleton_manual_iff hdiag p hS,singleton_tail_iff hdiag p hS]
  simp only [CoolingMax,hround]

def emptyAdj : Bool→Bool→Bool := fun _ _ => false

theorem fixed_base_four_values (hdiag : ∀ x,d x x=0) (p : H)
    {m n M c : Nat} (hm : ManualMax d m) (hmpos : 0<m) (hn : CoolingMax d n)
    (hM : ManualMax (lexDist d emptyAdj) M) (hc : CoolingMax (lexDist d adj) c) :
    c=n ∨ c=m+1 ∨ c=M ∨ c=M+1 := by
  classical
  by_cases hS : ∀ x y : H, x=y
  · exact Or.inl (coolingMax_unique ((singleton_cooling_iff hdiag p hS).mp hc) hn)
  · by_cases hC : Clique adj
    · have hdiff : ∃ x y : H,x≠y := by
        by_cases h : ∃ x y : H,x≠y
        · exact h
        · exfalso
          apply hS
          intro x y
          by_cases hxy : x=y
          · exact hxy
          · exact False.elim (h ⟨x,y,hxy⟩)
      obtain ⟨x,y,hxy⟩ := hdiff
      have hmax := manual_max_clique hdiag p hC hm
      have ht := clique_tail (adj:=adj) hdiag hxy hmpos hm.1
      exact Or.inr (Or.inl (coolingMax_unique hc (cooling_of_tail hmax ht)))
    · have hnon : ∃ x y : H,x≠y ∧ adj x y=false := by
        by_cases h : ∃ x y : H,x≠y ∧ adj x y=false
        · exact h
        · exfalso
          apply hC
          intro x y hxy
          by_cases ha : adj x y=true
          · exact ha
          · exact False.elim (h ⟨x,y,hxy,Bool.eq_false_iff.mpr ha⟩)
      obtain ⟨x,y,hxy,hna⟩ := hnon
      have hmax := manual_max_noncomplete (d:=d) (adj:=emptyAdj) (adj':=adj)
        (p:=false) (q:=true) (p':=x) (q':=y) (by decide) rfl hxy hna hM
      exact Or.inr (Or.inr (cooling_cases hmax hc))

-- If the richer inner graph has a vertex with two distinct nonneighbors,
-- the largest manual length has a terminal witness, so the value is M+1.
theorem rich_cooling {p q r : H} (hpq : p≠q) (hpr : p≠r) (hqr : q≠r)
    (hnq : adj p q=false) (hnr : adj p r=false)
    {M : Nat} (hM : ManualMax (lexDist d emptyAdj) M) (hpos : 0<M) :
    CoolingMax (lexDist d adj) (M+1) := by
  have hmax := manual_max_noncomplete (d:=d) (adj:=emptyAdj) (adj':=adj)
    (p:=false) (q:=true) (p':=p) (q':=q) (by decide) rfl hpq hnq hM
  obtain ⟨s,hs⟩ := hM.1
  exact cooling_of_tail hmax (tail_rich hpq hpr hqr hnq hnr hpos hs)


/-! Graph distance and propagation semantics: explicit shortest-walk model. -/
section GraphSemantics

inductive Walk {A : Type} (Adj : A→A→Prop) : A→A→Nat→Prop where
  | nil (x : A) : Walk Adj x x 0
  | snoc {x y z : A} {n : Nat} : Walk Adj x y n → Adj y z → Walk Adj x z (n+1)

def IsShortest {A : Type} (Adj : A→A→Prop) (d : A→A→Nat) : Prop :=
  (∀ x y, Walk Adj x y (d x y)) ∧ (∀ x y n, Walk Adj x y n → d x y≤n)

theorem walk_zero {A : Type} {Adj : A→A→Prop} {x y : A} (h : Walk Adj x y 0) : x=y := by
  cases h
  rfl

theorem walk_one {A : Type} {Adj : A→A→Prop} {x y : A} (h : Walk Adj x y 1) : Adj x y := by
  cases h with
  | snoc h0 h1 =>
    cases h0
    exact h1

def prodAdj (baseAdj : G→G→Prop) (inner : H→H→Bool) (x y : G×H) : Prop :=
  baseAdj x.1 y.1 ∨ (x.1=y.1 ∧ inner x.2 y.2=true ∧ x.2≠y.2)

theorem project_walk {baseAdj : G→G→Prop} {inner : H→H→Bool} {x y : G×H} {n : Nat}
    (w : Walk (prodAdj baseAdj inner) x y n) :
    ∃ k, k≤n ∧ Walk baseAdj x.1 y.1 k := by
  induction w with
  | nil => exact ⟨0,by omega,Walk.nil _⟩
  | @snoc y z n w h ih =>
    obtain ⟨k,hk,hwalk⟩ := ih
    rcases h with hb | ⟨heq,_,_⟩
    · exact ⟨k+1,by omega,Walk.snoc hwalk hb⟩
    · exact ⟨k,by omega,heq ▸ hwalk⟩

theorem lift_walk {baseAdj : G→G→Prop} {inner : H→H→Bool} {a b : G} {n : Nat}
    (w : Walk baseAdj a b n) (p : H) : Walk (prodAdj baseAdj inner) (a,p) (b,p) n := by
  induction w with
  | nil => exact Walk.nil _
  | snoc w h ih => exact Walk.snoc ih (Or.inl h)

theorem lift_positive_walk {baseAdj : G→G→Prop} {inner : H→H→Bool} {a b : G} {n : Nat}
    (w : Walk baseAdj a b n) (hn : 0<n) (p q : H) :
    Walk (prodAdj baseAdj inner) (a,p) (b,q) n := by
  cases w with
  | nil => omega
  | snoc w h => exact Walk.snoc (lift_walk w p) (Or.inl h)

theorem graph_lex_distance {baseAdj : G→G→Prop} {inner : H→H→Bool}
    (hbase : IsShortest baseAdj d) (hloop : ∀ a, ¬ baseAdj a a)
    (hsym : ∀ a b, baseAdj a b → baseAdj b a)
    (hneighbor : ∀ a, ∃ b, baseAdj a b) : IsShortest (prodAdj baseAdj inner) (lexDist d inner) := by
  constructor
  · intro x y
    by_cases hb : x.1=y.1
    · by_cases hh : x.2=y.2
      · have heq : x=y := Prod.ext hb hh
        subst y
        simpa [lexDist] using (Walk.nil (Adj:=prodAdj baseAdj inner) x)
      · by_cases ha : inner x.2 y.2=true
        · have e : prodAdj baseAdj inner x y := Or.inr ⟨hb,ha,hh⟩
          simpa [lexDist,hb,hh,ha] using (Walk.snoc (Walk.nil x) e)
        · obtain ⟨z,hz⟩ := hneighbor x.1
          have e1 : prodAdj baseAdj inner x (z,x.2) := Or.inl hz
          have e2 : prodAdj baseAdj inner (z,x.2) y := Or.inl (hb ▸ hsym x.1 z hz)
          simpa [lexDist,hb,hh,ha] using (Walk.snoc (Walk.snoc (Walk.nil x) e1) e2)
    · have hpos : 0<d x.1 y.1 := by
        by_cases hz : d x.1 y.1=0
        · have h := hbase.1 x.1 y.1
          rw [hz] at h
          exact False.elim (hb (walk_zero h))
        · omega
      have hw := lift_positive_walk (inner:=inner) (hbase.1 x.1 y.1) hpos x.2 y.2
      simpa [lexDist,hb] using hw
  · intro x y n hw
    by_cases hb : x.1=y.1
    · by_cases hh : x.2=y.2
      · simp [lexDist,hb,hh]
      · by_cases ha : inner x.2 y.2=true
        · have hn : n≠0 := by
            intro hz
            subst n
            exact hh (congrArg Prod.snd (walk_zero hw))
          simp [lexDist,hb,hh,ha]
          omega
        · have h0 : n≠0 := by
            intro hz
            subst n
            exact hh (congrArg Prod.snd (walk_zero hw))
          have h1 : n≠1 := by
            intro hz
            subst n
            rcases walk_one hw with h | ⟨_,h,_⟩
            · exact hloop x.1 (hb.symm ▸ h)
            · exact ha h
          simp [lexDist,hb,hh,ha]
          omega
    · obtain ⟨k,hk,hwalk⟩ := project_walk hw
      have h := hbase.2 x.1 y.1 k hwalk
      simp [lexDist,hb]
      omega

def Within {A : Type} (Adj : A→A→Prop) (x y : A) (r : Nat) : Prop :=
  ∃ k, k≤r ∧ Walk Adj x y k

theorem within_iff_distance {A : Type} {Adj : A→A→Prop} {dist : A→A→Nat}
    (h : IsShortest Adj dist) (x y : A) (r : Nat) : Within Adj x y r ↔ dist x y≤r := by
  constructor
  · rintro ⟨k,hk,hw⟩
    exact Nat.le_trans (h.2 x y k hw) hk
  · intro hd
    exact ⟨dist x y,hd,h.1 x y⟩

def Propagate {A : Type} (Adj : A→A→Prop) (S : A→Prop) (v : A) : Prop :=
  S v ∨ ∃ u, S u ∧ Adj u v

def CooledAt {A : Type} (Adj : A→A→Prop) (s : Nat→A) : Nat→A→Prop
  | 0 => fun v => v=s 0
  | t+1 => fun v => v=s (t+1) ∨ Propagate Adj (CooledAt Adj s t) v

theorem within_succ {A : Type} {Adj : A→A→Prop} {x v : A} {r : Nat} :
    Within Adj x v (r+1) ↔ Within Adj x v r ∨ ∃ u, Within Adj x u r ∧ Adj u v := by
  constructor
  · rintro ⟨k,hk,hw⟩
    by_cases h : k≤r
    · exact Or.inl ⟨k,h,hw⟩
    · have heq : k=r+1 := by omega
      subst k
      cases hw with
      | snoc w h => exact Or.inr ⟨_,⟨r,by omega,w⟩,h⟩
  · rintro (⟨k,hk,hw⟩ | ⟨u,⟨k,hk,hw⟩,ha⟩)
    · exact ⟨k,by omega,hw⟩
    · exact ⟨k+1,by omega,Walk.snoc hw ha⟩

theorem cooled_walk_union {A : Type} (Adj : A→A→Prop) (s : Nat→A) (t : Nat) (v : A) :
    CooledAt Adj s t v ↔ ∃ i, i≤t ∧ Within Adj (s i) v (t-i) := by
  induction t generalizing v with
  | zero =>
    constructor
    · intro h
      have heq : v=s 0 := h
      subst v
      exact ⟨0,by omega,0,by omega,Walk.nil _⟩
    · rintro ⟨i,hi,k,hk,hw⟩
      have hi0 : i=0 := by omega
      have hk0 : k=0 := by omega
      subst i; subst k
      exact (walk_zero hw).symm
  | succ t ih =>
    constructor
    · intro h
      rcases h with h | h | ⟨u,h,ha⟩
      · subst v
        exact ⟨t+1,by omega,0,by omega,Walk.nil _⟩
      · obtain ⟨i,hi,k,hk,hw⟩ := (ih v).mp h
        exact ⟨i,by omega,k,by omega,hw⟩
      · obtain ⟨i,hi,k,hk,hw⟩ := (ih u).mp h
        exact ⟨i,by omega,k+1,by omega,Walk.snoc hw ha⟩
    · rintro ⟨i,hi,hW⟩
      by_cases hl : i=t+1
      · subst i
        obtain ⟨k,hk,hw⟩ := hW
        have hk0 : k=0 := by omega
        subst k
        exact Or.inl (walk_zero hw).symm
      · have hit : i≤t := by omega
        have heq : t+1-i=(t-i)+1 := by omega
        rw [heq] at hW
        rcases within_succ.mp hW with h | ⟨u,hu,ha⟩
        · exact Or.inr (Or.inl ((ih v).mpr ⟨i,hit,h⟩))
        · exact Or.inr (Or.inr ⟨u,(ih u).mpr ⟨i,hit,hu⟩,ha⟩)

theorem propagated_walk_union {A : Type} (Adj : A→A→Prop) (s : Nat→A) (t : Nat) (v : A) :
    Propagate Adj (CooledAt Adj s t) v ↔ ∃ i, i≤t ∧ Within Adj (s i) v (t+1-i) := by
  constructor
  · rintro (h | ⟨u,h,ha⟩)
    · obtain ⟨i,hi,k,hk,hw⟩ := (cooled_walk_union Adj s t v).mp h
      exact ⟨i,hi,k,by omega,hw⟩
    · obtain ⟨i,hi,k,hk,hw⟩ := (cooled_walk_union Adj s t u).mp h
      exact ⟨i,hi,k+1,by omega,Walk.snoc hw ha⟩
  · rintro ⟨i,hi,h⟩
    have heq : t+1-i=t-i+1 := by omega
    rw [heq] at h
    rcases within_succ.mp h with hv | ⟨u,hu,ha⟩
    · exact Or.inl ((cooled_walk_union Adj s t v).mpr ⟨i,hi,hv⟩)
    · exact Or.inr ⟨u,(cooled_walk_union Adj s t u).mpr ⟨i,hi,hu⟩,ha⟩

def ProcessLegal {A : Type} (Adj : A→A→Prop) (s : Nat→A) (e : Nat) : Prop :=
  ∀ t, t+1<e → ¬ Propagate Adj (CooledAt Adj s t) (s (t+1))

theorem process_legal_iff {A : Type} {Adj : A→A→Prop} {dist : A→A→Nat}
    (h : IsShortest Adj dist) (s : Nat→A) (e : Nat) :
    ProcessLegal Adj s e ↔ Legal dist s e := by
  constructor
  · intro hp i j hij hje
    have hj : j=(j-1)+1 := by omega
    have hnot := hp (j-1) (by omega)
    by_cases hd : dist (s i) (s j)≤j-i
    · exfalso
      apply hnot
      apply (propagated_walk_union Adj s (j-1) (s (j-1+1))).mpr
      refine ⟨i,by omega,?_⟩
      apply (within_iff_distance h _ _ _).mpr
      simpa only [← hj] using hd
    · omega
  · intro hl t ht hp
    obtain ⟨i,hi,hw⟩ := (propagated_walk_union Adj s t (s (t+1))).mp hp
    have hd := (within_iff_distance h _ _ _).mp hw
    have hleg := hl i (t+1) (by omega) ht
    omega

theorem process_witness_iff {A : Type} {Adj : A→A→Prop} {dist : A→A→Nat}
    (h : IsShortest Adj dist) (s : Nat→A) {e : Nat} (he : 0<e) (w : A) :
    Witness dist s e w ↔ ¬ CooledAt Adj s (e-1) w := by
  constructor
  · intro hw hc
    obtain ⟨i,hi,hW⟩ := (cooled_walk_union Adj s (e-1) w).mp hc
    have hd := (within_iff_distance h _ _ _).mp hW
    have hbig := hw i (by omega)
    omega
  · intro hc i hi
    by_cases hd : dist (s i) w≤e-1-i
    · exfalso
      apply hc
      apply (cooled_walk_union Adj s (e-1) w).mpr
      exact ⟨i,by omega,(within_iff_distance h _ _ _).mpr hd⟩
    · omega

/-! Maximal prefixes and actual completed runs.  Manual steps are compulsory
if an uncooled vertex remains after propagation.  The only propagation-only
round of a nonempty run is its last round. -/
def ProcessManual {A : Type} (Adj : A→A→Prop) (e : Nat) : Prop :=
  ∃ s : Nat→A, ProcessLegal Adj s e

def ProcessManualMax {A : Type} (Adj : A→A→Prop) (m : Nat) : Prop :=
  ProcessManual Adj m ∧ ∀ e, ProcessManual Adj e → e≤m

def ProcessRounds {A : Type} (Adj : A→A→Prop) (c : Nat) : Prop :=
  ProcessManual Adj c ∨ ∃ e, e+1=c ∧ 0<e ∧
    ∃ s : Nat→A, ProcessLegal Adj s e ∧ ∃ w, ¬ CooledAt Adj s (e-1) w

def ProcessMax {A : Type} (Adj : A→A→Prop) (c : Nat) : Prop :=
  ProcessRounds Adj c ∧ ∀ r, ProcessRounds Adj r → r≤c

def CompleteRounds {A : Type} (Adj : A→A→Prop) (c : Nat) : Prop :=
  (0<c ∧ ∃ s : Nat→A, ProcessLegal Adj s c ∧ ∀ w, CooledAt Adj s (c-1) w) ∨
  ∃ e, e+1=c ∧ 0<e ∧ ∃ s : Nat→A, ProcessLegal Adj s e ∧
    (∃ w, ¬ CooledAt Adj s (e-1) w) ∧ ∀ w, Propagate Adj (CooledAt Adj s (e-1)) w

def CompleteMax {A : Type} (Adj : A→A→Prop) (c : Nat) : Prop :=
  CompleteRounds Adj c ∧ ∀ r, CompleteRounds Adj r → r≤c

theorem process_manual_iff {A : Type} {Adj : A→A→Prop} {dist : A→A→Nat}
    (h : IsShortest Adj dist) (e : Nat) : ProcessManual Adj e ↔ Manual dist e := by
  simp only [ProcessManual,Manual,process_legal_iff h]

theorem process_manual_max_iff {A : Type} {Adj : A→A→Prop} {dist : A→A→Nat}
    (h : IsShortest Adj dist) (m : Nat) : ProcessManualMax Adj m ↔ ManualMax dist m := by
  simp only [ProcessManualMax,ManualMax,process_manual_iff h]

theorem process_rounds_iff {A : Type} {Adj : A→A→Prop} {dist : A→A→Nat}
    (h : IsShortest Adj dist) (c : Nat) : ProcessRounds Adj c ↔ Rounds dist c := by
  constructor
  · intro hp
    rcases hp with hm | ⟨e,he,hpos,s,hs,w,hw⟩
    · exact Or.inl ((process_manual_iff h c).mp hm)
    · exact Or.inr ⟨e,he,hpos,s,(process_legal_iff h s e).mp hs,w,(process_witness_iff h s hpos w).mpr hw⟩
  · intro hp
    rcases hp with hm | ⟨e,he,hpos,s,hs,w,hw⟩
    · exact Or.inl ((process_manual_iff h c).mpr hm)
    · exact Or.inr ⟨e,he,hpos,s,(process_legal_iff h s e).mpr hs,w,(process_witness_iff h s hpos w).mp hw⟩

theorem process_max_iff {A : Type} {Adj : A→A→Prop} {dist : A→A→Nat}
    (h : IsShortest Adj dist) (c : Nat) : ProcessMax Adj c ↔ CoolingMax dist c := by
  simp only [ProcessMax,CoolingMax,process_rounds_iff h]

theorem complete_is_prefix {A : Type} {Adj : A→A→Prop} {c : Nat}
    (hc : CompleteRounds Adj c) : ProcessRounds Adj c := by
  rcases hc with ⟨_,s,hs,_⟩ | ⟨e,he,hpos,s,hs,hw,_⟩
  · exact Or.inl ⟨s,hs⟩
  · exact Or.inr ⟨e,he,hpos,s,hs,hw⟩

theorem append_legal {A : Type} {dist : A→A→Nat} {s : Nat→A} {e : Nat} {w : A}
    (hs : Legal dist s e) (hw : ∀ i, i<e → e+1≤i+dist (s i) w) :
    Legal dist (fun i => if i=e then w else s i) (e+1) := by
  intro i j hij hj
  have hie : i≠e := by omega
  by_cases hje : j=e
  · subst j
    simpa [hie] using hw i hij
  · simpa [hie,hje] using hs i j hij (by omega)

theorem process_max_complete {A : Type} {Adj : A→A→Prop} {dist : A→A→Nat}
    (a : A) (h : IsShortest Adj dist) {c : Nat} (hc : ProcessMax Adj c) : CompleteMax Adj c := by
  classical
  have hp : ProcessManual Adj 1 := ⟨fun _ => a,by intro t ht; omega⟩
  have hpos : 0<c := by have := hc.2 1 (Or.inl hp); omega
  have finish_manual (s : Nat→A) (hs : ProcessLegal Adj s c) : CompleteRounds Adj c := by
    apply Or.inl
    refine ⟨hpos,s,hs,?_⟩
    intro w
    by_cases hw : CooledAt Adj s (c-1) w
    · exact hw
    · have hb := hc.2 (c+1) (Or.inr ⟨c,rfl,hpos,s,hs,w,hw⟩)
      omega
  constructor
  · rcases hc.1 with ⟨s,hs⟩ | ⟨e,he,hpos',s,hs,hw⟩
    · exact finish_manual s hs
    · by_cases hf : ∀ w, Propagate Adj (CooledAt Adj s (e-1)) w
      · exact Or.inr ⟨e,he,hpos',s,hs,hw,hf⟩
      · obtain ⟨w,hn⟩ := Classical.not_forall.mp hf
        have hs' := (process_legal_iff h s e).mp hs
        have hd : ∀ i, i<e → e+1≤i+dist (s i) w := by
          intro i hi
          by_cases hgood : e+1≤i+dist (s i) w
          · exact hgood
          · exfalso
            apply hn
            apply (propagated_walk_union Adj s (e-1) w).mpr
            refine ⟨i,by omega,(within_iff_distance h _ _ _).mpr ?_⟩
            omega
        have hnew := append_legal hs' hd
        rw [he] at hnew
        exact finish_manual _ ((process_legal_iff h _ c).mpr hnew)
  · intro r hr
    exact hc.2 r (complete_is_prefix hr)

-- Existence of maxima needs only a bounded distance function.
theorem bounded_max {P : Nat→Prop} (B : Nat) (hb : ∀ n, P n → n≤B)
    (hn : ∃ n, P n) : ∃ m, P m ∧ ∀ n, P n → n≤m := by
  induction B with
  | zero =>
    obtain ⟨m,hm⟩ := hn
    exact ⟨m,hm,fun n h => by have := hb n h; omega⟩
  | succ B ih =>
    classical
    by_cases h : P (B+1)
    · exact ⟨B+1,h,hb⟩
    · apply ih
      intro n hP
      have := hb n hP
      have hne : n≠B+1 := fun hEq => h (hEq ▸ hP)
      omega

theorem manual_bound {A : Type} {dist : A→A→Nat} {B : Nat}
    (hb : ∀ x y, dist x y≤B) {e : Nat} (hm : Manual dist e) : e≤max 1 B := by
  obtain ⟨s,hs⟩ := hm
  by_cases he : e≤1
  · omega
  · have h := hs 0 (e-1) (by omega) (by omega)
    have := hb (s 0) (s (e-1))
    omega

theorem cooling_exists {A : Type} {dist : A→A→Nat} (a : A) (B : Nat)
    (hb : ∀ x y,dist x y≤B) : ∃ c, CoolingMax dist c := by
  have hbd : ∀ c, Rounds dist c → c≤max 1 B+1 := by
    intro c hc
    rcases hc with hm | ⟨e,he,_,s,hs,_,_⟩
    · have := manual_bound hb hm; omega
    · have := manual_bound hb ⟨s,hs⟩; omega
  exact bounded_max _ hbd ⟨1,Or.inl ⟨fun _ => a,by intro i j hi hj; omega⟩⟩

theorem manual_exists {A : Type} {dist : A→A→Nat} (a : A) (B : Nat)
    (hb : ∀ x y,dist x y≤B) : ∃ m, ManualMax dist m := by
  exact bounded_max _ (fun _ => manual_bound hb) ⟨1,⟨fun _ => a,by intro i j hi hj; omega⟩⟩

theorem complete_max_iff_cooling {A : Type} {Adj : A→A→Prop} {dist : A→A→Nat}
    (a : A) (h : IsShortest Adj dist) (B : Nat) (hb : ∀ x y,dist x y≤B) (c : Nat) :
    CompleteMax Adj c ↔ CoolingMax dist c := by
  constructor
  · intro hc
    obtain ⟨c',hc'⟩ := cooling_exists a B hb
    have hcomp := process_max_complete a h ((process_max_iff h c').mpr hc')
    have heq : c=c' := Nat.le_antisymm (hcomp.2 c hc.1) (hc.2 c' hcomp.1)
    rwa [heq]
  · intro hc
    exact process_max_complete a h ((process_max_iff h c).mpr hc)

theorem cooling_matching_iff {p q : H} {p' q' : K}
    (hpq : p≠q) (hna : adj p q=false) (hpq' : p'≠q') (hna' : adj' p' q'=false)
    (hm : Matching adj) (hm' : Matching adj') {c : Nat} :
    CoolingMax (lexDist d adj) c ↔ CoolingMax (lexDist d adj') c := by
  have hr : ∀ r, Rounds (lexDist d adj) r ↔ Rounds (lexDist d adj') r := by
    intro r
    simp only [Rounds,manual_noncomplete_iff hpq hna hpq' hna',tail_matching_iff hpq hna hpq' hna' hm hm']
  simp only [CoolingMax,hr]

def pathAdj {k : Nat} (x y : Fin k) : Bool :=
  decide (x.val+1=y.val ∨ y.val+1=x.val)

def edgeAdj (x y : Bool) : Bool := decide (x≠y)

theorem path3_matching : Matching (pathAdj (k:=3)) := by unfold Matching; decide

theorem exact_fixed_base_values (hdiag : ∀ x,d x x=0) (a : G) (p : H)
    {m n M C2 c : Nat} (hm : ManualMax d m) (hn : CoolingMax d n)
    (hM : ManualMax (lexDist d emptyAdj) M)
    (h2 : CoolingMax (lexDist d (pathAdj (k:=3))) C2)
    (hc : CoolingMax (lexDist d adj) c) : c=n ∨ c=m+1 ∨ c=C2 ∨ c=M+1 := by
  classical
  have hmpos : 0<m := by
    have := hm.2 1 ⟨fun _ => a,by intro i j hi hj; omega⟩
    omega
  have hMpos : 0<M := by
    have := hM.2 1 ⟨fun _ => (a,false),by intro i j hi hj; omega⟩
    omega
  by_cases hS : ∀ x y : H,x=y
  · exact Or.inl (coolingMax_unique ((singleton_cooling_iff hdiag p hS).mp hc) hn)
  · by_cases hC : Clique adj
    · have hdiff : ∃ x y : H,x≠y := by
        by_cases h : ∃ x y : H,x≠y
        · exact h
        · exact False.elim (hS (fun x y => Classical.byContradiction (fun hxy => h ⟨x,y,hxy⟩)))
      obtain ⟨x,y,hxy⟩ := hdiff
      exact Or.inr (Or.inl (coolingMax_unique hc (cooling_of_tail
        (manual_max_clique hdiag p hC hm) (clique_tail (adj:=adj) hdiag hxy hmpos hm.1))))
    · have hnon : ∃ x y : H,x≠y ∧ adj x y=false := by
        by_cases h : ∃ x y : H,x≠y ∧ adj x y=false
        · exact h
        · exact False.elim (hC (fun x y hxy => Classical.byContradiction (fun ha => h ⟨x,y,hxy,Bool.eq_false_iff.mpr ha⟩)))
      obtain ⟨x,y,hxy,hna⟩ := hnon
      by_cases hmatch : Matching adj
      · have ht := (cooling_matching_iff (d:=d) (adj:=adj) (adj':=pathAdj (k:=3))
          (p:=x) (q:=y) (p':=0) (q':=2) hxy hna (by decide) (by decide) hmatch path3_matching).mp hc
        exact Or.inr (Or.inr (Or.inl (coolingMax_unique ht h2)))
      · have hrich : ∃ x y z : H,x≠y ∧ x≠z ∧ y≠z ∧ adj x y=false ∧ adj x z=false := by
          by_cases h : ∃ x y z : H,x≠y ∧ x≠z ∧ y≠z ∧ adj x y=false ∧ adj x z=false
          · exact h
          · exact False.elim (hmatch (fun x y z hxy hxz hny hnz => Classical.byContradiction
              (fun hyz => h ⟨x,y,z,hxy,hxz,hyz,hny,hnz⟩)))
        obtain ⟨u,v,w,huv,huw,hvw,hnu,hnw⟩ := hrich
        exact Or.inr (Or.inr (Or.inr (coolingMax_unique hc (rich_cooling huv huw hvw hnu hnw hM hMpos))))

theorem exact_representatives (hdiag : ∀ x,d x x=0) (a : G)
    {m n M C2 : Nat} (hm : ManualMax d m) (hn : CoolingMax d n)
    (hM : ManualMax (lexDist d emptyAdj) M)
    (h2 : CoolingMax (lexDist d (pathAdj (k:=3))) C2) :
    CoolingMax (lexDist d (fun (_ _ : Unit) => false)) n ∧
    CoolingMax (lexDist d edgeAdj) (m+1) ∧
    CoolingMax (lexDist d (pathAdj (k:=3))) C2 ∧
    CoolingMax (lexDist d (pathAdj (k:=4))) (M+1) := by
  have hmpos : 0<m := by
    have := hm.2 1 ⟨fun _ => a,by intro i j hi hj; omega⟩; omega
  have hMpos : 0<M := by
    have := hM.2 1 ⟨fun _ => (a,false),by intro i j hi hj; omega⟩; omega
  refine ⟨(singleton_cooling_iff hdiag () (by intro x y; cases x; cases y; rfl)).mpr hn,?_,h2,?_⟩
  · exact cooling_of_tail (manual_max_clique hdiag false (by unfold Clique; decide : Clique edgeAdj) hm)
      (clique_tail (adj:=edgeAdj) hdiag (p:=false) (q:=true) (by decide) hmpos hm.1)
  · exact rich_cooling (adj:=pathAdj (k:=4)) (p:=0) (q:=2) (r:=3)
      (by decide) (by decide) (by decide) (by decide) (by decide) hM hMpos

theorem graph_fixed_base_four_values {baseAdj : G→G→Prop} {inner : H→H→Bool}
    (a : G) (p : H) (hbase : IsShortest baseAdj d) (hloop : ∀ a, ¬ baseAdj a a)
    (hsym : ∀ a b, baseAdj a b → baseAdj b a) (hneighbor : ∀ a, ∃ b, baseAdj a b)
    (B : Nat) (hb : ∀ x y, d x y≤B) {m n M c : Nat}
    (hm : ProcessManualMax baseAdj m) (hn : CompleteMax baseAdj n)
    (hM : ProcessManualMax (prodAdj baseAdj emptyAdj) M)
    (hc : CompleteMax (prodAdj baseAdj inner) c) : c=n ∨ c=m+1 ∨ c=M ∨ c=M+1 := by
  have hdiag : ∀ x, d x x=0 := by
    intro x
    have := hbase.2 x x 0 (Walk.nil x)
    omega
  have hb' : ∀ x y : G×H, lexDist d inner x y≤max B 2 := by
    intro x y
    by_cases h : x.1=y.1
    · have := same_le_two (d:=d) (adj:=inner) h; omega
    · rw [different_distance h]
      have := hb x.1 y.1; omega
  have hm' := (process_manual_max_iff hbase m).mp hm
  have hmpos : 0<m := by
    have h := hm'.2 1 ⟨fun _ => a,by intro i j hi hj; omega⟩
    omega
  exact fixed_base_four_values hdiag p hm' hmpos
    ((complete_max_iff_cooling a hbase B hb n).mp hn)
    ((process_manual_max_iff (graph_lex_distance hbase hloop hsym hneighbor) M).mp hM)
    ((complete_max_iff_cooling (a,p) (graph_lex_distance hbase hloop hsym hneighbor) _ hb' c).mp hc)

theorem lex_bounded {J : Type} [DecidableEq J] {inner : J→J→Bool}
    {B : Nat} (hb : ∀ x y, d x y≤B) : ∀ x y : G×J, lexDist d inner x y≤max B 2 := by
  intro x y
  by_cases h : x.1=y.1
  · have := same_le_two (d:=d) (adj:=inner) h; omega
  · rw [different_distance h]
    have := hb x.1 y.1; omega

theorem graph_exact_fixed_base_values {baseAdj : G→G→Prop} {inner : H→H→Bool}
    (a : G) (p : H) (hbase : IsShortest baseAdj d) (hloop : ∀ a, ¬ baseAdj a a)
    (hsym : ∀ a b, baseAdj a b → baseAdj b a) (hneighbor : ∀ a, ∃ b, baseAdj a b)
    (B : Nat) (hb : ∀ x y, d x y≤B) {m n M C2 c : Nat}
    (hm : ProcessManualMax baseAdj m) (hn : CompleteMax baseAdj n)
    (hM : ProcessManualMax (prodAdj baseAdj emptyAdj) M)
    (h2 : CompleteMax (prodAdj baseAdj (pathAdj (k:=3))) C2)
    (hc : CompleteMax (prodAdj baseAdj inner) c) : c=n ∨ c=m+1 ∨ c=C2 ∨ c=M+1 := by
  have hdiag : ∀ x, d x x=0 := by
    intro x
    have := hbase.2 x x 0 (Walk.nil x)
    omega
  exact exact_fixed_base_values hdiag a p ((process_manual_max_iff hbase m).mp hm)
    ((complete_max_iff_cooling a hbase B hb n).mp hn)
    ((process_manual_max_iff (graph_lex_distance hbase hloop hsym hneighbor) M).mp hM)
    ((complete_max_iff_cooling (a,0) (graph_lex_distance hbase hloop hsym hneighbor) _ (lex_bounded hb) C2).mp h2)
    ((complete_max_iff_cooling (a,p) (graph_lex_distance hbase hloop hsym hneighbor) _ (lex_bounded hb) c).mp hc)

theorem graph_exact_representatives {baseAdj : G→G→Prop}
    (a : G) (hbase : IsShortest baseAdj d) (hloop : ∀ a, ¬ baseAdj a a)
    (hsym : ∀ a b, baseAdj a b → baseAdj b a) (hneighbor : ∀ a, ∃ b, baseAdj a b)
    (B : Nat) (hb : ∀ x y, d x y≤B) {m n M C2 : Nat}
    (hm : ProcessManualMax baseAdj m) (hn : CompleteMax baseAdj n)
    (hM : ProcessManualMax (prodAdj baseAdj emptyAdj) M)
    (h2 : CompleteMax (prodAdj baseAdj (pathAdj (k:=3))) C2) :
    CompleteMax (prodAdj baseAdj (fun (_ _ : Unit) => false)) n ∧
    CompleteMax (prodAdj baseAdj edgeAdj) (m+1) ∧
    CompleteMax (prodAdj baseAdj (pathAdj (k:=3))) C2 ∧
    CompleteMax (prodAdj baseAdj (pathAdj (k:=4))) (M+1) := by
  have hdiag : ∀ x, d x x=0 := by
    intro x
    have := hbase.2 x x 0 (Walk.nil x)
    omega
  obtain ⟨h0,h1,_,h3⟩ := exact_representatives hdiag a ((process_manual_max_iff hbase m).mp hm)
    ((complete_max_iff_cooling a hbase B hb n).mp hn)
    ((process_manual_max_iff (graph_lex_distance hbase hloop hsym hneighbor) M).mp hM)
    ((complete_max_iff_cooling (a,0) (graph_lex_distance hbase hloop hsym hneighbor) _ (lex_bounded hb) C2).mp h2)
  exact ⟨(complete_max_iff_cooling (a,()) (graph_lex_distance hbase hloop hsym hneighbor) _ (lex_bounded hb) n).mpr h0,
    (complete_max_iff_cooling (a,false) (graph_lex_distance hbase hloop hsym hneighbor) _ (lex_bounded hb) (m+1)).mpr h1,
    h2,(complete_max_iff_cooling (a,0) (graph_lex_distance hbase hloop hsym hneighbor) _ (lex_bounded hb) (M+1)).mpr h3⟩

end GraphSemantics

#print axioms fixed_base_four_values
#print axioms tail_matching_iff
#print axioms rich_cooling
#print axioms graph_lex_distance
#print axioms process_legal_iff
#print axioms process_witness_iff
#print axioms graph_fixed_base_four_values
#print axioms exact_fixed_base_values
#print axioms exact_representatives
#print axioms graph_exact_fixed_base_values
#print axioms graph_exact_representatives

end FixedBaseSpectrum
