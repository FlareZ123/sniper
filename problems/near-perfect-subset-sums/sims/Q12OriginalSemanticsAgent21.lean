import Std
namespace Q12A21Original
set_option linter.unusedSectionVars false

-- A finite abelian group, with an explicit, duplicate-free enumeration.
structure FiniteAbelian (G : Type) where
  zero : G
  add : G → G → G
  neg : G → G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add : ∀ a, add (neg a) a = zero
  elems : List G
  nodup : elems.Nodup
  complete : ∀ a, a ∈ elems

variable {G : Type} [DecidableEq G]

def sum (g : FiniteAbelian G) : List G → G
  | [] => g.zero
  | x::xs => g.add x (sum g xs)

theorem add_zero (g : FiniteAbelian G) (a : G) : g.add a g.zero=a := by
  rw [g.comm,g.zero_add]

theorem add_neg (g : FiniteAbelian G) (a : G) : g.add a (g.neg a)=g.zero := by
  rw [g.comm,g.neg_add]

theorem cancel_left (g : FiniteAbelian G) {a b c : G}
    (H : g.add a b=g.add a c) : b=c := by
  have K := congrArg (g.add (g.neg a)) H
  rw [←g.assoc,←g.assoc,g.neg_add,g.zero_add,g.zero_add] at K
  exact K

theorem cancel_right (g : FiniteAbelian G) {a b c : G}
    (H : g.add a c=g.add b c) : a=b := by
  rw [g.comm a c,g.comm b c] at H
  exact cancel_left g H

theorem sum_append (g : FiniteAbelian G) (a b : List G) :
    sum g (a++b)=g.add (sum g a) (sum g b) := by
  induction a with
  | nil => simp [sum,g.zero_add]
  | cons x xs ih => simp only [List.cons_append,sum,ih,g.assoc]

theorem sum_perm (g : FiniteAbelian G) {a b : List G} (H : a.Perm b) : sum g a=sum g b := by
  induction H with
  | nil => rfl
  | cons x h ih => simp [sum,ih]
  | swap x y xs => simp only [sum,←g.assoc,g.comm x y]
  | trans h k ih ih' => exact ih.trans ih'

-- A subset is a list of distinct elements, with its order ignored.
-- In particular, uniqueness is up to permutation, not tuple equality.
def Valid (A S : List G) (r : Nat) : Prop :=
  S.Nodup ∧ S ⊆ A ∧ S.length=r

def Exact (g : FiniteAbelian G) (A : List G) (r : Nat) : Prop :=
  r≤A.length ∧ A.Nodup ∧
  (∀ z : G, ∃ S, Valid A S r ∧ sum g S=z) ∧
  (∀ S T, Valid A S r → Valid A T r → sum g S=sum g T → S.Perm T)

def PerfectExact (g : FiniteAbelian G) (A : List G) (r : Nat) : Prop :=
  0<r ∧ Exact g A r

def compl (A S : List G) : List G := A.filter (fun x => decide (x∉S))

theorem mem_compl {A S : List G} {x : G} : x∈compl A S ↔ x∈A ∧ x∉S := by
  simp [compl,List.mem_filter]

theorem compl_nodup {A S : List G} (h : A.Nodup) : (compl A S).Nodup :=
  List.filter_sublist.nodup h

theorem partition_perm {A S : List G} (ha : A.Nodup) (hs : S.Nodup) (hsub : S⊆A) :
    (S++compl A S).Perm A := by
  apply (List.perm_ext_iff_of_nodup (d₁ := _) ha).mpr
  · intro x
    rw [List.mem_append,mem_compl]
    constructor
    · intro h; exact h.elim (fun h => hsub h) And.left
    · intro h; by_cases h' : x∈S <;> simp [h,h']
  · exact List.nodup_append.mpr ⟨hs,compl_nodup ha,fun x hx y hy he => (mem_compl.mp hy).2 (he▸hx)⟩

