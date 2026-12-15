import Std

/-! Infinite hereditary-family comparison (Galvin/Gasparis), represented by
strictly increasing finite lists of natural numbers. No analytic or ordinal
assumptions enter this combinatorial component. -/
namespace Galvin100

abbrev SetN := Nat → Prop
abbrev Family := List Nat → Prop

def Sub (B C : SetN) : Prop := ∀ ⦃n⦄, B n → C n
def Unbounded (B : SetN) : Prop := ∀ M, ∃ n, M ≤ n ∧ B n
def Tail (B : SetN) (m : Nat) : SetN := fun n => B n ∧ m < n

theorem sub_refl (B : SetN) : Sub B B := by intro n h; exact h
theorem sub_trans {B C D : SetN} (h : Sub B C) (k : Sub C D) : Sub B D :=
  by intro n hb; exact k (h hb)
theorem tail_sub (B : SetN) (m : Nat) : Sub (Tail B m) B := by intro n h; exact h.1
theorem tail_unbounded {B : SetN} (hB : Unbounded B) (m : Nat) : Unbounded (Tail B m) := by
  intro M
  obtain ⟨n,hn,hbn⟩ := hB (M+m+1)
  exact ⟨n,by omega,hbn,by omega⟩

theorem exists_min {B : SetN} (h : ∃ n, B n) : ∃ n, B n ∧ ∀ m, B m → n ≤ m := by
  classical
  obtain ⟨n,hn⟩ := h
  have aux : ∀ k, (∃ i, i ≤ k ∧ B i) → ∃ j, B j ∧ ∀ m, B m → j ≤ m := by
    intro k
    induction k with
    | zero =>
      rintro ⟨i,hi,hbi⟩
      have he : i=0 := by omega
      subst i
      exact ⟨0,hbi,fun _ _ => Nat.zero_le _⟩
    | succ k ih =>
      intro hex
      by_cases hsmall : ∃ i, i ≤ k ∧ B i
      · exact ih hsmall
      · obtain ⟨i,hi,hbi⟩ := hex
        have he : i=k+1 := by
          apply Classical.byContradiction; intro hh
          exact hsmall ⟨i,by omega,hbi⟩
        subst i
        exact ⟨k+1,hbi,fun m hm => by
          apply Classical.byContradiction; intro hh
          exact hsmall ⟨m,by omega,hm⟩⟩
  exact aux n ⟨n,Nat.le_refl _,hn⟩

inductive Prefix : List Nat → SetN → Prop where
  | nil (B) : Prefix [] B
  | cons {B : SetN} {n : Nat} {s : List Nat}
      (hn : B n) (hmin : ∀ m, B m → n ≤ m) (ht : Prefix s (Tail B n)) :
      Prefix (n::s) B

theorem prefix_subset {s : List Nat} {B : SetN} (h : Prefix s B) : ∀ n ∈ s, B n := by
  induction h with
  | nil => simp
  | cons hn hmin ht ih =>
    intro n h
    simp only [List.mem_cons] at h
    rcases h with rfl | h
    · exact hn
    · exact (ih n h).1

theorem prefix_sorted {s : List Nat} {B : SetN} (h : Prefix s B) :
    s.Pairwise (· < ·) := by
  induction h with
  | nil => simp
  | cons hn hmin ht ih =>
    apply List.pairwise_cons.mpr
    exact ⟨fun n hn => (prefix_subset ht n hn).2,ih⟩

