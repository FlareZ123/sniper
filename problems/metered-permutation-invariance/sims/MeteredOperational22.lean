import Std

namespace Metered22

/-- The state consists of all previous successful arrivals, newest first.
Only the newest t outcomes are occupied. -/
def Active (t : Nat) (hist : List (Nat × Nat)) : List Nat :=
  (hist.take t).map Prod.snd

def FirstFree (t : Nat) (hist : List (Nat × Nat)) (a p : Nat) : Prop :=
  a ≤ p ∧ p ∉ Active t hist ∧
  ∀ q, a ≤ q → q < p → q ∈ Active t hist

/-- Valid reversed execution on an unbounded street. -/
inductive Run (t : Nat) : List (Nat × Nat) → Prop where
  | nil : Run t []
  | cons {hist a p} : Run t hist → FirstFree t hist a p → Run t ((a,p)::hist)

/-- First virtual outcome N=n+1, previous outcomes in real street, and
chronological preference prefix followed by an arbitrary suffix is a permutation. -/
def Failure (N t : Nat) (b : List Nat) (k : Nat) : Prop :=
  ∃ (a : Nat) (hist : List (Nat × Nat)) (rest : List Nat),
    Run t ((a,N)::hist) ∧ (∀ x ∈ hist, x.2 < N) ∧
    ((a,N)::hist).length = k ∧
    ((((a,N)::hist).reverse.map Prod.fst) ++ rest).Perm b

def Cut (N t : Nat) (b : List Nat) (j : Nat) : Prop :=
  j < b.length ∧ b.getD j 0 + j = N ∧
  (∀ i, i < j → b.getD i 0+i < N) ∧
  (∀ i, i < j → N ≤ b.getD i 0+i+t)

def Bounded (N : Nat) (b : List Nat) := ∀ a ∈ b, 1 ≤ a ∧ a < N

def Desc (b : List Nat) := b.Pairwise (fun a c => c ≤ a)

theorem firstFree_unique {t : Nat} {h : List (Nat × Nat)} {a p q : Nat}
    (hp : FirstFree t h a p) (hq : FirstFree t h a q) : p = q := by
  rcases Nat.lt_trichotomy p q with hlt | he | hgt
  · exact False.elim (hp.2.1 (hq.2.2 p hp.1 hlt))
  · exact he
  · exact False.elim (hq.2.1 (hp.2.2 q hq.1 hgt))