theorem complement_length {A S : List G} (ha : A.Nodup) (hs : S.Nodup) (hsub : S⊆A) :
    S.length+(compl A S).length=A.length := by
  simpa using (partition_perm ha hs hsub).length_eq

theorem subset_length {A S : List G} (ha : A.Nodup) (hs : S.Nodup) (hsub : S⊆A) :
    S.length≤A.length := by have H := complement_length ha hs hsub; omega

theorem complement_valid {A S : List G} {r : Nat} (ha : A.Nodup) (H : Valid A S r) :
    Valid A (compl A S) (A.length-r) := by
  refine ⟨compl_nodup ha,fun _ h => (mem_compl.mp h).1,?_⟩
  have K := complement_length ha H.1 H.2.1
  have hs := H.2.2
  omega

theorem complement_involutive {A S : List G} (ha : A.Nodup) (hs : S.Nodup) (hsub : S⊆A) :
    (compl A (compl A S)).Perm S := by
  apply (List.perm_ext_iff_of_nodup (compl_nodup ha) hs).mpr
  intro x; simp only [mem_compl]
  constructor
  · rintro ⟨h,h'⟩
    by_cases hS : x∈S
    · exact hS
    · exact False.elim (h' ⟨h,hS⟩)
  · intro hS
    exact ⟨hsub hS,fun h => h.2 hS⟩

theorem complement_sum (g : FiniteAbelian G) {A S : List G}
    (ha : A.Nodup) (hs : S.Nodup) (hsub : S⊆A) :
    g.add (sum g S) (sum g (compl A S))=sum g A := by
  rw [←sum_append]; exact sum_perm g (partition_perm ha hs hsub)

-- Complementation proves the complete exact-s equivalence, including radius 0.
theorem exact_complement (g : FiniteAbelian G) {A : List G} {r : Nat} (H : Exact g A r) :
    Exact g A (A.length-r) := by
  refine ⟨by omega,H.2.1,?_,?_⟩
  · intro z
    obtain ⟨S,hS,hSum⟩ := H.2.2.1 (g.add (sum g A) (g.neg z))
    refine ⟨compl A S,complement_valid H.2.1 hS,?_⟩
    have he := complement_sum g H.2.1 hS.1 hS.2.1
    have hz : g.add (sum g S) z=sum g A := by
      rw [hSum,g.assoc,g.neg_add,add_zero]
    exact cancel_left g (he.trans hz.symm)
  · intro S T hS hT hSum
    have hS' := complement_valid H.2.1 hS
    have hT' := complement_valid H.2.1 hT
    have hr := H.1
    have hlen : A.length-(A.length-r)=r := by omega
    rw [hlen] at hS' hT'
    have he := (complement_sum g H.2.1 hS.1 hS.2.1).trans
      (complement_sum g H.2.1 hT.1 hT.2.1).symm
    rw [hSum] at he
    have hp := H.2.2.2 _ _ hS' hT' (cancel_left g he)
    apply (List.perm_ext_iff_of_nodup hS.1 hT.1).mpr
    intro x
    have E := hp.mem_iff (a:=x)
    simp only [mem_compl] at E
    constructor
    · intro hs
      by_cases ht : x∈T
      · exact ht
      · exact False.elim ((E.mpr ⟨hS.2.1 hs,ht⟩).2 hs)
    · intro ht
      by_cases hs : x∈S
      · exact hs
      · exact False.elim ((E.mp ⟨hT.2.1 ht,hs⟩).2 ht)

theorem exact_complement_iff (g : FiniteAbelian G) {A : List G} {r : Nat} (hr : r≤A.length) :
    Exact g A r ↔ Exact g A (A.length-r) := by
  constructor
  · exact exact_complement g
  · intro H
    have J := exact_complement g H
    have h : A.length-(A.length-r)=r := by omega
    simpa [h] using J

-- A common pad disjoint from both selections always exists if r≤|A|/2.
theorem common_pad (A S T : List G) (r k : Nat) (ha : A.Nodup)
    (hS : Valid A S k) (hT : Valid A T k) (hk : k≤r) (hr : 2*r≤A.length) :
    ∃ P, P.Nodup ∧ P⊆A ∧ P.length=r-k ∧
      (∀ x∈P, x∉S) ∧ (∀ x∈P, x∉T) := by
  let B := compl A S
  let C := compl B T
  have hB : B.Nodup := compl_nodup ha
  have hC : C.Nodup := compl_nodup hB
  have hlenB := complement_length ha hS.1 hS.2.1
  change S.length+B.length=A.length at hlenB
  let D := B.filter (fun x => decide (x∈T))
  have hD : D.Nodup := List.filter_sublist.nodup hB
  have hDT : D⊆T := by intro x hx; exact of_decide_eq_true (List.mem_filter.mp hx).2
  have hDC : (D++C).Perm B := by
    change (B.filter (fun x => decide (x∈T))++B.filter (fun x => decide (x∉T))).Perm B
    have E := List.filter_append_perm (fun x => decide (x∈T)) B
    simpa only [decide_not] using E
  have hlenDC := hDC.length_eq
  rw [List.length_append] at hlenDC
  have hlenD := subset_length hT.1 hD hDT
  have hsk := hS.2.2
  have htk := hT.2.2
  have hlong : r-k≤C.length := by omega
  let P := C.take (r-k)
  have hP : P.Sublist C := List.take_sublist ..
  refine ⟨P,hP.nodup hC,?_,?_,?_,?_⟩
  · intro x hx; exact (mem_compl.mp (mem_compl.mp (hP.subset hx)).1).1
  · simp [P,List.length_take,Nat.min_eq_left hlong]
  · intro x hx; exact (mem_compl.mp (mem_compl.mp (hP.subset hx)).1).2
  · intro x hx; exact (mem_compl.mp (hP.subset hx)).2

theorem smaller_layer_injective (g : FiniteAbelian G) {A : List G} {r k : Nat}
    (H : Exact g A r) (hk : k≤r) (hr : 2*r≤A.length)
    {S T : List G} (hS : Valid A S k) (hT : Valid A T k) (he : sum g S=sum g T) : S.Perm T := by
  obtain ⟨P,hP,hPA,hPl,hPS,hPT⟩ := common_pad A S T r k H.2.1 hS hT hk hr
  have hVS : Valid A (S++P) r := by
    refine ⟨List.nodup_append.mpr ⟨hS.1,hP,?_⟩,?_,?_⟩
    · intro x hx y hy h; exact hPS y hy (h▸hx)
    · intro x hx; exact (List.mem_append.mp hx).elim (fun h => hS.2.1 h) (fun h => hPA h)
    · simp [hS.2.2,hPl]; omega
  have hVT : Valid A (T++P) r := by
    refine ⟨List.nodup_append.mpr ⟨hT.1,hP,?_⟩,?_,?_⟩
    · intro x hx y hy h; exact hPT y hy (h▸hx)
    · intro x hx; exact (List.mem_append.mp hx).elim (fun h => hT.2.1 h) (fun h => hPA h)
    · simp [hT.2.2,hPl]; omega
  have hp := H.2.2.2 _ _ hVS hVT (by rw [sum_append,sum_append,he])
  apply (List.perm_ext_iff_of_nodup hS.1 hT.1).mpr
  intro x
  constructor
  · intro hx
    have h := List.mem_append.mp (hp.mem_iff.mp (List.mem_append.mpr (Or.inl hx)))
    exact h.elim id (fun hy => False.elim (hPS x hy hx))
  · intro hx
    have h := List.mem_append.mp (hp.mem_iff.mpr (List.mem_append.mpr (Or.inl hx)))
    exact h.elim id (fun hy => False.elim (hPT x hy hx))

-- Ordered canonical sublists enumerate each unordered subset exactly once.
def choices (A : List G) (r : Nat) : List (List G) :=
  match A,r with
  | _,0 => [[]]
  | [],_+1 => []
  | x::xs,r+1 => choices xs (r+1) ++ (choices xs r).map (x::·)

theorem choices_spec {A S : List G} {r : Nat} :
    S∈choices A r ↔ S.Sublist A ∧ S.length=r := by
  induction A generalizing S r with
  | nil => cases r <;> cases S <;> simp [choices]
  | cons x xs ih =>
    cases r with
    | zero => cases S <;> simp [choices]
    | succ r =>
      constructor
      · intro h
        simp only [choices,List.mem_append,List.mem_map] at h
        rcases h with h | ⟨T,h,rfl⟩
        · exact ⟨(ih.mp h).1.cons x,(ih.mp h).2⟩
        · exact ⟨(ih.mp h).1.cons_cons x,by simp [(ih.mp h).2]⟩
      · rintro ⟨h,hl⟩
        cases h with
        | cons a h => exact List.mem_append.mpr (Or.inl (ih.mpr ⟨h,hl⟩))
        | cons_cons a h =>
          exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨_,ih.mpr ⟨h,by simp at hl; omega⟩,rfl⟩))