theorem prefix_comparable {s t : List Nat} {B : SetN} (hs : Prefix s B) (ht : Prefix t B) :
    s.Sublist t ∨ t.Sublist s := by
  induction hs generalizing t with
  | nil => exact Or.inl (List.nil_sublist _)
  | @cons B n s hn hmin htail ih =>
    cases ht with
    | nil => exact Or.inr (List.nil_sublist _)
    | @cons B' m t hm hmin' ht' =>
      have he : n=m := Nat.le_antisymm (hmin m hm) (hmin' n hn)
      subst m
      rcases ih ht' with h|h
      · exact Or.inl (h.cons_cons _)
      · exact Or.inr (h.cons_cons _)

def Accepts (A : Family) (T : SetN) (s : List Nat) : Prop :=
  ∀ L, Unbounded L → Sub L T → ∃ t, Prefix t L ∧ A (s ++ t)
def Rejects (A : Family) (T : SetN) (s : List Nat) : Prop :=
  ∀ L, Unbounded L → Sub L T → ¬ Accepts A L s
def Decides (A : Family) (T : SetN) (s : List Nat) : Prop := Accepts A T s ∨ Rejects A T s

theorem accepts_sub {A : Family} {T U : SetN} {s} (h : Accepts A T s) (hU : Sub U T) :
    Accepts A U s := fun L hL hLU => h L hL (sub_trans hLU hU)
theorem rejects_sub {A : Family} {T U : SetN} {s} (h : Rejects A T s) (hU : Sub U T) :
    Rejects A U s := fun L hL hLU => h L hL (sub_trans hLU hU)
theorem decides_sub {A : Family} {T U : SetN} {s} (h : Decides A T s) (hU : Sub U T) :
    Decides A U s := h.elim (fun h => Or.inl (accepts_sub h hU)) (fun h => Or.inr (rejects_sub h hU))

theorem decide_one (A : Family) (T : SetN) (hT : Unbounded T) (s : List Nat) :
    ∃ U, Unbounded U ∧ Sub U T ∧ Decides A U s := by
  classical
  by_cases h : ∃ U, Unbounded U ∧ Sub U T ∧ Accepts A U s
  · obtain ⟨U,hU,hsub,ha⟩ := h
    exact ⟨U,hU,hsub,Or.inl ha⟩
  · exact ⟨T,hT,sub_refl T,Or.inr (fun L hL hsub ha => h ⟨L,hL,hsub,ha⟩)⟩

theorem decide_many (A : Family) (T : SetN) (hT : Unbounded T) (ss : List (List Nat)) :
    ∃ U, Unbounded U ∧ Sub U T ∧ ∀ s ∈ ss, Decides A U s := by
  induction ss generalizing T with
  | nil => exact ⟨T,hT,sub_refl T,by simp⟩
  | cons s ss ih =>
    obtain ⟨U,hU,hUT,hd⟩ := decide_one A T hT s
    obtain ⟨V,hV,hVU,hds⟩ := ih U hU
    refine ⟨V,hV,sub_trans hVU hUT,?_⟩
    intro t ht
    simp only [List.mem_cons] at ht
    rcases ht with rfl|ht
    · exact decides_sub hd hVU
    · exact hds t ht

def subs : List Nat → List (List Nat)
  | [] => [[]]
  | n::s => subs s ++ (subs s).map (List.cons n)

theorem sublist_mem_subs {s p : List Nat} (h : s.Sublist p) : s ∈ subs p := by
  induction h with
  | slnil => simp [subs]
  | cons n h ih => exact List.mem_append_left _ ih
  | cons_cons n h ih => exact List.mem_append_right _ (List.mem_map.mpr ⟨_,ih,rfl⟩)

theorem sorted_sublist_of_subset {s p : List Nat} (hs : s.Pairwise (· < ·))
    (hp : p.Pairwise (· < ·)) (h : ∀ n ∈ s, n ∈ p) : s.Sublist p := by
  induction p generalizing s with
  | nil =>
    cases s with
    | nil => exact List.Sublist.slnil
    | cons n t => exact False.elim (by simpa using h n (by simp))
  | cons n p ih =>
    cases s with
    | nil => exact List.nil_sublist _
    | cons m s =>
      have hmn : m ∈ n::p := h m (by simp)
      by_cases he : m=n
      · subst m
        apply List.Sublist.cons_cons
        apply ih (List.pairwise_cons.mp hs).2 (List.pairwise_cons.mp hp).2
        intro x hx
        have hxp := h x (by simp [hx])
        rcases List.mem_cons.mp hxp with he|he
        · have hh := (List.pairwise_cons.mp hs).1 x hx
          omega
        · exact he
      · apply List.Sublist.cons
        apply ih hs (List.pairwise_cons.mp hp).2
        intro x hx
        have hxp := h x hx
        rcases List.mem_cons.mp hxp with he'|he'
        · have hm : m∈p := (List.mem_cons.mp hmn).resolve_left he
          have hnm := (List.pairwise_cons.mp hp).1 m hm
          rcases List.mem_cons.mp hx with hx'|hx'
          · omega
          · have hh := (List.pairwise_cons.mp hs).1 x hx'
            omega
        · exact he'


theorem mem_subs_sublist {s p : List Nat} (h : s ∈ subs p) : s.Sublist p := by
  induction p generalizing s with
  | nil => simpa [subs] using h
  | cons n p ih =>
    simp only [subs, List.mem_append, List.mem_map] at h
    rcases h with h | ⟨t,ht,rfl⟩
    · exact (ih h).cons _
    · exact (ih ht).cons_cons _

structure FState (B : SetN) (P : SetN → List Nat → Prop) where
  p : List Nat
  T : SetN
  hT : Unbounded T
  hTB : Sub T B
  hpB : ∀ n ∈ p, B n
  sorted : p.Pairwise (· < ·)
  after : ∀ n ∈ p, ∀ m, T m → n < m
  ok : ∀ s, s.Sublist p → P T s

structure Advance {B : SetN} {P : SetN → List Nat → Prop} (S : FState B P) where
  label : Nat
  next : FState B P
  label_mem : S.T label
  prefix_eq : next.p = S.p ++ [label]
  tail_sub : Sub next.T S.T

def initState {B U : SetN} {P : SetN → List Nat → Prop} (hU : Unbounded U)
    (hUB : Sub U B) (hP : P U []) : FState B P where
  p := []
  T := U
  hT := hU
  hTB := hUB
  hpB := by simp
  sorted := by simp
  after := by simp
  ok := by
    intro s hs
    have he : s=[] := by simpa using hs
    subst s
    exact hP

def extendState {B : SetN} {P : SetN → List Nat → Prop} (S : FState B P)
    (n : Nat) (hn : S.T n) (U : SetN) (hU : Unbounded U)
    (hUT : Sub U (Tail S.T n)) (hP : ∀ s, s.Sublist (S.p ++ [n]) → P U s) : Advance S where
  label := n
  next := {
    p := S.p ++ [n]
    T := U
    hT := hU
    hTB := sub_trans (sub_trans hUT (tail_sub S.T n)) S.hTB
    hpB := by
      intro m hm
      rcases List.mem_append.mp hm with hm|hm
      · exact S.hpB m hm
      · have he : m=n := by simpa using hm
        subst m
        exact S.hTB hn
    sorted := by
      apply List.pairwise_append.mpr
      refine ⟨S.sorted, by simp, ?_⟩
      intro a ha b hb
      have he : b=n := by simpa using hb
      subst b
      exact S.after a ha n hn
    after := by
      intro a ha b hb
      have h := hUT hb
      rcases List.mem_append.mp ha with ha|ha
      · exact S.after a ha b h.1
      · have he : a=n := by simpa using ha
        subst a
        exact h.2
    ok := hP }
  label_mem := hn
  prefix_eq := rfl
  tail_sub := sub_trans hUT (tail_sub S.T n)

section Fusion
variable {B : SetN} {P : SetN → List Nat → Prop}
variable (initial : FState B P) (advance : (S : FState B P) → Advance S)

def chain : Nat → FState B P
  | 0 => initial
  | n+1 => (advance (chain n)).next

def lab (n : Nat) : Nat := (advance (chain initial advance n)).label

theorem chain_tail_sub {i j : Nat} (h : i ≤ j) :
    Sub (chain initial advance j).T (chain initial advance i).T := by
  induction j generalizing i with
  | zero =>
    have he : i=0 := by omega
    subst i
    exact sub_refl _
  | succ j ih =>
    by_cases he : i=j+1
    · subst i
      exact sub_refl _
    · exact sub_trans (advance (chain initial advance j)).tail_sub (ih (by omega))

theorem chain_prefix_sub {i j : Nat} (h : i ≤ j) :
    (chain initial advance i).p.Sublist (chain initial advance j).p := by
  induction j generalizing i with
  | zero =>
    have he : i=0 := by omega
    subst i
    exact List.Sublist.refl _
  | succ j ih =>
    by_cases he : i=j+1
    · subst i
      exact List.Sublist.refl _
    · change (chain initial advance i).p.Sublist (advance (chain initial advance j)).next.p
      rw [(advance (chain initial advance j)).prefix_eq]
      exact (ih (by omega)).trans (by simp)

theorem lab_mem (n : Nat) : (chain initial advance n).T (lab initial advance n) :=
  (advance (chain initial advance n)).label_mem

theorem lab_prefix {i j : Nat} (h : i < j) :
    lab initial advance i ∈ (chain initial advance j).p := by
  have hmem : lab initial advance i ∈ (chain initial advance (i+1)).p := by
    change lab initial advance i ∈ (advance (chain initial advance i)).next.p
    rw [(advance (chain initial advance i)).prefix_eq]
    simp [lab]
  exact (chain_prefix_sub initial advance (by omega : i+1≤j)).subset hmem

theorem lab_increasing {i j : Nat} (h : i < j) : lab initial advance i < lab initial advance j :=
  (chain initial advance j).after _ (lab_prefix initial advance h) _ (lab_mem initial advance j)

theorem lab_ge (i : Nat) : i ≤ lab initial advance i := by
  induction i with
  | zero => exact Nat.zero_le _
  | succ i ih =>
    have hi : lab initial advance i < lab initial advance (Nat.succ i) := lab_increasing initial advance (Nat.lt_succ_self i)
    exact Nat.lt_of_le_of_lt ih hi

def fused : SetN := fun n => ∃ i, n = lab initial advance i

theorem fused_unbounded : Unbounded (fused initial advance) := by
  intro M
  exact ⟨lab initial advance M,lab_ge initial advance M,M,rfl⟩

theorem fused_subset : Sub (fused initial advance) initial.T := by
  rintro n ⟨i,rfl⟩
  exact chain_tail_sub initial advance (Nat.zero_le i) (lab_mem initial advance i)

theorem fused_subset_B : Sub (fused initial advance) B :=
  sub_trans (fused_subset initial advance) initial.hTB

theorem fused_tail_sub {j : Nat} :
    Sub (Tail (fused initial advance) (lab initial advance j)) (chain initial advance (j+1)).T := by
  rintro n ⟨⟨i,rfl⟩,hlt⟩
  have hi : j < i := by
    apply Classical.byContradiction
    intro hn
    by_cases he : i=j
    · subst i
      exact Nat.lt_irrefl _ hlt
    · have h := lab_increasing initial advance (by omega : i<j)
      omega
  exact chain_tail_sub initial advance (by omega : j+1≤i) (lab_mem initial advance i)

theorem fused_prefix {j : Nat} {s : List Nat} (hs : s.Pairwise (· < ·))
    (hm : ∀ n ∈ s, fused initial advance n ∧ n ≤ lab initial advance j) :
    s.Sublist (chain initial advance (j+1)).p := by
  apply sorted_sublist_of_subset hs (chain initial advance (j+1)).sorted
  intro n hn
  obtain ⟨⟨i,rfl⟩,hle⟩ := hm n hn
  have hi : i ≤ j := by
    apply Classical.byContradiction
    intro hc
    have h := lab_increasing initial advance (by omega : j<i)
    omega
  exact lab_prefix initial advance (by omega : i<j+1)

end Fusion

theorem fusion {B : SetN} {P : SetN → List Nat → Prop}
    (initial : FState B P) (_hinit : initial.p = [])
    (advance : (S : FState B P) → Advance S)
    (inherit : ∀ {T U : SetN} {s}, P T s → Sub U T → P U s) :
    ∃ M, Unbounded M ∧ Sub M B ∧ P M [] ∧
      ∀ n, M n → ∀ s, s.Pairwise (· < ·) → (∀ m ∈ s, M m ∧ m ≤ n) → P (Tail M n) s := by
  refine ⟨fused initial advance,fused_unbounded initial advance,fused_subset_B initial advance,?_,?_⟩
  · apply inherit (initial.ok [] (List.nil_sublist _))
    exact fused_subset initial advance
  · rintro n ⟨j,rfl⟩ s hs hm
    apply inherit ((chain initial advance (j+1)).ok s (fused_prefix initial advance hs hm))
    exact fused_tail_sub initial advance


theorem decision_advance {B : SetN} {A : Family} (S : FState B (Decides A)) :
    Nonempty (Advance S) := by
  obtain ⟨n,_,hn⟩ := S.hT 0
  obtain ⟨U,hU,hsub,hd⟩ := decide_many A (Tail S.T n) (tail_unbounded S.hT n) (subs (S.p ++ [n]))
  exact ⟨extendState S n hn U hU hsub (fun s hs => hd s (sublist_mem_subs hs))⟩

theorem decision_fusion (A : Family) (B : SetN) (hB : Unbounded B) :
    ∃ M, Unbounded M ∧ Sub M B ∧ Decides A M [] ∧
      ∀ n, M n → ∀ s, s.Pairwise (· < ·) → (∀ m ∈ s, M m ∧ m ≤ n) → Decides A (Tail M n) s := by
  classical
  obtain ⟨U,hU,hUB,hd⟩ := decide_one A B hB []
  exact fusion (initState hU hUB hd) rfl
    (fun S => Classical.choice (decision_advance S)) (fun h hsub => decides_sub h hsub)

/-- The extension labels that would be accepted on the master tail are bounded
if the present tail rejects the current finite list. -/
theorem rejection_cutoff {A : Family} {M T : SetN} {s : List Nat}
    (hr : Rejects A T s) (hTM : Sub T M) : ∃ C, ∀ n, C ≤ n → T n → ¬ Accepts A (Tail M n) (s ++ [n]) := by
  classical
  let Good : SetN := fun n => T n ∧ Accepts A (Tail M n) (s ++ [n])
  by_cases hu : Unbounded Good
  · have ha : Accepts A Good s := by
      intro L hL hsub
      obtain ⟨n,hn,hmin⟩ := exists_min (by obtain ⟨n,_,hn⟩ := hL 0; exact ⟨n,hn⟩)
      have hnGood := hsub hn
      have htail : Sub (Tail L n) (Tail M n) := by
        intro x hx
        exact ⟨hTM (hsub hx.1).1,hx.2⟩
      obtain ⟨t,ht,hat⟩ := hnGood.2 (Tail L n) (tail_unbounded hL n) htail
      exact ⟨n::t, Prefix.cons hn hmin ht, by simpa [List.append_assoc] using hat⟩
    exact False.elim (hr Good hu (by intro n hn; exact hn.1) ha)
  · unfold Unbounded at hu
    obtain ⟨C,hC⟩ := Classical.not_forall.mp hu
    refine ⟨C,?_⟩
    intro n hCn hTn ha
    exact hC ⟨n,hCn,hTn,ha⟩


theorem rejection_cutoff_many {A : Family} {M T : SetN} (hTM : Sub T M)
    (ss : List (List Nat)) (hr : ∀ s ∈ ss, Rejects A T s) :
    ∃ C, ∀ s ∈ ss, ∀ n, C ≤ n → T n → ¬ Accepts A (Tail M n) (s ++ [n]) := by
  induction ss with
  | nil => exact ⟨0,by simp⟩
  | cons s ss ih =>
    obtain ⟨C,hC⟩ := rejection_cutoff (hr s (by simp)) hTM
    obtain ⟨D,hD⟩ := ih (fun t ht => hr t (by simp [ht]))
    refine ⟨max C D,?_⟩
    intro t ht n hn hTn
    rcases List.mem_cons.mp ht with rfl|ht
    · exact hC n (by omega) hTn
    · exact hD t ht n (by omega) hTn

theorem sublist_singleton_cases {s : List Nat} {n : Nat} (h : s.Sublist [n]) : s=[] ∨ s=[n] := by
  cases s with
  | nil => exact Or.inl rfl
  | cons m t =>
    have he : m=n := by simpa using h.subset (show m ∈ m::t from List.mem_cons_self)
    have hlen := h.length_le
    have ht : t.length = 0 := by
      change t.length + 1 ≤ 1 at hlen
      omega
    have ht' : t=[] := List.length_eq_zero_iff.mp ht
    exact Or.inr (by simp [he,ht'])

theorem rejection_advance {A : Family} {M : SetN}
    (hmaster : ∀ n, M n → ∀ s, s.Pairwise (· < ·) → (∀ m ∈ s, M m ∧ m ≤ n) → Decides A (Tail M n) s)
    (S : FState M (Rejects A)) : Nonempty (Advance S) := by
  obtain ⟨C,hC⟩ := rejection_cutoff_many S.hTB (subs S.p) (fun s hs => S.ok s (mem_subs_sublist hs))
  obtain ⟨n,hnC,hn⟩ := S.hT C
  refine ⟨extendState S n hn (Tail S.T n) (tail_unbounded S.hT n) (sub_refl _) ?_⟩
  intro t ht
  obtain ⟨r,v,rfl,hr,hv⟩ := List.sublist_append_iff.mp ht
  rcases sublist_singleton_cases hv with he|he
  · subst v
    simp only [List.append_nil]
    exact rejects_sub (S.ok r hr) (tail_sub _ _)
  · subst v
    have hsrt : (r ++ [n]).Pairwise (· < ·) := by
      apply List.pairwise_append.mpr
      refine ⟨S.sorted.sublist hr, by simp, ?_⟩
      intro a ha b hb
      have he : b=n := by simpa using hb
      subst b
      exact S.after a (hr.subset ha) n hn
    have hmem : ∀ m ∈ r ++ [n], M m ∧ m ≤ n := by
      intro m hm
      rcases List.mem_append.mp hm with hm|hm
      · exact ⟨S.hpB m (hr.subset hm),Nat.le_of_lt (S.after m (hr.subset hm) n hn)⟩
      · have he : m=n := by simpa using hm
        subst m
        exact ⟨S.hTB hn,Nat.le_refl _⟩
    have hd := hmaster n (S.hTB hn) (r++[n]) hsrt hmem
    have hra : Rejects A (Tail M n) (r++[n]) := hd.resolve_left (hC r (sublist_mem_subs hr) n hnC hn)
    exact rejects_sub hra (by intro m hm; exact ⟨S.hTB hm.1,hm.2⟩)

theorem rejection_fusion {A : Family} {M : SetN} (hM : Unbounded M) (hr : Rejects A M [])
    (hmaster : ∀ n, M n → ∀ s, s.Pairwise (· < ·) → (∀ m ∈ s, M m ∧ m ≤ n) → Decides A (Tail M n) s) :
    ∃ N, Unbounded N ∧ Sub N M ∧ Rejects A N [] ∧
      ∀ n, N n → ∀ s, s.Pairwise (· < ·) → (∀ m ∈ s, N m ∧ m ≤ n) → Rejects A (Tail N n) s := by
  classical
  exact fusion (initState hM (sub_refl M) hr) rfl
    (fun S => Classical.choice (rejection_advance hmaster S)) (fun h hsub => rejects_sub h hsub)

theorem all_le_sum {s : List Nat} {n : Nat} (hn : n ∈ s) : n ≤ s.sum := by
  induction s with
  | nil => simp at hn
  | cons m s ih =>
    simp only [List.sum_cons]
    rcases List.mem_cons.mp hn with rfl|hn
    · omega
    · have h := ih hn
      omega

/-- Galvin's lemma for an arbitrary collection of strictly increasing finite
lists: an infinite homogeneous restriction or a prefix hit on every further
infinite restriction. -/
theorem galvin (A : Family) (B : SetN) (hB : Unbounded B) :
    ∃ M, Unbounded M ∧ Sub M B ∧
      ((∀ s, s.Pairwise (· < ·) → (∀ n ∈ s, M n) → ¬ A s) ∨
       (∀ L, Unbounded L → Sub L M → ∃ t, Prefix t L ∧ A t)) := by
  obtain ⟨M,hM,hMB,hd,hm⟩ := decision_fusion A B hB
  rcases hd with ha|hr
  · refine ⟨M,hM,hMB,Or.inr ?_⟩
    intro L hL hLM
    obtain ⟨t,ht,hat⟩ := ha L hL hLM
    exact ⟨t,ht,by simpa using hat⟩
  · obtain ⟨N,hN,hNM,_,hn⟩ := rejection_fusion hM hr hm
    refine ⟨N,hN,sub_trans hNM hMB,Or.inl ?_⟩
    intro s hs hsub ha
    obtain ⟨n,hnle,hnN⟩ := hN s.sum
    have hreject := hn n hnN s hs (fun m hm => ⟨hsub m hm,Nat.le_trans (all_le_sum hm) hnle⟩)
    have haccept : Accepts A (Tail N n) s := by
      intro L _ _
      exact ⟨[],Prefix.nil _,by simpa using ha⟩
    exact hreject (Tail N n) (tail_unbounded hN n) (sub_refl _) haccept


theorem prefix_join {s : List Nat} (hs : s.Pairwise (· < ·)) {T : SetN}
    (hafter : ∀ a ∈ s, ∀ n, T n → a < n) :
    Prefix s (fun n => n ∈ s ∨ T n) := by
  induction s with
  | nil => exact Prefix.nil _
  | cons a s ih =>
    have he : Tail (fun n => n ∈ a::s ∨ T n) a = (fun n => n ∈ s ∨ T n) := by
      funext n
      apply propext
      constructor
      · rintro ⟨hn,hlt⟩
        rcases hn with hn|hn
        · rcases List.mem_cons.mp hn with hn|hn
          · omega
          · exact Or.inl hn
        · exact Or.inr hn
      · intro hn
        rcases hn with hn|hn
        · exact ⟨Or.inl (List.mem_cons_of_mem _ hn),(List.pairwise_cons.mp hs).1 _ hn⟩
        · exact ⟨Or.inr hn,hafter a (by simp) n hn⟩
    apply Prefix.cons (Or.inl (by simp))
    · intro n hn
      rcases hn with hn|hn
      · rcases List.mem_cons.mp hn with rfl|hn
        · exact Nat.le_refl _
        · exact Nat.le_of_lt ((List.pairwise_cons.mp hs).1 _ hn)
      · exact Nat.le_of_lt (hafter a (by simp) n hn)
    · rw [he]
      exact ih (List.pairwise_cons.mp hs).2 (fun n hn => hafter n (List.mem_cons_of_mem _ hn))

def Hereditary (F : Family) : Prop := ∀ ⦃s t : List Nat⦄, s.Sublist t → F t → F s
def RestrictIncl (F G : Family) (M : SetN) : Prop :=
  ∀ s, s.Pairwise (· < ·) → (∀ n ∈ s, M n) → F s → G s

/-- Infinite hereditary-family comparison (Gasparis dichotomy). Both families
are arbitrary, not assumed compact, spreading, regular or finite-rank. -/
theorem hereditary_compare (F G : Family) (hF : Hereditary F) (hG : Hereditary G)
    (B : SetN) (hB : Unbounded B) :
    ∃ M, Unbounded M ∧ Sub M B ∧ (RestrictIncl F G M ∨ RestrictIncl G F M) := by
  classical
  obtain ⟨M,hM,hMB,h⟩ := galvin (fun s => F s ∧ ¬ G s) B hB
  refine ⟨M,hM,hMB,?_⟩
  rcases h with hn|ha
  · apply Or.inl
    intro s hs hm hf
    exact Classical.byContradiction (fun hg => hn s hs hm ⟨hf,hg⟩)
  · apply Or.inr
    intro s hs hm hg
    let T := Tail M s.sum
    let L : SetN := fun n => n ∈ s ∨ T n
    have hL : Unbounded L := by
      intro k
      obtain ⟨n,hn,ht⟩ := tail_unbounded hM s.sum k
      exact ⟨n,hn,Or.inr ht⟩
    have hLM : Sub L M := by
      rintro n (hn|hn)
      · exact hm n hn
      · exact hn.1
    have hpre : Prefix s L := prefix_join hs (fun a hsa n ht => Nat.lt_of_le_of_lt (all_le_sum hsa) ht.2)
    obtain ⟨t,ht,hft,hngt⟩ := ha L hL hLM
    rcases prefix_comparable hpre ht with hst|hts
    · exact hF hst hft
    · exact False.elim (hngt (hG hts hg))

#print axioms galvin
#print axioms hereditary_compare
#print axioms fusion
#print axioms rejection_cutoff

end Galvin100
