import Compression18

/-! End-to-end finite simple matroid strong arboricity from integer rank axioms.
    Agent 18, 2026-12-07. No Mathlib or external theorem oracle required. -/

namespace DensityCompression18
universe u
variable {V : Type u}

def diff (a b : Set V) : Set V := fun x => a x /\ ¬ b x

def insert (a : Set V) (x : V) : Set V := union a (singleton x)

def empty : Set V := fun _ => False

theorem set_ext {a b : Set V} (h : forall x, a x ↔ b x) : a = b := by
  funext x
  exact propext (h x)

theorem set_sub_refl (a : Set V) : Sub a a := fun _ h => h

theorem set_sub_trans {a b c : Set V} (h : Sub a b) (h' : Sub b c) : Sub a c :=
  fun x hx => h' x (h x hx)

theorem union_sub {a b c : Set V} (ha : Sub a c) (hb : Sub b c) : Sub (union a b) c := by
  intro x hx
  rcases hx with h | h
  · exact ha x h
  · exact hb x h

theorem set_union_diff {a b : Set V} (h : Sub a b) : union a (diff b a) = b := by
  classical
  apply set_ext
  intro x
  constructor
  · intro hx
    rcases hx with ha | hb
    · exact h x ha
    · exact hb.1
  · intro hx
    by_cases ha : a x
    · exact Or.inl ha
    · exact Or.inr ⟨hx,ha⟩

theorem inter_diff_empty (a b : Set V) : inter a (diff b a) = empty := by
  apply set_ext
  intro x
  exact ⟨fun h => h.2.2 h.1, False.elim⟩

theorem card_empty (gs : List V) : card gs empty = 0 := by
  classical
  induction gs with
  | nil => rfl
  | cons x gs ih => simp [card_cons,empty,ih]

theorem card_nonneg (gs : List V) (a : Set V) : 0 ≤ card gs a := by
  classical
  induction gs with
  | nil => simp [card,count]
  | cons x gs ih =>
    rw [card_cons]
    split <;> omega

theorem card_mono (gs : List V) {a b : Set V} (h : Sub a b) : card gs a ≤ card gs b := by
  classical
  induction gs with
  | nil => simp [card,count]
  | cons x gs ih =>
    rw [card_cons,card_cons]
    by_cases ha : a x
    · have hb := h x ha
      simp [ha,hb,ih]
    · simp [ha]
      split <;> omega

theorem card_diff_add (gs : List V) {a b : Set V} (h : Sub a b) :
    card gs a + card gs (diff b a) = card gs b := by
  have hm := card_modular gs a (diff b a)
  rw [set_union_diff h,inter_diff_empty,card_empty] at hm
  omega

theorem card_singleton (gs : List V) (hg : gs.Nodup) {e : V} (he : e ∈ gs) :
    card gs (singleton e) = 1 := by
  classical
  letI : DecidableEq V := fun a b => Classical.propDecidable (a = b)
  have h := card_ofList gs [e] hg (by simp) (by intro x hx; simp at hx; simpa [hx] using he)
  have heq : ofList [e] = singleton e := by
    apply set_ext
    intro x
    simp [ofList,singleton]
  rw [heq] at h
  exact h

theorem card_insert (gs : List V) (hg : gs.Nodup) {e : V} (he : e ∈ gs) {a : Set V}
    (hna : ¬ a e) : card gs (insert a e) = card gs a + 1 := by
  have hm := card_modular gs a (singleton e)
  have hi : inter a (singleton e) = empty := by
    apply set_ext
    intro x
    constructor
    · intro hx
      have hx' : x = e := hx.2
      exact hna (hx' ▸ hx.1)
    · exact False.elim
  rw [hi,card_empty,card_singleton gs hg he] at hm
  change card gs (insert a e) + 0 = card gs a + 1 at hm
  simpa using hm

-- The standard rank axioms, on a finite ground list that enumerates the type.
-- Nonnegative integer rank, bounded by cardinality, monotone and submodular.
structure RankMatroid (gs : List V) where
  rank : Set V -> Int
  nonneg : forall a, 0 ≤ rank a
  upper : forall a, rank a ≤ card gs a
  mono : forall a b, Sub a b -> rank a ≤ rank b
  submodular : forall a b, rank (union a b) + rank (inter a b) ≤ rank a + rank b

variable {gs : List V}

def Independent (M : RankMatroid gs) (a : Set V) : Prop := M.rank a = card gs a

def Circuit (M : RankMatroid gs) (a : Set V) : Prop :=
  M.rank a < card gs a /\ forall b, Sub b a -> (Exists fun x => a x /\ ¬ b x) -> Independent M b

def BrokenIn (M : RankMatroid gs) (I : Set V) (e : V) (C : Set V) : Prop :=
  Circuit M C /\ C e /\ Sub (diff C (singleton e)) I

def Strong {P : Type} (M : RankMatroid gs) (c : V -> P) : Prop :=
  forall C, Circuit M C -> forall e, C e -> forall p : P,
    Exists fun x => C x /\ x ≠ e /\ c x ≠ p

def Simple (M : RankMatroid gs) : Prop :=
  forall C, Circuit M C -> forall e, C e ->
    Exists fun a => Exists fun b => C a /\ C b /\ a ≠ e /\ b ≠ e /\ a ≠ b

theorem rank_empty (M : RankMatroid gs) : M.rank empty = 0 := by
  have hu := M.upper empty
  rw [card_empty] at hu
  have hl := M.nonneg empty
  omega

theorem indep_sub (M : RankMatroid gs) {a b : Set V} (hi : Independent M b) (h : Sub a b) : Independent M a := by
  unfold Independent at hi ⊢
  have hm := M.submodular a (diff b a)
  rw [set_union_diff h,inter_diff_empty,rank_empty] at hm
  have hu := M.upper a
  have hd := M.upper (diff b a)
  have hc := card_diff_add gs h
  omega

theorem circuit_not_subset (M : RankMatroid gs) {I C : Set V}
    (hi : Independent M I) (hc : Circuit M C) : ¬ Sub C I := by
  intro hs
  have hj := indep_sub M hi hs
  exact (Int.not_lt_of_ge (Int.le_of_eq hj.symm)) hc.1

theorem broken_missing (M : RankMatroid gs) {I C : Set V} {e : V}
    (hi : Independent M I) (hb : BrokenIn M I e C) : ¬ I e := by
  classical
  intro he
  apply circuit_not_subset M hi hb.1
  intro x hx
  by_cases hxe : x = e
  · exact hxe.symm ▸ he
  · exact hb.2.2 x ⟨hx,hxe⟩

theorem support_insert {C : Set V} {e : V} (he : C e) : insert (diff C (singleton e)) e = C := by
  classical
  apply set_ext
  intro x
  constructor
  · intro hx
    rcases hx with h | h
    · exact h.1
    · exact (show x = e from h).symm ▸ he
  · intro hx
    by_cases h : x = e
    · exact Or.inr h
    · exact Or.inl ⟨hx,h⟩

theorem broken_spans (M : RankMatroid gs) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    {I C : Set V} {e : V} (hb : BrokenIn M I e C) :
    M.rank (insert (diff C (singleton e)) e) = M.rank (diff C (singleton e)) := by
  let S := diff C (singleton e)
  have hs : Sub S C := fun _ h => h.1
  have hne : ¬ S e := fun h => h.2 rfl
  have hi := hb.1.2 S hs ⟨e,hb.2.1,hne⟩
  have hc := card_insert gs hg (hfull e) hne
  have heq : insert S e = C := support_insert hb.2.1
  change M.rank (insert S e) = M.rank S
  rw [heq] at hc ⊢
  have h1 := hb.1.1
  have h2 := M.mono S C hs
  unfold Independent at hi
  omega

theorem broken_unique_rank (M : RankMatroid gs) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    {I C D : Set V} {e : V} (hi : Independent M I)
    (hc : BrokenIn M I e C) (hd : BrokenIn M I e D) : C = D := by
  classical
  let S := diff C (singleton e)
  let T := diff D (singleton e)
  have heI := broken_missing M hi hc
  have hS : Sub S I := hc.2.2
  have hT : Sub T I := hd.2.2
  have hU := indep_sub M hi (union_sub hS hT)
  have hSi := indep_sub M hi hS
  have hTi := indep_sub M hi hT
  have hs := broken_spans M hg hfull hc
  have ht := broken_spans M hg hfull hd
  have hsub := M.submodular (insert S e) (insert T e)
  have hUS : Sub (union S T) (union (insert S e) (insert T e)) := by
    intro x hx
    rcases hx with h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inr (Or.inl h)
  have hIS : inter (insert S e) (insert T e) = insert (inter S T) e := by
    apply set_ext
    intro x
    simp only [inter,insert,union,singleton]
    by_cases h : x = e <;> simp [h]
  rw [hIS] at hsub
  change M.rank (insert S e) = M.rank S at hs
  change M.rank (insert T e) = M.rank T at ht
  rw [hs,ht] at hsub
  have hM := M.mono _ _ hUS
  have hcard := card_modular gs S T
  unfold Independent at hU hSi hTi
  have hR : M.rank (insert (inter S T) e) ≤ card gs (inter S T) := by omega
  have heST : ¬ inter S T e := fun h => heI (hS e h.1)
  have hcST := card_insert gs hg (hfull e) heST
  have hSC : Sub (insert (inter S T) e) C := by
    intro x hx
    rcases hx with h | h
    · exact h.1.1
    · exact (show x = e from h).symm ▸ hc.2.1
  have hSD : Sub (insert (inter S T) e) D := by
    intro x hx
    rcases hx with h | h
    · exact h.2.1
    · exact (show x = e from h).symm ▸ hd.2.1
  apply set_ext
  intro x
  constructor
  · intro hx
    apply Classical.byContradiction
    intro hnx
    have hne : ¬ insert (inter S T) e x := fun h => hnx (hSD x h)
    have hI := hc.1.2 _ hSC ⟨x,hx,hne⟩
    unfold Independent at hI
    omega
  · intro hx
    apply Classical.byContradiction
    intro hnx
    have hne : ¬ insert (inter S T) e x := fun h => hnx (hSC x h)
    have hI := hd.1.2 _ hSD ⟨x,hx,hne⟩
    unfold Independent at hI
    omega


theorem span_mono (M : RankMatroid gs) {A S : Set V} {e : V}
    (hsub : Sub S A) (hs : M.rank (insert S e) = M.rank S) :
    M.rank (insert A e) = M.rank A := by
  have h := M.submodular A (insert S e)
  have heq : union A (insert S e) = insert A e := by
    apply set_ext
    intro x
    constructor
    · intro hx
      rcases hx with ha | hs
      · exact Or.inl ha
      · rcases hs with hh | he
        · exact Or.inl (hsub x hh)
        · exact Or.inr he
    · intro hx
      rcases hx with hA | he
      · exact Or.inl hA
      · exact Or.inr (Or.inr he)
  rw [heq,hs] at h
  have hi := M.mono S (inter A (insert S e)) (fun x hx => ⟨hsub x hx,Or.inl hx⟩)
  have hm := M.mono A (insert A e) (fun _ hx => Or.inl hx)
  omega

theorem rank_add_list (M : RankMatroid gs) (U : Set V) (xs : List V)
    (hspan : forall x, x ∈ xs -> M.rank (insert U x) = M.rank U) :
    M.rank (union U (ofList xs)) = M.rank U := by
  induction xs with
  | nil =>
    have heq : union U (ofList []) = U := by
      apply set_ext
      intro x
      simp [union,ofList]
    rw [heq]
  | cons x ys ih =>
    have hr := ih (fun y hy => hspan y (List.mem_cons_of_mem x hy))
    have h := span_mono M (A := union U (ofList ys)) (S := U) (e := x)
      (fun _ hx => Or.inl hx) (hspan x List.mem_cons_self)
    have heq : union U (ofList (x::ys)) = insert (union U (ofList ys)) x := by
      apply set_ext
      intro v
      simp only [union,insert,singleton,ofList,List.mem_cons]
      constructor
      · intro hv
        rcases hv with hu | he | hy
        · exact Or.inl (Or.inl hu)
        · exact Or.inr he
        · exact Or.inl (Or.inr hy)
      · intro hv
        rcases hv with (hu | hy) | he
        · exact Or.inl hu
        · exact Or.inr (Or.inr hy)
        · exact Or.inr (Or.inl he)
    rw [heq,h,hr]

theorem rank_add_set (M : RankMatroid gs) (hfull : forall x : V, x ∈ gs) (U J : Set V)
    (hspan : forall x, J x -> M.rank (insert U x) = M.rank U) :
    M.rank (union U J) = M.rank U := by
  classical
  let xs := gs.filter (fun x => decide (J x))
  have heq : ofList xs = J := by
    apply set_ext
    intro x
    simp only [ofList,xs,List.mem_filter,decide_eq_true_eq]
    exact ⟨fun h => h.2, fun h => ⟨hfull x,h⟩⟩
  have h := rank_add_list M U xs (fun x hx => hspan x (by rw [← heq]; exact hx))
  rw [heq] at h
  exact h

def classSet {k : Nat} (part : V -> Fin k) (i : Fin k) : Set V := fun x => part x = i

theorem sum_map_add {A : Type u} (xs : List A) (f g : A -> Int) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_onehot {k : Nat} (xs : List (Fin k)) (i : Fin k) (hnd : xs.Nodup) :
    (xs.map (fun j => if i = j then (1:Int) else 0)).sum = if i ∈ xs then 1 else 0 := by
  induction xs with
  | nil => simp
  | cons j xs ih =>
    have hne := (List.nodup_cons.mp hnd).1
    have hi := ih (List.nodup_cons.mp hnd).2
    simp only [List.map_cons,List.sum_cons,hi,List.mem_cons]
    by_cases h : i = j
    · subst j
      simp [hne]
    · simp [h]

theorem sum_zero {A : Type u} (xs : List A) : (xs.map (fun _ => (0:Int))).sum = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]

theorem card_partition {k : Nat} (gs : List V) (part : V -> Fin k) (A : Set V) :
    card gs A = ((List.finRange k).map (fun i => card gs (inter A (classSet part i)))).sum := by
  classical
  induction gs with
  | nil => simp [card,count,sum_zero]
  | cons x xs ih =>
    simp only [card_cons,inter,classSet,sum_map_add,← ih]
    by_cases ha : A x
    · simp only [ha,true_and,ite_true]
      have h := sum_onehot (List.finRange k) (part x) (List.nodup_finRange k)
      simp at h
      rw [h]
    · simp [ha,sum_zero]

theorem sum_le_const_mul {A : Type u} (xs : List A) (f : A -> Int) (b : Int)
    (h : forall i, i ∈ xs -> f i ≤ b) : (xs.map f).sum ≤ Int.ofNat xs.length * b := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x List.mem_cons_self
    have hxs := ih (fun i hi => h i (List.mem_cons_of_mem x hi))
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    have he : Int.ofNat (xs.length+1) = Int.ofNat xs.length+1 := rfl
    rw [he,Int.add_mul,Int.one_mul]
    omega

theorem partition_rank_bound (M : RankMatroid gs) {k : Nat} (part : V -> Fin k)
    (hi : forall i, Independent M (classSet part i)) (A : Set V) :
    card gs A ≤ Int.ofNat k * M.rank A := by
  rw [card_partition gs part A]
  have hb : forall i, card gs (inter A (classSet part i)) ≤ M.rank A := by
    intro i
    have h := indep_sub M (hi i) (a := inter A (classSet part i)) (fun _ h => h.2)
    have hm := M.mono (inter A (classSet part i)) A (fun _ h => h.1)
    unfold Independent at h
    omega
  have h := sum_le_const_mul (List.finRange k) (fun i => card gs (inter A (classSet part i)))
    (M.rank A) (fun i _ => hb i)
  simpa using h

-- A finite list indexes exactly one selected broken support for each missing element.
noncomputable def selectedSupport (M : RankMatroid gs) (I : Set V) (e : V) : Option (Set V) := by
  classical
  exact if h : Exists fun C => BrokenIn M I e C then some (diff (Classical.choose h) (singleton e)) else none

theorem selected_spec (M : RankMatroid gs) (I : Set V) (e : V) (S : Set V)
    (h : selectedSupport M I e = some S) :
    Exists fun C => BrokenIn M I e C /\ S = diff C (singleton e) := by
  classical
  unfold selectedSupport at h
  split at h
  · rename_i hC
    exact ⟨Classical.choose hC,Classical.choose_spec hC,(Option.some.inj h).symm⟩
  · simp at h

theorem selected_of_broken (M : RankMatroid gs) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    {I C : Set V} {e : V} (hi : Independent M I) (hb : BrokenIn M I e C) :
    selectedSupport M I e = some (diff C (singleton e)) := by
  classical
  unfold selectedSupport
  split
  · rename_i hC
    have heq := broken_unique_rank M hg hfull hi (Classical.choose_spec hC) hb
    rw [heq]
  · rename_i hn
    exact False.elim (hn ⟨C,hb⟩)

noncomputable def supportList (M : RankMatroid gs) (I : Set V) : List (Set V) :=
  gs.filterMap (selectedSupport M I)

def active (f : V -> Option (Set V)) (U : Set V) : Set V :=
  fun e => Exists fun S => f e = some S /\ Sub S U

theorem count_filterMap (xs : List V) (f : V -> Option (Set V)) (U : Set V) :
    count (xs.filterMap f) U = card xs (active f U) := by
  classical
  induction xs with
  | nil => rfl
  | cons e xs ih =>
    rw [card_cons,← ih]
    cases hf : f e with
    | none =>
      have hn : ¬ active f U e := by
        intro h
        obtain ⟨S,hS,_⟩ := h
        simp [hf] at hS
      simp [hf,hn]
    | some S =>
      have he : active f U e ↔ Sub S U := by
        constructor
        · intro h
          obtain ⟨T,hT,hsub⟩ := h
          rw [hf] at hT
          have heq := Option.some.inj hT
          simpa [heq] using hsub
        · exact fun h => ⟨S,hf,h⟩
      simp [hf,count,ind,he]

theorem support_valid (M : RankMatroid gs) (hfull : forall x : V, x ∈ gs) (hs : Simple M)
    (I : Set V) : forall S, S ∈ supportList M I -> Valid gs S := by
  intro S hS
  obtain ⟨e,he,hsel⟩ := List.mem_filterMap.mp hS
  obtain ⟨C,hb,heq⟩ := selected_spec M I e S hsel
  obtain ⟨v,w,hv,hw,hve,hwe,hvw⟩ := hs C hb.1 e hb.2.1
  rw [heq]
  exact ⟨⟨v,w,⟨hv,hve⟩,⟨hw,hwe⟩,Ne.symm hvw⟩,fun x _ => hfull x⟩

-- All active missing elements lie outside the part and are spanned by the part's intersection with A.
theorem support_rank_union (M : RankMatroid gs) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    (I A : Set V) (hi : Independent M I) :
    let U := inter I A
    let J := active (selectedSupport M I) A
    M.rank (union U J) = card gs U /\ card gs (union U J) = card gs U + card gs J := by
  dsimp only
  let U := inter I A
  let J := active (selectedSupport M I) A
  have hu := indep_sub M hi (a := U) (fun _ h => h.1)
  have hspan : forall e, J e -> M.rank (insert U e) = M.rank U := by
    intro e he
    obtain ⟨S,hS,hsub⟩ := he
    obtain ⟨C,hb,heq⟩ := selected_spec M I e S hS
    have hSU : Sub (diff C (singleton e)) U := by
      intro x hx
      exact ⟨hb.2.2 x hx,hsub x (heq.symm ▸ hx)⟩
    exact span_mono M hSU (broken_spans M hg hfull hb)
  have hr := rank_add_set M hfull U J hspan
  have hdis : inter U J = empty := by
    apply set_ext
    intro x
    constructor
    · intro h
      obtain ⟨S,hS,_⟩ := h.2
      obtain ⟨C,hb,_⟩ := selected_spec M I x S hS
      exact broken_missing M hi hb h.1.1
    · exact False.elim
  have hc := card_modular gs U J
  rw [hdis,card_empty,Int.add_zero] at hc
  change M.rank (union U J) = card gs U /\ card gs (union U J) = card gs U + card gs J
  exact ⟨hr.trans hu,hc⟩


theorem support_feasible (M : RankMatroid gs) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    (d : Nat) (part : V -> Fin (d+1)) (hi : forall i, Independent M (classSet part i)) (i : Fin (d+1)) :
    feasible (affineCapacity gs (Int.ofNat d) 0) (supportList M (classSet part i)) := by
  classical
  intro A
  let I := classSet part i
  let U := inter I A
  let J := active (selectedSupport M I) A
  have h := support_rank_union M hg hfull I A (hi i)
  change M.rank (union U J) = card gs U /\ card gs (union U J) = card gs U + card gs J at h
  have hp := partition_rank_bound M part hi (union U J)
  rw [h.1,h.2] at hp
  have heq : Int.ofNat (d+1) = Int.ofNat d + 1 := rfl
  rw [heq,Int.add_mul,Int.one_mul] at hp
  have hsub : card gs U ≤ card gs A := card_mono gs (fun _ hx => hx.2)
  have hmul := Int.mul_le_mul_of_nonneg_left hsub (show 0 ≤ Int.ofNat d from Int.natCast_nonneg _)
  change count (gs.filterMap (selectedSupport M I)) A ≤ _
  rw [count_filterMap]
  change card gs J ≤ _
  simp only [affineCapacity,ite_self,Int.sub_zero]
  omega

theorem card_empty_of_no_member (gs : List V) (A : Set V) (h : ¬ Exists fun x => A x) : card gs A = 0 := by
  have heq : A = empty := by
    apply set_ext
    intro x
    exact ⟨fun hx => h ⟨x,hx⟩,False.elim⟩
  rw [heq,card_empty]

theorem card_pos_of_member (gs : List V) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    (A : Set V) (h : Exists fun x => A x) : 1 ≤ card gs A := by
  obtain ⟨x,hx⟩ := h
  have hs : Sub (singleton x) A := fun y hy => (show y = x from hy).symm ▸ hx
  have hh := card_mono gs hs
  rw [card_singleton gs hg (hfull x)] at hh
  exact hh

theorem support_feasible_strict (M : RankMatroid gs) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    (d : Nat) (hd : 1 ≤ d) (part : V -> Fin (d+1)) (hi : forall i, Independent M (classSet part i))
    (hstrict : forall A, (Exists fun x => A x) -> card gs A < Int.ofNat (d+1) * M.rank A)
    (i : Fin (d+1)) : feasible (affineCapacity gs (Int.ofNat d) 1) (supportList M (classSet part i)) := by
  classical
  intro A
  let I := classSet part i
  let U := inter I A
  let J := active (selectedSupport M I) A
  have h := support_rank_union M hg hfull I A (hi i)
  change M.rank (union U J) = card gs U /\ card gs (union U J) = card gs U + card gs J at h
  change count (gs.filterMap (selectedSupport M I)) A ≤ _
  rw [count_filterMap]
  change card gs J ≤ _
  by_cases ha : Exists fun x => A x
  · simp only [affineCapacity,ha,ite_true]
    by_cases hj : Exists fun x => union U J x
    · have hp := hstrict (union U J) hj
      rw [h.1,h.2] at hp
      have heq : Int.ofNat (d+1) = Int.ofNat d + 1 := rfl
      rw [heq,Int.add_mul,Int.one_mul] at hp
      have hsub : card gs U ≤ card gs A := card_mono gs (fun _ hx => hx.2)
      have hmul := Int.mul_le_mul_of_nonneg_left hsub (show 0 ≤ Int.ofNat d from Int.natCast_nonneg _)
      omega
    · have hn : ¬ Exists fun x => J x := fun ⟨x,hx⟩ => hj ⟨x,Or.inr hx⟩
      rw [card_empty_of_no_member gs J hn]
      have hpos := card_pos_of_member gs hg hfull A ha
      have hge : 1 ≤ Int.ofNat d := Int.ofNat_le.mpr hd
      have hm := Int.mul_le_mul_of_nonneg_right hge (card_nonneg gs A)
      rw [Int.one_mul] at hm
      omega
  · simp only [affineCapacity,ha,ite_false,card_empty_of_no_member gs A ha,Int.mul_zero,Int.sub_zero]
    have hp := support_feasible M hg hfull d part hi i A
    change count (gs.filterMap (selectedSupport M I)) A ≤ _ at hp
    rw [count_filterMap] at hp
    change card gs J ≤ _ at hp
    simpa [affineCapacity,card_empty_of_no_member gs A ha] using hp

-- Color every part's fundamental-support family with a common bounded palette,
-- then take disjoint palettes to exclude all (unordered) circuit deletions.
theorem combine_support_colorings (M : RankMatroid gs) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    {k t : Nat} (part : V -> Fin k) (hi : forall i, Independent M (classSet part i))
    (hc : forall i : Fin k, Exists fun c : V -> Nat => (forall x, x ∈ gs -> c x < t) /\
      forall S, S ∈ supportList M (classSet part i) ->
        Exists fun v => Exists fun w => S v /\ S w /\ c v ≠ c w) :
    Exists fun color : V -> Fin k × Fin t => Strong M color := by
  classical
  let shade : Fin k -> V -> Nat := fun i => Classical.choose (hc i)
  have hshade : forall i : Fin k, (forall x, x ∈ gs -> shade i x < t) /\
    forall S, S ∈ supportList M (classSet part i) ->
      Exists fun v => Exists fun w => S v /\ S w /\ shade i v ≠ shade i w :=
    fun i => Classical.choose_spec (hc i)
  let color : V -> Fin k × Fin t := fun x => (part x, ⟨shade (part x) x,(hshade (part x)).1 x (hfull x)⟩)
  refine ⟨color,?_⟩
  intro C hC e he p
  apply Classical.byContradiction
  intro hn
  have hm : forall x, C x -> x ≠ e -> color x = p := by
    intro x hx hxe
    apply Classical.byContradiction
    intro hne
    exact hn ⟨x,hx,hxe,hne⟩
  have hb : BrokenIn M (classSet part p.1) e C := ⟨hC,he,fun x hx => congrArg Prod.fst (hm x hx.1 hx.2)⟩
  have hsel := selected_of_broken M hg hfull (hi p.1) hb
  have hmem : diff C (singleton e) ∈ supportList M (classSet part p.1) :=
    List.mem_filterMap.mpr ⟨e,hfull e,hsel⟩
  obtain ⟨v,w,hv,hw,hneq⟩ := (hshade p.1).2 _ hmem
  have hvp : part v = p.1 := hb.2.2 v hv
  have hwp : part w = p.1 := hb.2.2 w hw
  have heq := congrArg (fun q : Fin k × Fin t => q.2.val) ((hm v hv.1 hv.2).trans (hm w hw.1 hw.2).symm)
  change shade (part v) v = shade (part w) w at heq
  rw [hvp,hwp] at heq
  exact hneq heq

def packedPalette (k t : Nat) (q : Fin k × Fin t) : Fin (k*t) :=
  ⟨q.1.val*t+q.2.val,by
    have h := Nat.mul_le_mul_right t (show q.1.val+1 ≤ k from q.1.isLt)
    rw [Nat.add_mul,Nat.one_mul] at h
    have hq := q.2.isLt
    omega⟩

theorem packedPalette_inj {k t : Nat} (p q : Fin k × Fin t) (h : packedPalette k t p = packedPalette k t q) : p = q := by
  have he := congrArg Fin.val h
  change p.1.val*t+p.2.val = q.1.val*t+q.2.val at he
  have h1 : p.1.val = q.1.val := by
    apply Classical.byContradiction
    intro hn
    rcases Nat.lt_or_gt_of_ne hn with hlt | hgt
    · have hm := Nat.mul_le_mul_right t (show p.1.val+1 ≤ q.1.val from hlt)
      rw [Nat.add_mul,Nat.one_mul] at hm
      have hp := p.2.isLt
      omega
    · have hm := Nat.mul_le_mul_right t (show q.1.val+1 ≤ p.1.val from hgt)
      rw [Nat.add_mul,Nat.one_mul] at hm
      have hq := q.2.isLt
      omega
  have h2 : p.2.val = q.2.val := by rw [h1] at he; omega
  exact Prod.ext (Fin.ext h1) (Fin.ext h2)

theorem pack_strong (M : RankMatroid gs) {k t : Nat} (c : V -> Fin k × Fin t) (h : Strong M c) :
    Strong M (fun x => packedPalette k t (c x)) := by
  classical
  intro C hC e he p
  apply Classical.byContradiction
  intro hn
  have hm : forall x, C x -> x ≠ e -> packedPalette k t (c x) = p := by
    intro x hx hxe
    apply Classical.byContradiction
    intro hne
    exact hn ⟨x,hx,hxe,hne⟩
  obtain ⟨x,hx,hxe,_⟩ := h C hC e he (c e)
  obtain ⟨y,hy,hye,hyx⟩ := h C hC e he (c x)
  exact hyx (packedPalette_inj (c y) (c x) ((hm y hy hye).trans (hm x hx hxe).symm))

-- End-to-end theorem: a partition into k=d+1 independent sets gives
-- a strong coloring with (d+1)(2d+1) colors. No Hall or rank result is assumed
-- except the four standard matroid rank axioms and simplicity.
theorem matroid_strong_arboricity (M : RankMatroid gs) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    (hs : Simple M) (d : Nat) (part : V -> Fin (d+1)) (hi : forall i, Independent M (classSet part i)) :
    Exists fun c : V -> Fin ((d+1)*(2*d+1)) => Strong M c := by
  classical
  letI : DecidableEq V := fun a b => Classical.propDecidable (a = b)
  have hc := fun i => weak_coloring gs d (supportList M (classSet part i)) hg
    (support_feasible M hg hfull d part hi i) (support_valid M hfull hs (classSet part i))
  obtain ⟨c,hc'⟩ := combine_support_colorings M hg hfull part hi hc
  exact ⟨fun x => packedPalette _ _ (c x),pack_strong M c hc'⟩

-- Strict fractional density (< k on every nonempty subset) saves one shade per part.
theorem matroid_strong_arboricity_strict (M : RankMatroid gs) (hg : gs.Nodup) (hfull : forall x : V, x ∈ gs)
    (hs : Simple M) (d : Nat) (hd : 1 ≤ d) (part : V -> Fin (d+1)) (hi : forall i, Independent M (classSet part i))
    (hstrict : forall A, (Exists fun x => A x) -> card gs A < Int.ofNat (d+1) * M.rank A) :
    Exists fun c : V -> Fin ((d+1)*(2*d)) => Strong M c := by
  classical
  letI : DecidableEq V := fun a b => Classical.propDecidable (a = b)
  have hc := fun i => weak_coloring_strict gs d (supportList M (classSet part i)) hg
    (support_feasible_strict M hg hfull d hd part hi hstrict i) (support_valid M hfull hs (classSet part i))
  obtain ⟨c,hc'⟩ := combine_support_colorings M hg hfull part hi hc
  exact ⟨fun x => packedPalette _ _ (c x),pack_strong M c hc'⟩

#print axioms broken_unique_rank
#print axioms partition_rank_bound
#print axioms support_feasible
#print axioms support_feasible_strict
#print axioms combine_support_colorings
#print axioms matroid_strong_arboricity
#print axioms matroid_strong_arboricity_strict

end DensityCompression18