theorem choices_nodup {A : List G} {r : Nat} (ha : A.Nodup) : (choices A r).Nodup := by
  induction A generalizing r with
  | nil => cases r <;> simp [choices]
  | cons x xs ih =>
    obtain ⟨hx,ha'⟩ := List.nodup_cons.mp ha
    cases r with
    | zero => simp [choices]
    | succ r =>
      simp only [choices,List.nodup_append]
      refine ⟨ih ha',?_,?_⟩
      · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
        exact List.Pairwise.imp (fun h h' => h (List.cons.inj h').2) (ih ha')
      · intro s hs t ht he
        obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ht
        have hs' := (choices_spec.mp hs).1
        have hm : x∈s := by rw [he]; simp
        exact hx (hs'.subset hm)

-- Pascal recursion is the mathematical binomial coefficient.
def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n (k+1)+choose n k

theorem choices_card (A : List G) (r : Nat) : (choices A r).length=choose A.length r := by
  induction A generalizing r with
  | nil => cases r <;> rfl
  | cons x xs ih => cases r <;> simp [choices,choose,ih]

-- Canonical order of a duplicate-free ambient list is unique.
theorem canonical_filter {A S : List G} (ha : A.Nodup) (hS : S.Sublist A) :
    A.filter (fun x => decide (x∈S))=S := by
  induction hS with
  | slnil => rfl
  | cons x h ih =>
    obtain ⟨hx,hA⟩ := List.nodup_cons.mp ha
    have hnot : x∉_ := fun H => hx (h.subset H)
    simp [hnot,ih hA]
  | cons_cons x h ih =>
    obtain ⟨hx,hA⟩ := List.nodup_cons.mp ha
    simp only [List.filter_cons,List.mem_cons, true_or,decide_true,ite_true]
    congr 1
    calc
      _ = _ := by
        apply List.filter_congr
        intro y hy
        have he : y≠x := fun H => hx (H▸hy)
        simp [he]
      _ = _ := ih hA

theorem canonical_unique {A S T : List G} (ha : A.Nodup) (hS : S.Sublist A)
    (hT : T.Sublist A) (h : S.Perm T) : S=T := by
  rw [←canonical_filter ha hS,←canonical_filter ha hT]
  apply List.filter_congr
  intro x hx
  simp [h.mem_iff (a:=x)]

-- Normalize an unordered subset into the ambient canonical order.
theorem canonicalize {A S : List G} {r : Nat} (ha : A.Nodup) (hS : Valid A S r) :
    ∃ T, T∈choices A r ∧ T.Perm S := by
  let T := A.filter (fun x => decide (x∈S))
  have hT : T.Sublist A := List.filter_sublist
  have hp : T.Perm S := by
    apply (List.perm_ext_iff_of_nodup (hT.nodup ha) hS.1).mpr
    intro x
    simp [T,List.mem_filter]
    exact fun h => hS.2.1 h
  exact ⟨T,choices_spec.mpr ⟨hT,hp.length_eq.trans hS.2.2⟩,hp⟩

theorem mapped_nodup {α β : Type} {L : List α} {f : α → β} (hn : L.Nodup)
    (hi : ∀ x∈L, ∀ y∈L, f x=f y → x=y) : (L.map f).Nodup := by
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply List.Pairwise.imp_of_mem _ hn
  intro a b ha hb hne he
  exact hne (hi a ha b hb he)

theorem mapped_inj {α β : Type} {L : List α} {f : α → β} (hn : (L.map f).Nodup)
    {x y : α} (hx : x∈L) (hy : y∈L) (he : f x=f y) : x=y := by
  induction L with
  | nil => simp at hx
  | cons a L ih =>
    have hn' := List.nodup_cons.mp (show (f a::L.map f).Nodup from hn)
    simp only [List.mem_cons] at hx hy
    rcases hx with rfl|hx <;> rcases hy with rfl|hy
    · rfl
    · exact False.elim (hn'.1 (List.mem_map.mpr ⟨y,hy,he.symm⟩))
    · exact False.elim (hn'.1 (List.mem_map.mpr ⟨x,hx,he⟩))
    · exact ih hn'.2 hx hy

-- Faithfulness to the permutation-of-all-sums semantics used in A20's
-- indexed model, without requiring projected labels to be distinct.
theorem exact_iff_enumeration (g : FiniteAbelian G) (A : List G) (r : Nat) :
    Exact g A r ↔ r≤A.length ∧ A.Nodup ∧ ((choices A r).map (sum g)).Perm g.elems := by
  constructor
  · intro H
    refine ⟨H.1,H.2.1,?_⟩
    have hn : ((choices A r).map (sum g)).Nodup := by
      apply mapped_nodup (choices_nodup H.2.1)
      intro S hS T hT he
      have s := choices_spec.mp hS
      have t := choices_spec.mp hT
      exact canonical_unique H.2.1 s.1 t.1
        (H.2.2.2 S T ⟨s.1.nodup H.2.1,s.1.subset,s.2⟩ ⟨t.1.nodup H.2.1,t.1.subset,t.2⟩ he)
    apply (List.perm_ext_iff_of_nodup hn g.nodup).mpr
    intro z
    constructor
    · intro _; exact g.complete z
    · intro _
      obtain ⟨S,hS,he⟩ := H.2.2.1 z
      obtain ⟨T,hT,hp⟩ := canonicalize H.2.1 hS
      exact List.mem_map.mpr ⟨T,hT,(sum_perm g hp).trans he⟩
  · rintro ⟨hr,ha,hp⟩
    refine ⟨hr,ha,?_,?_⟩
    · intro z
      obtain ⟨S,hS,he⟩ := List.mem_map.mp (hp.mem_iff.mpr (g.complete z))
      have s := choices_spec.mp hS
      exact ⟨S,⟨s.1.nodup ha,s.1.subset,s.2⟩,he⟩
    · intro S T hS hT he
      obtain ⟨U,hU,hUS⟩ := canonicalize ha hS
      obtain ⟨V,hV,hVT⟩ := canonicalize ha hT
      have hs := sum_perm g hUS
      have ht := sum_perm g hVT
      have eq := mapped_inj (hp.symm.nodup g.nodup) hU hV (hs.trans (he.trans ht.symm))
      exact hUS.symm.trans (eq▸hVT)

theorem exact_card (g : FiniteAbelian G) {A : List G} {r : Nat} (H : Exact g A r) :
    g.elems.length=choose A.length r := by
  have E := ((exact_iff_enumeration g A r).mp H).2.2.length_eq
  rw [List.length_map,choices_card] at E
  exact E.symm

-- Literal radius-one classification: A consists of the entire group.
theorem exact_one (g : FiniteAbelian G) (A : List G) :
    Exact g A 1 ↔ A.Perm g.elems := by
  constructor
  · intro H
    apply (List.perm_ext_iff_of_nodup H.2.1 g.nodup).mpr
    intro z
    constructor
    · intro _; exact g.complete z
    · intro _
      obtain ⟨S,hS,he⟩ := H.2.2.1 z
      obtain ⟨x,rfl⟩ := List.length_eq_one_iff.mp hS.2.2
      have hz : x=z := by simpa [sum,add_zero] using he
      exact hz ▸ hS.2.1 (by simp)
  · intro H
    have ha := H.symm.nodup g.nodup
    have hmem : ∀ z, z∈A := fun z => H.mem_iff.mpr (g.complete z)
    refine ⟨List.length_pos_of_mem (hmem g.zero),ha,?_,?_⟩
    · intro z; exact ⟨[z],⟨by simp,by simp [hmem],rfl⟩,by simp [sum,add_zero]⟩
    · intro S T hS hT he
      obtain ⟨x,rfl⟩ := List.length_eq_one_iff.mp hS.2.2
      obtain ⟨y,rfl⟩ := List.length_eq_one_iff.mp hT.2.2
      have e : x=y := by simpa [sum,add_zero] using he
      exact e ▸ List.Perm.refl _

theorem whole_group_complement (g : FiniteAbelian G) (h : 2≤g.elems.length) :
    PerfectExact g g.elems (g.elems.length-1) := by
  exact ⟨by omega,exact_complement g ((exact_one g g.elems).mpr (List.Perm.refl _))⟩

theorem effective_radius (g : FiniteAbelian G) {A : List G} {s : Nat} (H : PerfectExact g A s) :
    Exact g A (min s (A.length-s)) ∧ 2*min s (A.length-s)≤A.length := by
  have hr := H.2.1
  by_cases h : s≤A.length-s
  · rw [Nat.min_eq_left h]; exact ⟨H.2,by omega⟩
  · rw [Nat.min_eq_right (by omega : A.length-s≤s)]; exact ⟨exact_complement g H.2,by omega⟩

-- An indexed enumeration is exactly the same enumeration of actual subsets.
theorem choices_map {α β : Type} (f : α → β) (A : List α) (r : Nat) :
    choices (A.map f) r = (choices A r).map (List.map f) := by
  induction A generalizing r with
  | nil => cases r <;> rfl
  | cons x xs ih =>
    cases r with
    | zero => rfl
    | succ r => simp [choices,ih,List.map_map,Function.comp_def]

def label (A : List G) (fallback : G) (i : Nat) : G := A.getD i fallback

theorem labels_range (A : List G) (fallback : G) :
    (List.range A.length).map (label A fallback)=A := by
  apply List.ext_getElem (by simp)
  intro i hi hj
  rw [List.getElem_map,List.getElem_range]
  simp [label,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hj]

theorem exact_iff_indexed (g : FiniteAbelian G) (A : List G) (r : Nat) :
    Exact g A r ↔ r≤A.length ∧ A.Nodup ∧
      ((choices (List.range A.length) r).map (fun S => sum g (S.map (label A g.zero)))).Perm g.elems := by
  rw [exact_iff_enumeration]
  have he := choices_map (label A g.zero) (List.range A.length) r
  rw [labels_range] at he
  rw [he,List.map_map]
  rfl

-- The zero-radius effective case is possible only for the trivial group.
theorem exact_zero_order (g : FiniteAbelian G) {A : List G} (H : Exact g A 0) :
    g.elems.length=1 := by
  simpa [choose] using exact_card g H

theorem all_in_group (g : FiniteAbelian G) {A : List G} (H : A.Nodup) :
    A.length≤g.elems.length := subset_length g.nodup H (fun x _ => g.complete x)

theorem original_full_size (g : FiniteAbelian G) {A : List G} {s : Nat}
    (H : PerfectExact g A s) (hs : s=A.length) : s=1 ∧ g.elems.length=1 := by
  have E := exact_complement g H.2
  have h0 : A.length-s=0 := by omega
  rw [h0] at E
  have hn := exact_zero_order g E
  have hl := all_in_group g H.2.2.1
  have hpos := H.1
  exact ⟨by omega,hn⟩

-- Combine exactly the three substantive necessity branches with the
-- faithfully formalized effective-radius reduction. This is a conditional
-- cardinal classification, not a proof of the branch hypotheses.
theorem cardinal_classification (g : FiniteAbelian G) {A : List G} {s : Nat}
    (H : PerfectExact g A s)
    (h2 : Exact g A 2 → 4≤A.length → A.length=4)
    (h3 : Exact g A 3 → 6≤A.length → A.length=6)
    (hbig : ∀ r, 4≤r → 2*r≤A.length → ¬Exact g A r) :
    s=1 ∨ g.elems.length=s+1 ∨ (s=2 ∧ g.elems.length=6) ∨ (s=3 ∧ g.elems.length=20) := by
  let r := min s (A.length-s)
  have E := effective_radius g H
  change Exact g A r ∧ 2*r≤A.length at E
  have hr : r≤3 := by
    by_cases h : r≤3
    · exact h
    · exact False.elim (hbig r (by omega) E.2 E.1)
  have hp := H.1
  have hle := H.2.1
  have hmin : r=s ∨ r=A.length-s := by
    dsimp [r]; by_cases h : s≤A.length-s
    · simp [Nat.min_eq_left h]
    · simp [Nat.min_eq_right (by omega : A.length-s≤s)]
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 by omega) with hz|ho|ht|hh
  · left
    have hs : s=A.length := by rcases hmin with h|h <;> omega
    exact (original_full_size g H hs).1
  · rw [ho] at E
    have he := (exact_one g A).mp E.1
    have hn := he.length_eq
    rcases hmin with h|h
    · left; omega
    · right; left; omega
  · rw [ht] at E
    have hm := h2 E.1 (by omega)
    have hcard := exact_card g E.1
    rw [hm] at hcard
    have hs : s=2 := by rcases hmin with h|h <;> omega
    right; right; left
    exact ⟨hs,hcard.trans (by decide)⟩
  · rw [hh] at E
    have hm := h3 E.1 (by omega)
    have hcard := exact_card g E.1
    rw [hm] at hcard
    have hs : s=3 := by rcases hmin with h|h <;> omega
    right; right; right
    exact ⟨hs,hcard.trans (by decide)⟩

-- Literal cyclic witnesses for the two exceptional groups. All operation
-- laws of these particular finite presentations are kernel checked.
def C6 : FiniteAbelian (Fin 6) where
  zero := 0
  add := (·+·)
  neg := (-·)
  assoc := by decide
  comm := by decide
  zero_add := by decide
  neg_add := by decide
  elems := List.finRange 6
  nodup := List.nodup_finRange _
  complete := List.mem_finRange

def C20 : FiniteAbelian (Fin 20) where
  zero := 0
  add := (·+·)
  neg := (-·)
  assoc := by decide
  comm := by decide
  zero_add := by decide
  neg_add := by decide
  elems := List.finRange 20
  nodup := List.nodup_finRange _
  complete := List.mem_finRange

theorem exceptional_two_exists : PerfectExact C6 [0,1,2,4] 2 := by
  refine ⟨by decide,(exact_iff_enumeration C6 _ _).mpr ?_⟩
  exact ⟨by decide,by decide,by decide⟩

theorem exceptional_three_exists : PerfectExact C20 [0,1,2,4,7,13] 3 := by
  refine ⟨by decide,(exact_iff_enumeration C20 _ _).mpr ?_⟩
  exact ⟨by decide,by decide,by decide⟩

#print axioms exact_iff_indexed
#print axioms original_full_size
#print axioms cardinal_classification
#print axioms exceptional_two_exists
#print axioms exceptional_three_exists

#print axioms exact_complement_iff
#print axioms smaller_layer_injective
#print axioms exact_iff_enumeration
#print axioms exact_card
#print axioms exact_one
#print axioms whole_group_complement
#print axioms effective_radius
end Q12A21Original