theorem displacement {t : Nat} {h : List (Nat × Nat)} {a p : Nat}
    (hp : FirstFree t h a p) : p ≤ a+t := by
  have sub : List.range' a (p-a) ⊆ Active t h := by
    intro q hq
    have H := List.mem_range'_1.mp hq
    exact hp.2.2 q H.1 (by omega)
  have H := (List.nodup_range' (s:=a) (n:=p-a)).length_le_of_subset sub
  have ha := hp.1
  simp [Active] at H
  omega

theorem active_visited {t : Nat} {h : List (Nat × Nat)} {q : Nat}
    (hq : q ∈ Active t h) : ∃ a, (a,q) ∈ h := by
  obtain ⟨x,hx,he⟩ := List.mem_map.mp hq
  rcases x with ⟨a,p⟩
  simp at he
  subst p
  exact ⟨a,List.mem_of_mem_take hx⟩

theorem run_bounds {t : Nat} {h : List (Nat × Nat)} (hr : Run t h) :
    ∀ a p, (a,p) ∈ h → a ≤ p ∧ p ≤ a+t ∧
      ∀ q, a ≤ q → q < p → ∃ b, (b,q) ∈ h := by
  induction hr with
  | nil => simp
  | @cons hist a p hr hp ih =>
    intro b q hmem
    rcases List.mem_cons.mp hmem with he | hm
    · have hba : b = a := congrArg Prod.fst he
      have hqp : q = p := congrArg Prod.snd he
      subst b; subst q
      refine ⟨hp.1,displacement hp,?_⟩
      intro r har hrp
      obtain ⟨c,hc⟩ := active_visited (hp.2.2 r har hrp)
      exact ⟨c,List.mem_cons_of_mem _ hc⟩
    · obtain ⟨hb,hq,H⟩ := ih b q hm
      exact ⟨hb,hq,fun r hbr hrq => by
        obtain ⟨c,hc⟩ := H r hbr hrq
        exact ⟨c,List.mem_cons_of_mem _ hc⟩⟩

theorem suffix {P : Nat → Prop} {N : Nat} (hN : 1 ≤ N) (h : P N) :
    ∃ r, 1 ≤ r ∧ r ≤ N ∧ (∀ p, r ≤ p → p ≤ N → P p) ∧
      (r = 1 ∨ ¬P (r-1)) := by
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases hz : N = 0
    · subst N
      exact ⟨1,by omega,by omega,fun p hp hpn => by
        have : p = 1 := by omega
        subst p; exact h,Or.inl rfl⟩
    · by_cases hv : P N
      · obtain ⟨r,hr,hrN,H,G⟩ := ih (by omega) hv
        refine ⟨r,hr,by omega,?_,G⟩
        intro p hp hpn
        by_cases he : p=N+1
        · subst p; exact h
        · exact H p hp (by omega)
      · refine ⟨N+1,by omega,by omega,?_,Or.inr (by simpa using hv)⟩
        intro p hp hpn
        have : p=N+1 := by omega
        subst p; exact h

def CountGE (b : List Nat) (z : Nat) : Nat := b.countP (fun a => decide (z ≤ a))

theorem coverage_count (h : List (Nat × Nat)) (r k z : Nat)
    (H : ∀ p, r ≤ p → p < r+k → ∃ a, (a,p) ∈ h ∧ z ≤ a) :
    k ≤ CountGE (h.map Prod.fst) z := by
  let l := h.filter (fun x => decide (z ≤ x.1))
  have sub : List.range' r k ⊆ l.map Prod.snd := by
    intro p hp
    obtain ⟨a,ha,hza⟩ := H p (List.mem_range'_1.mp hp).1 (List.mem_range'_1.mp hp).2
    exact List.mem_map.mpr ⟨(a,p),List.mem_filter.mpr ⟨ha,by simpa using hza⟩,rfl⟩
  have hc := (List.nodup_range' (s:=r) (n:=k)).length_le_of_subset sub
  simp [l] at hc
  unfold CountGE
  rw [List.countP_eq_length_filter,List.filter_map,List.length_map]
  exact hc

theorem count_le_length (b : List Nat) (z : Nat) : CountGE b z ≤ b.length := by
  unfold CountGE
  exact List.countP_le_length

theorem count_rank (b : List Nat) (i z : Nat) (hs : Desc b)
    (hc : i+1 ≤ CountGE b z) : z ≤ b.getD i 0 := by
  induction b generalizing i with
  | nil => simp [CountGE] at hc
  | cons a b ih =>
    obtain ⟨hhead,htail⟩ := List.pairwise_cons.mp hs
    have hc' : CountGE (a::b) z = CountGE b z + (if z ≤ a then 1 else 0) := by
      simp [CountGE,List.countP_cons]
    cases i with
    | zero =>
      rw [List.getD_cons_zero]
      by_cases h : z ≤ a
      · exact h
      · have hb : CountGE b z = 0 := by
          unfold CountGE
          apply List.countP_eq_zero.mpr
          intro c hmem
          have := hhead c hmem
          simp
          omega
        simp [h,hb] at hc'
        omega
    | succ i =>
      rw [List.getD_cons_succ]
      apply ih i htail
      by_cases h : z ≤ a
      · simp [h] at hc'; omega
      · simp [h] at hc'; omega

theorem rank_mono {b : List Nat} (hs : Desc b) {i j : Nat}
    (hij : i ≤ j) (hj : j < b.length) : b.getD j 0 ≤ b.getD i 0 := by
  have hi : i < b.length := by omega
  rw [← List.getElem_eq_getD (h:=hj), ← List.getElem_eq_getD (h:=hi)]
  by_cases he : i=j
  · subst j; exact Nat.le_refl _
  · exact List.Pairwise.rel_getElem_of_lt hi hj hs (by omega)

theorem rank_bounded {b : List Nat} {N i : Nat} (hb : Bounded N b)
    (hi : i < b.length) : 1 ≤ b.getD i 0 ∧ b.getD i 0 < N := by
  rw [← List.getElem_eq_getD (h:=hi)]
  exact hb _ (List.getElem_mem hi)

theorem first_hit (P : Nat → Prop) (k : Nat) (h : P k ∨ ∃ i, i < k ∧ P i) :
    ∃ j, j ≤ k ∧ P j ∧ ∀ i, i < j → ¬P i := by
  induction k with
  | zero =>
    rcases h with hp | ⟨i,hi,_⟩
    · exact ⟨0,by omega,hp,by omega⟩
    · omega
  | succ k ih =>
    by_cases H : P k ∨ ∃ i, i < k ∧ P i
    · obtain ⟨j,hj,hp,hm⟩ := ih H
      exact ⟨j,by omega,hp,hm⟩
    · have hp : P (k+1) := by
        rcases h with hh | ⟨i,hi,hh⟩
        · exact hh
        · by_cases he : i=k
          · subst i; exact False.elim (H (Or.inl hh))
          · exact False.elim (H (Or.inr ⟨i,by omega,hh⟩))
      exact ⟨k+1,by omega,hp,fun i hi hpi => H (if he : i=k then Or.inl (he ▸ hpi) else Or.inr ⟨i,by omega,hpi⟩)⟩

theorem count_perm_append {h : List (Nat × Nat)} {rest b : List Nat}
    (hp : (h.reverse.map Prod.fst ++ rest).Perm b) (z : Nat) :
    CountGE (h.map Prod.fst) z ≤ CountGE b z := by
  have h1 := hp.countP_eq (fun a => decide (z ≤ a))
  have h2 := (List.reverse_perm (l:=h)).map Prod.fst
  have h3 := h2.countP_eq (fun a => decide (z ≤ a))
  unfold CountGE
  rw [List.countP_append] at h1
  omega


theorem failure_to_cut {N t k : Nat} {b : List Nat} (hN : 1 ≤ N)
    (hb : Bounded N b) (hs : Desc b) (hf : Failure N t b k) :
    ∃ j, Cut N t b j ∧ j+1 ≤ k := by
  obtain ⟨a,h,rest,hr,_,hlen,hperm⟩ := hf
  let l := (a,N)::h
  have run : Run t l := hr
  have lperm : (l.reverse.map Prod.fst ++ rest).Perm b := hperm
  have lk : l.length = k := hlen
  have bounds : ∀ c p, (c,p) ∈ l → 1 ≤ c ∧ c < N := by
    intro c p hc
    apply hb c
    apply (lperm.mem_iff).mp
    apply List.mem_append_left
    exact List.mem_map.mpr ⟨(c,p),List.mem_reverse.mpr hc,rfl⟩
  obtain ⟨r,hr1,hrN,H,G⟩ := suffix (P:=fun p => ∃ c, (c,p) ∈ l) hN
    ⟨a,List.mem_cons_self ..⟩
  have all : ∀ p, r ≤ p → p ≤ N → ∃ c, (c,p) ∈ l ∧ r ≤ c ∧ p ≤ c+t := by
    intro p hp hpn
    obtain ⟨c,hc⟩ := H p hp hpn
    obtain ⟨hca,hct,visit⟩ := run_bounds run c p hc
    refine ⟨c,hc,?_,hct⟩
    have hb' := bounds c p hc
    by_cases hrc : r ≤ c
    · exact hrc
    · rcases G with he | hg
      · omega
      · exact False.elim (hg (visit (r-1) (by omega) (by omega)))
  obtain ⟨c,hc,hcr,_⟩ := all N hrN (by omega)
  have rc : r < N := by have := bounds c N hc; omega
  have cl : N-r+1 ≤ CountGE (l.map Prod.fst) r := by
    apply coverage_count l r (N-r+1) r
    intro p hp hpn
    obtain ⟨d,hd,hdr,_⟩ := all p hp (by omega)
    exact ⟨d,hd,hdr⟩
  have cb := count_perm_append lperm r
  have bl := count_le_length b r
  have ll := count_le_length (l.map Prod.fst) r
  simp [lk] at ll
  have idx : N-r < b.length := by omega
  have hit := count_rank b (N-r) r hs (by omega)
  obtain ⟨j,hj,hcross,hmin⟩ := first_hit (fun i => N ≤ b.getD i 0+i) (N-r)
    (Or.inl (by omega))
  have jb : j < b.length := by omega
  have eq : b.getD j 0+j = N := by
    cases j with
    | zero => have := rank_bounded hb jb; omega
    | succ j =>
      have hm := rank_mono hs (i:=j) (j:=j+1) (by omega) jb
      have hm' := hmin j (by omega)
      omega
  refine ⟨j,⟨jb,eq,?_,?_⟩,by omega⟩
  · intro i hi
    have := hmin i hi
    omega
  · intro i hi
    have cnt : i+1 ≤ CountGE (l.map Prod.fst) (N-i-t) := by
      apply coverage_count l (N-i) (i+1) (N-i-t)
      intro p hp hpn
      obtain ⟨d,hd,_,hdt⟩ := all p (by omega) (by omega)
      exact ⟨d,hd,by omega⟩
    have cp := count_perm_append lperm (N-i-t)
    have rk := count_rank b i (N-i-t) hs (by omega)
    omega

/-- The reversed trace of the canonical consecutive suffix. -/
def canonical (N : Nat) (b : List Nat) (i k : Nat) : List (Nat × Nat) :=
  (List.range' i k).map fun x => (b.getD x 0,N-x)

theorem canonical_active {N t i k q : Nat} {b : List Nat} :
    q ∈ Active t (canonical N b i k) ↔
    ∃ x, i ≤ x ∧ x < i+k ∧ x < i+t ∧ q = N-x := by
  unfold Active canonical
  rw [← List.map_take,List.map_map]
  by_cases H : k ≤ t
  · rw [List.take_range'_of_length_le H]
    simp only [List.mem_map,List.mem_range'_1,Function.comp_apply]
    constructor
    · rintro ⟨x,⟨hx,hxk⟩,he⟩
      exact ⟨x,hx,hxk,by omega,he.symm⟩
    · rintro ⟨x,hx,hxk,hxt,he⟩
      exact ⟨x,⟨hx,hxk⟩,he.symm⟩
  · have H' : t ≤ k := by omega
    rw [List.take_range'_of_length_ge H']
    simp only [List.mem_map,List.mem_range'_1,Function.comp_apply]
    constructor
    · rintro ⟨x,⟨hx,hxt⟩,he⟩
      exact ⟨x,hx,by omega,hxt,he.symm⟩
    · rintro ⟨x,hx,hxk,hxt,he⟩
      exact ⟨x,⟨hx,hxt⟩,he.symm⟩

theorem canonical_run {N t j : Nat} {b : List Nat} (hb : Bounded N b)
    (hs : Desc b) (hc : Cut N t b j) :
    ∀ i k, i+k=j+1 → Run t (canonical N b i k) := by
  obtain ⟨hj,he,hbefore,ht⟩ := hc
  have jN : j < N := by have := rank_bounded hb hj; omega
  intro i k
  induction k generalizing i with
  | zero => intro _; exact Run.nil
  | succ k ih =>
    intro hk
    have ij : i ≤ j := by omega
    have pge : b.getD i 0 ≤ N-i := by
      by_cases h : i=j
      · subst i; omega
      · have := hbefore i (by omega); omega
    have pd : N-i ≤ b.getD i 0+t := by
      by_cases h : i=j
      · subst i; omega
      · have := ht i (by omega); omega
    have amin := rank_mono hs ij hj
    unfold canonical
    rw [List.range'_succ,List.map_cons]
    apply Run.cons (ih (i+1) (by omega))
    change FirstFree t (canonical N b (i+1) k) (b.getD i 0) (N-i)
    refine ⟨pge,?_,?_⟩
    · intro hm
      obtain ⟨x,hx,hxk,hxt,hex⟩ := canonical_active.mp hm
      omega
    · intro q hq hqp
      apply canonical_active.mpr
      refine ⟨N-q,by omega,by omega,by omega,by omega⟩

theorem canonical_preferences (b : List Nat) (N k : Nat) (hk : k ≤ b.length) :
    (canonical N b 0 k).map Prod.fst = b.take k := by
  apply List.ext_getElem
  · simp [canonical,hk]
  · intro i h1 h2
    simp [canonical] at h1
    have hib : i < b.length := by omega
    simp [canonical,List.getElem_eq_getD (h:=hib) 0]

theorem cut_to_failure {N t j : Nat} {b : List Nat} (hb : Bounded N b)
    (hs : Desc b) (hc : Cut N t b j) : Failure N t b (j+1) := by
  let h := canonical N b 1 j
  have hall : canonical N b 0 (j+1) = (b.getD 0 0,N)::h := by
    simp [canonical,h,List.range'_succ]
  have run := canonical_run hb hs hc 0 (j+1) (by omega)
  rw [hall] at run
  refine ⟨b.getD 0 0,h,b.drop (j+1),run,?_,?_,?_⟩
  · intro x hx
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hx
    have hi' := List.mem_range'_1.mp hi
    rw [← he]
    have hn : j < N := by have := rank_bounded hb hc.1; have := hc.2.1; omega
    simp
    omega
  · simp [h,canonical]
  · have hpre := canonical_preferences b N (j+1) (by have := hc.1; omega)
    rw [hall] at hpre
    have hp := (List.reverse_perm (l:=(b.getD 0 0,N)::h)).map Prod.fst
    have hp' := hp.append_right (b.drop (j+1))
    rw [hpre,List.take_append_drop] at hp'
    exact hp'

/-- Full existential failure equivalence; the least failure length is j+1.
No bound on word length, street size or meter is used. -/
theorem universal_iff_no_cut {N t : Nat} {b : List Nat} (hN : 1 ≤ N)
    (hb : Bounded N b) (hs : Desc b) :
    (∀ k, ¬ Failure N t b k) ↔ ∀ j, ¬ Cut N t b j := by
  constructor
  · intro h j hj
    exact h (j+1) (cut_to_failure hb hs hj)
  · intro h k hk
    obtain ⟨j,hj,_⟩ := failure_to_cut hN hb hs hk
    exact h j hj

theorem cut_unique {N t i j : Nat} {b : List Nat} (hi : Cut N t b i)
    (hj : Cut N t b j) : i=j := by
  rcases Nat.lt_trichotomy i j with h | h | h
  · have := hj.2.2.1 i h; have := hi.2.1; omega
  · exact h
  · have := hi.2.2.1 j h; have := hj.2.1; omega

theorem shortest_failure {N t j : Nat} {b : List Nat} (hN : 1 ≤ N)
    (hb : Bounded N b) (hs : Desc b) (hc : Cut N t b j) :
    Failure N t b (j+1) ∧ ∀ k, Failure N t b k → j+1 ≤ k := by
  refine ⟨cut_to_failure hb hs hc,?_⟩
  intro k hk
  obtain ⟨i,hi,hk'⟩ := failure_to_cut hN hb hs hk
  rw [cut_unique hi hc] at hk'
  exact hk'

#print axioms firstFree_unique
#print axioms displacement
#print axioms run_bounds
#print axioms failure_to_cut
#print axioms canonical_run
#print axioms cut_to_failure
#print axioms universal_iff_no_cut
#print axioms shortest_failure

/-- The operational finite-street failure, without a virtual outcome:
all earlier arrivals parked on real spots; every eligible real spot is occupied. -/
def RealFailure (N t : Nat) (b : List Nat) (k : Nat) : Prop :=
  ∃ (a : Nat) (hist : List (Nat × Nat)) (rest : List Nat),
    Run t hist ∧ (∀ x ∈ hist, x.2 < N) ∧
    (∀ q, a ≤ q → q < N → q ∈ Active t hist) ∧
    hist.length+1 = k ∧ ((hist.reverse.map Prod.fst ++ [a]) ++ rest).Perm b

theorem real_virtual_iff {N t k : Nat} {b : List Nat} (hb : Bounded N b) :
    RealFailure N t b k ↔ Failure N t b k := by
  constructor
  · rintro ⟨a,h,rest,hr,real,full,hk,hp⟩
    have ha : a ∈ b := hp.mem_iff.mp (by simp)
    have hab := hb a ha
    have free : N ∉ Active t h := by
      intro hm
      obtain ⟨c,hc⟩ := active_visited hm
      have := real (c,N) hc
      simp at this
    have ff : FirstFree t h a N := ⟨by omega,free,full⟩
    refine ⟨a,h,rest,Run.cons hr ff,real,by simpa using hk,?_⟩
    simpa using hp
  · rintro ⟨a,h,rest,hr,real,hk,hp⟩
    cases hr with
    | cons hrun ff =>
      refine ⟨a,h,rest,hrun,real,ff.2.2,by simpa using hk,?_⟩
      simpa using hp

/-- Every unbounded arrival has a unique first free spot. -/
theorem firstFree_exists {t : Nat} {h : List (Nat × Nat)} (a : Nat) :
    ∃ p, FirstFree t h a p := by
  have hn : ∃ i, i ≤ t ∧ a+i ∉ Active t h := by
    by_cases H : ∃ i, i ≤ t ∧ a+i ∉ Active t h
    · exact H
    · have sub : List.range' a (t+1) ⊆ Active t h := by
        intro q hq
        have hmem := List.mem_range'_1.mp hq
        by_cases Hq : q ∈ Active t h
        · exact Hq
        · exact False.elim (H ⟨q-a,by omega,by simpa [show a+(q-a)=q by omega] using Hq⟩)
      have c := (List.nodup_range' (s:=a) (n:=t+1)).length_le_of_subset sub
      simp [Active] at c
      omega
  obtain ⟨i,hi,hfree⟩ := hn
  obtain ⟨j,hji,hj,hmin⟩ := first_hit (fun x => a+x ∉ Active t h) i (Or.inl hfree)
  refine ⟨a+j,by omega,hj,?_⟩
  intro q hq hqj
  have hm := hmin (q-a) (by omega)
  have he : a+(q-a)=q := by omega
  rw [he] at hm
  by_cases hv : q ∈ Active t h
  · exact hv
  · exact False.elim (hm hv)

/-- Success in the source model, for a given complete chronological word. -/
def Success (N t : Nat) (w : List Nat) : Prop :=
  ∃ hist, Run t hist ∧ (∀ x ∈ hist, x.2 < N) ∧ hist.reverse.map Prod.fst = w

/-- Every legal trace on a fixed chronological word is unique. -/
theorem run_unique {t : Nat} {h g : List (Nat × Nat)}
    (hh : Run t h) (hg : Run t g) (hp : h.map Prod.fst = g.map Prod.fst) : h=g := by
  induction hh generalizing g with
  | nil =>
    cases hg with
    | nil => rfl
    | cons _ _ => simp at hp
  | @cons hist a p hrun hf ih =>
    cases hg with
    | nil => simp at hp
    | @cons gh ga gp grun gf =>
      have he : a=ga ∧ hist.map Prod.fst = gh.map Prod.fst := by simpa using hp
      have heh := ih grun he.2
      have hea := he.1
      subst ga; subst gh
      have hep := firstFree_unique hf gf
      subst gp; rfl

/-- For a fixed word, the unbounded run exists; no assumed trace is needed. -/
theorem run_exists (t : Nat) (w : List Nat) :
    ∃ h, Run t h ∧ h.map Prod.fst = w := by
  induction w with
  | nil => exact ⟨[],Run.nil,rfl⟩
  | cons a w ih =>
    obtain ⟨h,hr,he⟩ := ih
    obtain ⟨p,hp⟩ := firstFree_exists (t:=t) (h:=h) a
    exact ⟨(a,p)::h,Run.cons hr hp,by simp [he]⟩

/-- In a valid real prefix, either the next first free is on the street,
or all eligible real spots are occupied. -/
theorem next_real_or_failure {N t a : Nat} {h : List (Nat × Nat)}
    (_ha : a < N) (_real : ∀ x ∈ h, x.2 < N) :
    (∃ p, p < N ∧ FirstFree t h a p) ∨
    (∀ q, a ≤ q → q < N → q ∈ Active t h) := by
  obtain ⟨p,hp⟩ := firstFree_exists (t:=t) (h:=h) a
  by_cases hpn : p < N
  · exact Or.inl ⟨p,hpn,hp⟩
  · exact Or.inr fun q hq hqn => hp.2.2 q hq (by omega)

/-- If the entire trace parks on real spots then each earlier subtrace does. -/
theorem drop_run {t : Nat} {h : List (Nat × Nat)} (hr : Run t h) (i : Nat) :
    Run t (h.drop i) := by
  induction hr generalizing i with
  | nil => simpa using (Run.nil (t:=t))
  | @cons hist a p hr hp ih =>
    cases i with
    | zero => simpa using Run.cons hr hp
    | succ i => simpa using ih i

/-- Full successful word cannot have a real failing prefix. -/
theorem success_no_real_failure {N t : Nat} {w : List Nat}
    (hs : Success N t w) {a : Nat} {hist : List (Nat × Nat)} {rest : List Nat}
    (hr : Run t hist) (full : ∀ q, a ≤ q → q < N → q ∈ Active t hist)
    (_ha : a < N) (he : (hist.reverse.map Prod.fst ++ [a]) ++ rest = w) : False := by
  obtain ⟨h,run,real,hw⟩ := hs
  have hm : h.map Prod.fst = rest.reverse ++ a :: hist.map Prod.fst := by
    rw [List.map_reverse] at hw he
    rw [← he] at hw
    have hrev := congrArg List.reverse hw
    simpa [List.reverse_append,List.map_reverse] using hrev
  have hdrop := drop_run run rest.length
  have hmd : (h.drop rest.length).map Prod.fst = a :: hist.map Prod.fst := by
    rw [List.map_drop,hm]
    simp
  cases hd : h.drop rest.length with
  | nil => simp [hd] at hmd
  | cons x tail =>
    rw [hd] at hdrop hmd
    rcases x with ⟨c,p⟩
    cases hdrop with
    | cons htail hff =>
      have hcp : c=a ∧ tail.map Prod.fst=hist.map Prod.fst := by simpa using hmd
      have htail' := run_unique htail hr hcp.2
      have hce := hcp.1
      subst c; subst tail
      have hmem : (a,p) ∈ h := by
        apply List.mem_of_mem_drop
        rw [hd]
        exact List.mem_cons_self ..
      have hpn := real (a,p) hmem
      exact hff.2.1 (full p hff.1 hpn)

/-- If the whole word fails, a first failing prefix exists in the source model. -/
theorem no_success_has_prefix {N t : Nat} {w : List Nat} (_hb : Bounded N w)
    (hn : ¬ Success N t w) :
    ∃ (a : Nat) (hist : List (Nat × Nat)) (rest : List Nat),
      Run t hist ∧ (∀ x ∈ hist, x.2 < N) ∧
      (∀ q, a ≤ q → q < N → q ∈ Active t hist) ∧
      ((hist.reverse.map Prod.fst ++ [a]) ++ rest) = w := by
  obtain ⟨h,hr,he⟩ := run_exists t w.reverse
  have hw : h.reverse.map Prod.fst = w := by
    rw [List.map_reverse,he,List.reverse_reverse]
  have notReal : ¬ (∀ x ∈ h, x.2 < N) := fun H => hn ⟨h,hr,H,hw⟩
  have findBad : ∀ l : List (Nat × Nat), (¬ (∀ x ∈ l, x.2 < N)) →
      ∃ (before : List (Nat × Nat)) (a p : Nat) (tail : List (Nat × Nat)),
        l = before ++ (a,p)::tail ∧ N ≤ p ∧ (∀ x ∈ tail, x.2 < N) := by
    intro l
    induction l with
    | nil => intro h; exact False.elim (h (by simp))
    | cons x l ih =>
      intro h
      by_cases hl : ∀ x ∈ l, x.2 < N
      · have hx : N ≤ x.2 := by
          by_cases hlt : x.2 < N
          · exfalso
            apply h
            intro y hy
            rcases List.mem_cons.mp hy with e|hm
            · subst y; exact hlt
            · exact hl y hm
          · omega
        exact ⟨[],x.1,x.2,l,by simp, hx,hl⟩
      · obtain ⟨before,a,p,tail,he,hpn,ht⟩ := ih hl
        exact ⟨x::before,a,p,tail,by simp [he],hpn,ht⟩
  obtain ⟨before,a,p,tail,hdecomp,hpn,hreal⟩ := findBad h notReal
  have hsub := drop_run hr before.length
  rw [hdecomp,List.drop_left] at hsub
  cases hsub with
  | cons htail hff =>
    refine ⟨a,tail,before.reverse.map Prod.fst,htail,hreal,?_,?_⟩
    · intro q hq hqn
      exact hff.2.2 q hq (by omega)
    · rw [← hw,hdecomp]
      simp [List.reverse_append,List.map_append,List.append_assoc]

/-- Exact source statement: all permutations of the preference multiset park
if and only if there is no sorted cut satisfying the overflow/meter inequalities. -/
theorem source_problem_one {N t : Nat} {b : List Nat} (hN : 1 ≤ N)
    (hb : Bounded N b) (hs : Desc b) :
    (∀ w, w.Perm b → Success N t w) ↔ ∀ j, ¬ Cut N t b j := by
  constructor
  · intro H j hj
    have hf := (real_virtual_iff hb).mpr (cut_to_failure hb hs hj)
    obtain ⟨a,h,rest,hr,_,full,_,hp⟩ := hf
    have ha := hb a (hp.mem_iff.mp (by simp))
    exact success_no_real_failure (H _ hp) hr full ha.2 rfl
  · intro H w hp
    by_cases h : Success N t w
    · exact h
    · have hw : Bounded N w := fun a hm => hb a (hp.mem_iff.mp hm)
      obtain ⟨a,hist,rest,hr,real,full,he⟩ := no_success_has_prefix hw h
      have hf : RealFailure N t b (hist.length+1) := ⟨a,hist,rest,hr,real,full,rfl,he ▸ hp⟩
      obtain ⟨j,hj,_⟩ := failure_to_cut hN hb hs ((real_virtual_iff hb).mp hf)
      exact False.elim (H j hj)

#print axioms real_virtual_iff
#print axioms firstFree_exists
#print axioms run_unique
#print axioms run_exists
#print axioms success_no_real_failure
#print axioms no_success_has_prefix
#print axioms source_problem_one

/-- Sort the arbitrary input word, so the top-level theorem assumes no sorted input. -/
def sorted (w : List Nat) := w.mergeSort (fun a c => decide (c ≤ a))

theorem sorted_perm (w : List Nat) : (sorted w).Perm w := List.mergeSort_perm ..

theorem sorted_desc (w : List Nat) : Desc (sorted w) := by
  unfold Desc sorted
  apply List.Pairwise.imp (R:=fun a c : Nat => decide (c ≤ a) = true)
  · intro a c h; simpa using h
  · apply List.pairwise_mergeSort
    · intro a b c hab hbc
      simp at hab hbc ⊢
      omega
    · intro a b
      simp
      omega

theorem arbitrary_word_problem_one {N t : Nat} {w : List Nat} (hN : 1 ≤ N)
    (hb : Bounded N w) :
    (∀ v, v.Perm w → Success N t v) ↔ ∀ j, ¬ Cut N t (sorted w) j := by
  have p := sorted_perm w
  have sb : Bounded N (sorted w) := fun a hm => hb a (p.mem_iff.mp hm)
  rw [← source_problem_one hN sb (sorted_desc w)]
  constructor
  · intro H v hv; exact H v (hv.trans p)
  · intro H v hv; exact H v (hv.trans p.symm)

/-- The witness length is also minimal for the literal finite-street model. -/
theorem shortest_real_failure {N t j : Nat} {b : List Nat} (hN : 1 ≤ N)
    (hb : Bounded N b) (hs : Desc b) (hc : Cut N t b j) :
    RealFailure N t b (j+1) ∧ ∀ k, RealFailure N t b k → j+1 ≤ k := by
  have H := shortest_failure hN hb hs hc
  exact ⟨(real_virtual_iff hb).mpr H.1,fun k h => H.2 k ((real_virtual_iff hb).mp h)⟩

#print axioms arbitrary_word_problem_one
#print axioms shortest_real_failure
end Metered22
