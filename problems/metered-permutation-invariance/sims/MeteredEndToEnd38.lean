import Std

/-
Independent end-to-end relational formalization of INTEGERS 25 (2025), A73,
Definition 1 and Problem 1. Histories are newest first; the street is extended
indefinitely, and failure on n spots is the first outcome >= N = n+1.
-/

namespace MeteredEndToEnd38

abbrev Entry := Nat × Nat

def active (t : Nat) (h : List Entry) : List Nat := (h.take t).map Prod.snd

def FirstFree (t : Nat) (h : List Entry) (a p : Nat) : Prop :=
  a ≤ p ∧ p ∉ active t h ∧ ∀ q, a ≤ q → q < p → q ∈ active t h

inductive Run (t : Nat) : List Entry → Prop where
  | nil : Run t []
  | push {h : List Entry} {a p : Nat} : Run t h → FirstFree t h a p → Run t ((a,p)::h)

-- A list covering k consecutive distinct integers contains at least k entries.
theorem interval_length (l : List Nat) (r k : Nat)
    (h : ∀ p, r ≤ p → p < r+k → p ∈ l) : k ≤ l.length := by
  induction k generalizing l with
  | zero => omega
  | succ k ih =>
    have he := h (r+k) (by omega) (by omega)
    have hm : ∀ p, r ≤ p → p < r+k → p ∈ l.erase (r+k) := by
      intro p hp hpk
      exact (List.mem_erase_of_ne (by omega)).2 (h p hp (by omega))
    have hh := ih (l.erase (r+k)) hm
    rw [List.length_erase_of_mem he] at hh
    have hl : 0 < l.length := by cases l with | nil => simp at he | cons => simp
    omega

theorem free_exists (l : List Nat) (a : Nat) : ∃ p, a ≤ p ∧ p ≤ a+l.length ∧ p ∉ l := by
  apply Classical.byContradiction
  intro h
  have hh : l.length+1 ≤ l.length := interval_length l a (l.length+1) (by
    intro p hp hp'
    apply Classical.byContradiction
    intro hm
    exact h ⟨p,hp,by omega,hm⟩)
  omega

theorem least_witness (P : Nat → Prop) (a b : Nat)
    (h : ∃ p, a ≤ p ∧ p ≤ b ∧ P p) :
    ∃ p, a ≤ p ∧ p ≤ b ∧ P p ∧ ∀ q, a ≤ q → q < p → ¬P q := by
  induction b with
  | zero =>
    obtain ⟨p,hpa,hpb,hp⟩ := h
    exact ⟨p,hpa,hpb,hp,by omega⟩
  | succ b ih =>
    by_cases h0 : ∃ p, a ≤ p ∧ p ≤ b ∧ P p
    · obtain ⟨p,hpa,hpb,hp,hm⟩ := ih h0
      exact ⟨p,hpa,by omega,hp,hm⟩
    · obtain ⟨p,hpa,hpb,hp⟩ := h
      refine ⟨p,hpa,hpb,hp,?_⟩
      intro q hqa hqp hq
      exact h0 ⟨q,hqa,by omega,hq⟩

theorem firstFree_exists (t : Nat) (h : List Entry) (a : Nat) : ∃ p, FirstFree t h a p := by
  obtain ⟨p,hpa,hpb,hp⟩ := free_exists (active t h) a
  obtain ⟨q,hqa,_,hq,hm⟩ := least_witness (fun x => x ∉ active t h) a (a+(active t h).length)
    ⟨p,hpa,hpb,hp⟩
  exact ⟨q,hqa,hq,by intro x hxa hxq; exact Classical.byContradiction (hm x hxa hxq)⟩

theorem firstFree_unique {t : Nat} {h : List Entry} {a p q : Nat}
    (hp : FirstFree t h a p) (hq : FirstFree t h a q) : p = q := by
  by_cases hlt : p < q
  · exact False.elim (hp.2.1 (hq.2.2 p hp.1 hlt))
  by_cases hlt' : q < p
  · exact False.elim (hq.2.1 (hp.2.2 q hq.1 hlt'))
  omega

theorem firstFree_bound {t : Nat} {h : List Entry} {a p : Nat}
    (hp : FirstFree t h a p) : p ≤ a+t := by
  have hlen := interval_length (active t h) a (p-a) (by
    intro q hqa hqp
    exact hp.2.2 q hqa (by omega))
  have hl : (active t h).length ≤ t := by simp [active, List.length_take, Nat.min_le_left]
  omega

-- A complete (newest-first) history for every finite preference word.
theorem run_exists (t : Nat) (b : List Nat) : ∃ h, Run t h ∧ h.map Prod.fst = b := by
  induction b with
  | nil => exact ⟨[], Run.nil, rfl⟩
  | cons a b ih =>
    obtain ⟨h,hr,hm⟩ := ih
    obtain ⟨p,hp⟩ := firstFree_exists t h a
    exact ⟨(a,p)::h, Run.push hr hp, by simp [hm]⟩

theorem run_unique {t : Nat} {h k : List Entry} (hr : Run t h) (kr : Run t k)
    (he : h.map Prod.fst = k.map Prod.fst) : h = k := by
  induction hr generalizing k with
  | nil => cases kr with | nil => rfl | push => simp at he
  | @push h a p hr hp ih =>
    cases kr with
    | nil => simp at he
    | @push k b q kr hq =>
      simp only [List.map_cons, List.cons.injEq] at he
      have hk := ih kr he.2
      subst k
      have hab := he.1
      subst b
      have hpq := firstFree_unique hp hq
      subst q
      rfl

-- Any previously occupied active site really was an earlier outcome.
theorem active_in_history {t : Nat} {h : List Entry} {q : Nat}
    (hq : q ∈ active t h) : ∃ a, (a,q) ∈ h := by
  obtain ⟨x,hx,he⟩ := List.mem_map.mp hq
  have hx' : x ∈ h := List.mem_of_mem_take hx
  cases x with
  | mk a p => simp at he; subst p; exact ⟨a,hx'⟩

theorem run_passed {t : Nat} {h : List Entry} (hr : Run t h) :
    ∀ a p, (a,p) ∈ h → a ≤ p ∧ p ≤ a+t ∧
      (∀ q, a ≤ q → q < p → ∃ b, (b,q) ∈ h) := by
  induction hr with
  | nil => simp
  | @push h a p hr hp ih =>
    intro b s hb
    rcases List.mem_cons.mp hb with he | hb
    · injection he with hab hps
      subst b; subst s
      exact ⟨hp.1,firstFree_bound hp,by
        intro q hqa hqp
        obtain ⟨c,hc⟩ := active_in_history (hp.2.2 q hqa hqp)
        exact ⟨c,List.mem_cons_of_mem _ hc⟩⟩
    · obtain ⟨h1,h2,h3⟩ := ih b s hb
      exact ⟨h1,h2,by
        intro q hqa hqp
        obtain ⟨c,hc⟩ := h3 q hqa hqp
        exact ⟨c,List.mem_cons_of_mem _ hc⟩⟩

-- First overflow is precisely at N, never farther, provided preferences < N.
theorem overflow_prefix {N t : Nat} {h : List Entry} (hr : Run t h)
    (ha : ∀ x ∈ h, x.1 < N) (hb : ∃ x ∈ h, N ≤ x.2) :
    ∃ pre post a tail, h = post ++ pre ∧ pre = (a,N)::tail ∧ Run t pre ∧
      (∀ x ∈ tail, x.2 < N) := by
  induction hr with
  | nil => simp at hb
  | @push h a p hr hp ih =>
    by_cases ho : ∃ x ∈ h, N ≤ x.2
    · obtain ⟨pre,post,b,tail,he,hpre,hvalid,hsmall⟩ := ih
        (by intro x hx; exact ha x (List.mem_cons_of_mem _ hx)) ho
      exact ⟨pre,(a,p)::post,b,tail,by simp [he],hpre,hvalid,hsmall⟩
    · have hsmall : ∀ x ∈ h, x.2 < N := by
        intro x hx
        by_cases hx' : N ≤ x.2
        · exact False.elim (ho ⟨x,hx,hx'⟩)
        · omega
      obtain ⟨x,hx,hxp⟩ := hb
      have he : x = (a,p) := by
        rcases List.mem_cons.mp hx with hx | hx
        · exact hx
        · have := hsmall x hx; omega
      subst x
      have hap : a < N := ha (a,p) (by simp)
      have hpN : p = N := by
        apply Classical.byContradiction
        intro hne
        have hlt : N < p := by simp at hxp; omega
        obtain ⟨b,hb⟩ := active_in_history (hp.2.2 N (by omega) hlt)
        have := hsmall (b,N) hb
        simp at this
      subst p
      exact ⟨(a,N)::h,[],a,h,rfl,rfl,Run.push hr hp,hsmall⟩


-- Extract the last maximal visited interval, from a genuine first-failure run.
theorem terminal_interval (P : Nat → Prop) (N : Nat) (hN : 1 ≤ N) (h : P N) :
    ∃ r, 1 ≤ r ∧ r ≤ N ∧ (∀ q, r ≤ q → q ≤ N → P q) ∧ (r = 1 ∨ ¬P (r-1)) := by
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases hz : N = 0
    · subst N
      refine ⟨1,by omega,by omega,?_,Or.inl rfl⟩
      intro q hq hq'
      have : q=1 := by omega
      subst q
      exact h
    · by_cases hp : P N
      · obtain ⟨r,hr,hrN,hs,hg⟩ := ih (by omega) hp
        refine ⟨r,hr,by omega,?_,hg⟩
        intro q hq hq'
        by_cases he : q = N+1
        · subst q; exact h
        · exact hs q hq (by omega)
      · refine ⟨N+1,by omega,by omega,?_,Or.inr ?_⟩
        · intro q hq hq'
          have : q=N+1 := by omega
          subst q; exact h
        · simpa using hp

theorem terminal_coverage {N t : Nat} {h : List Entry} (hN : 1 ≤ N) (hr : Run t h)
    (ha : ∀ x ∈ h, 1 ≤ x.1 ∧ x.1 < N) (hfail : ∃ a, (a,N) ∈ h) :
    ∃ r, 1 ≤ r ∧ r < N ∧ ∀ p, r ≤ p → p ≤ N →
      ∃ a, (a,p) ∈ h ∧ r ≤ a ∧ p ≤ a+t := by
  obtain ⟨r,hr1,hrN,hs,hg⟩ := terminal_interval (fun p => ∃ a, (a,p) ∈ h) N hN hfail
  have H : ∀ p, r ≤ p → p ≤ N → ∃ a, (a,p) ∈ h ∧ r ≤ a ∧ p ≤ a+t := by
    intro p hp hpN
    obtain ⟨a,hm⟩ := hs p hp hpN
    obtain ⟨hap,hpt,hpass⟩ := run_passed hr a p hm
    refine ⟨a,hm,?_,hpt⟩
    by_cases hra : r ≤ a
    · exact hra
    · rcases hg with he | hgap
      · have := (ha (a,p) hm).1
        simp at this; omega
      · exact False.elim (hgap (hpass (r-1) (by omega) (by omega)))
  obtain ⟨a,hm,hra,_⟩ := H N hrN (by omega)
  have hal := (ha (a,N) hm).2
  simp at hal
  exact ⟨r,hr1,by omega,H⟩

def countGE (b : List Nat) (z : Nat) : Nat := b.countP (fun a => decide (z ≤ a))

theorem interval_count (h : List Entry) (r k z : Nat)
    (hc : ∀ p, r ≤ p → p < r+k → ∃ a, (a,p) ∈ h ∧ z ≤ a) :
    k ≤ countGE (h.map Prod.fst) z := by
  let sel := h.filter (fun x => decide (z ≤ x.1))
  have hm : ∀ p, r ≤ p → p < r+k → p ∈ sel.map Prod.snd := by
    intro p hp hp'
    obtain ⟨a,ha,hza⟩ := hc p hp hp'
    exact List.mem_map.mpr ⟨(a,p), List.mem_filter.mpr ⟨ha,by simpa using hza⟩,rfl⟩
  have hl := interval_length (sel.map Prod.snd) r k hm
  simp only [List.length_map] at hl
  unfold countGE
  rw [List.countP_eq_length_filter, List.filter_map, List.length_map]
  exact hl

theorem count_of_prefix_perm {h : List Entry} {rest b : List Nat} (z : Nat)
    (hp : ((h.map Prod.fst) ++ rest).Perm b) : countGE (h.map Prod.fst) z ≤ countGE b z := by
  unfold countGE
  rw [← hp.countP_eq (fun a => decide (z ≤ a)), List.countP_append]
  omega

theorem countGE_le_length (b : List Nat) (z : Nat) : countGE b z ≤ b.length := by
  exact List.countP_le_length

theorem sorted_rank (b : List Nat) (i z : Nat)
    (hs : b.Pairwise (fun a c => c ≤ a)) (hc : i+1 ≤ countGE b z) :
    z ≤ b.getD i 0 := by
  induction b generalizing i with
  | nil => simp [countGE] at hc
  | cons a b ih =>
    obtain ⟨hhead,htail⟩ := List.pairwise_cons.mp hs
    have hc' : countGE (a::b) z = countGE b z + (if z ≤ a then 1 else 0) := by
      unfold countGE; simp [List.countP_cons]
    cases i with
    | zero =>
      rw [List.getD_cons_zero]
      by_cases h : z ≤ a
      · exact h
      · have hz : countGE b z = 0 := by
          unfold countGE
          apply List.countP_eq_zero.mpr
          intro c hmem
          have := hhead c hmem
          simp; omega
        simp [h,hz] at hc'
        omega
    | succ i =>
      rw [List.getD_cons_succ]
      apply ih i htail
      by_cases h : z ≤ a <;> simp [h] at hc' <;> omega

theorem sorted_getD_mono (b : List Nat) (hs : b.Pairwise (fun a c => c ≤ a)) :
    ∀ i, b.getD (i+1) 0 ≤ b.getD i 0 := by
  induction b with
  | nil => intro i; simp
  | cons a b ih =>
    intro i
    obtain ⟨hhead,htail⟩ := List.pairwise_cons.mp hs
    cases i with
    | zero =>
      rw [List.getD_cons_succ,List.getD_cons_zero]
      cases b with
      | nil => simp
      | cons c b => rw [List.getD_cons_zero]; exact hhead c (by simp)
    | succ i => rw [List.getD_cons_succ,List.getD_cons_succ]; exact ih htail i

theorem getD_mem (b : List Nat) (i : Nat) (hi : i < b.length) : b.getD i 0 ∈ b := by
  induction b generalizing i with
  | nil => simp at hi
  | cons a b ih =>
    cases i with
    | zero => simp
    | succ i => rw [List.getD_cons_succ]; exact List.mem_cons_of_mem _ (ih i (by simp at hi; omega))

theorem first_crossing (b : List Nat) (N k : Nat) (h0 : b.getD 0 0 < N)
    (hs : b.Pairwise (fun a c => c ≤ a)) (hk : N ≤ b.getD k 0+k) :
    ∃ j, j ≤ k ∧ b.getD j 0+j = N ∧ ∀ i, i < j → b.getD i 0+i < N := by
  obtain ⟨j,_,hj,hcross,hmin⟩ := least_witness (fun i => N ≤ b.getD i 0+i) 0 k ⟨k,by omega,by omega,hk⟩
  refine ⟨j,hj,?_,?_⟩
  · cases j with
    | zero => change N ≤ b.getD 0 0 + 0 at hcross; omega
    | succ j =>
      have h := hmin j (by omega) (by omega)
      have hm := sorted_getD_mono b hs j
      omega
  · intro i hi
    have := hmin i (by omega) hi
    omega

-- A zero deficit preceded only by strictly positive deficits at most t.
def Cut (N t : Nat) (b : List Nat) (j : Nat) : Prop :=
  j < b.length ∧ b.getD j 0 + j = N ∧
  ∀ i, i < j → b.getD i 0+i < N ∧ N ≤ b.getD i 0+i+t

-- Source-level arbitrary-order failure of a multiset on N-1 real spots.
-- The newest-first list of preferences can be any permutation of b.
def Unsafe (N t : Nat) (b : List Nat) : Prop :=
  ∃ h : List Entry, Run t h ∧ (h.map Prod.fst).Perm b ∧ ∃ x ∈ h, N ≤ x.2

-- First failing chronological prefix of length k, extendible to a permutation of b.
def FailingPrefix (N t : Nat) (b : List Nat) (k : Nat) : Prop :=
  ∃ (a : Nat) (h : List Entry) (rest : List Nat),
    Run t ((a,N)::h) ∧ (∀ x ∈ h, x.2 < N) ∧ k = h.length+1 ∧
      (((a,N)::h).map Prod.fst ++ rest).Perm b

theorem failing_prefix_cut {N t : Nat} {b : List Nat} {k : Nat}
    (hN : 1 ≤ N) (hv : ∀ a ∈ b, 1 ≤ a ∧ a < N)
    (hs : b.Pairwise (fun a c => c ≤ a)) (hf : FailingPrefix N t b k) :
    ∃ j, Cut N t b j ∧ j+1 ≤ k := by
  obtain ⟨a,h,rest,hr,_,hkl,hperm⟩ := hf
  let pre := (a,N)::h
  have hpre : ∀ x ∈ pre, 1 ≤ x.1 ∧ x.1 < N := by
    intro x hx
    apply hv x.1
    apply hperm.mem_iff.mp
    exact List.mem_append_left _ (List.mem_map.mpr ⟨x,hx,rfl⟩)
  obtain ⟨r,hr1,hrN,H⟩ := terminal_coverage hN hr hpre ⟨a,by simp⟩
  let L := N-r+1
  have hL : L ≤ countGE (pre.map Prod.fst) r := by
    apply interval_count pre r L r
    intro p hp hp'
    obtain ⟨c,hc,hcr,_⟩ := H p hp (by unfold L at hp'; omega)
    exact ⟨c,hc,hcr⟩
  have hLb : L ≤ countGE b r := Nat.le_trans hL (count_of_prefix_perm r hperm)
  have hLlen : L ≤ b.length := Nat.le_trans hLb (countGE_le_length b r)
  have hLk : L ≤ k := by
    have hlen := Nat.le_trans hL (countGE_le_length (pre.map Prod.fst) r)
    simpa [pre, hkl, Nat.add_comm] using hlen
  have hLpos : 0 < L := by unfold L; omega
  have hrank := sorted_rank b (L-1) r hs (by omega : L-1+1 ≤ countGE b r)
  have hcross : N ≤ b.getD (L-1) 0+(L-1) := by unfold L at *; omega
  have h0 : b.getD 0 0 < N := (hv _ (getD_mem b 0 (by omega))).2
  obtain ⟨j,hj,hje,hmin⟩ := first_crossing b N (L-1) h0 hs hcross
  refine ⟨j,⟨by omega,hje,?_⟩,by omega⟩
  intro i hi
  refine ⟨hmin i hi,?_⟩
  have hip : r ≤ N-i := by unfold L at hj; omega
  have hc : i+1 ≤ countGE (pre.map Prod.fst) (N-i-t) := by
    apply interval_count pre (N-i) (i+1) (N-i-t)
    intro p hp hp'
    obtain ⟨c,hc,hcr,hpt⟩ := H p (by omega) (by omega)
    exact ⟨c,hc,by omega⟩
  have hrank' := sorted_rank b i (N-i-t) hs (Nat.le_trans hc (count_of_prefix_perm _ hperm))
  omega

theorem unsafe_prefix {N t : Nat} {b : List Nat}
    (hv : ∀ a ∈ b, a < N) (hu : Unsafe N t b) : ∃ k, FailingPrefix N t b k := by
  obtain ⟨h,hr,hperm,hbad⟩ := hu
  have ha : ∀ x ∈ h, x.1 < N := by
    intro x hx
    exact hv x.1 (hperm.mem_iff.mp (List.mem_map.mpr ⟨x,hx,rfl⟩))
  obtain ⟨pre,post,a,tail,he,hpre,hvalid,hsmall⟩ := overflow_prefix hr ha hbad
  refine ⟨tail.length+1,a,tail,post.map Prod.fst,?_,hsmall,rfl,?_⟩
  · simpa [hpre] using hvalid
  · rw [← hpre]
    rw [he,List.map_append] at hperm
    exact (List.perm_append_comm).trans hperm

-- Every valid prefix extends to a full run for any remaining preferences.
theorem extend_run (t : Nat) (rest : List Nat) (h : List Entry) (hr : Run t h) :
    ∃ post : List Entry, Run t (post++h) ∧ post.map Prod.fst = rest := by
  induction rest with
  | nil => exact ⟨[],by simpa using hr,rfl⟩
  | cons a rest ih =>
    obtain ⟨post,hp,hm⟩ := ih
    obtain ⟨p,hfree⟩ := firstFree_exists t (post++h) a
    exact ⟨(a,p)::post,Run.push hp hfree,by simp [hm]⟩

theorem prefix_unsafe {N t : Nat} {b : List Nat} {k : Nat}
    (hf : FailingPrefix N t b k) : Unsafe N t b := by
  obtain ⟨a,h,rest,hr,_,_,hp⟩ := hf
  let pre := (a,N)::h
  obtain ⟨post,hfull,hm⟩ := extend_run t rest pre hr
  refine ⟨post++pre,hfull,?_,(a,N),?_,by simp⟩
  · rw [List.map_append,hm]
    exact List.perm_append_comm.trans hp
  · exact List.mem_append_right _ (by simp [pre])


-- Canonical failing run with newest-first preferences, hence reversed order.
def canon (r : Nat) : List Nat → List Entry
  | [] => []
  | a::b => (a,r+b.length)::canon r b

@[simp] theorem canon_length (r : Nat) (b : List Nat) : (canon r b).length = b.length := by
  induction b with
  | nil => rfl
  | cons a b ih => simp [canon,ih]

@[simp] theorem canon_fst (r : Nat) (b : List Nat) : (canon r b).map Prod.fst = b := by
  induction b with
  | nil => rfl
  | cons a b ih => simp [canon,ih]

theorem canon_pos (r : Nat) (b : List Nat) (i : Nat) (hi : i < (canon r b).length) :
    ((canon r b)[i]).2 + i+1 = r+b.length := by
  induction b generalizing i with
  | nil => simp at hi
  | cons a b ih =>
    cases i with
    | zero => simp [canon]; omega
    | succ i =>
      have hi' : i < (canon r b).length := by simp at hi ⊢; omega
      have he := ih i hi'
      change ((canon r b)[i]).2+(i+1)+1 = r+(a::b).length
      simp; omega

theorem active_canon (r t : Nat) (b : List Nat) (q : Nat) :
    q ∈ active t (canon r b) ↔ r ≤ q ∧ q < r+b.length ∧ r+b.length ≤ q+t := by
  constructor
  · intro hm
    obtain ⟨x,hx,he⟩ := List.mem_map.mp hm
    obtain ⟨i,hi,he'⟩ := List.mem_iff_getElem.mp hx
    have hi' : i < (canon r b).length := by
      rw [List.length_take] at hi
      omega
    have hit : i < t := by rw [List.length_take] at hi; omega
    rw [List.getElem_take] at he'
    have he'' := canon_pos r b i hi'
    rw [he',he] at he''
    simp at hi'
    omega
  · intro h
    let i := r+b.length-1-q
    have hi : i < (canon r b).length := by simp [i]; omega
    have hit : i < t := by unfold i; omega
    have htake : i < ((canon r b).take t).length := by rw [List.length_take]; omega
    let x := ((canon r b).take t)[i]
    have hx : x ∈ (canon r b).take t := List.mem_iff_getElem.mpr ⟨i,htake,rfl⟩
    have he : x.2 = q := by
      have hp := canon_pos r b i hi
      change (((canon r b).take t)[i]).2 = q
      rw [List.getElem_take]
      unfold i at *
      omega
    exact List.mem_map.mpr ⟨x,hx,he⟩

theorem canon_valid (r t : Nat) (b : List Nat)
    (hc : ∀ i, i < b.length → r ≤ b.getD i 0 ∧
      b.getD i 0+i+1 ≤ r+b.length ∧ r+b.length ≤ b.getD i 0+i+1+t) :
    Run t (canon r b) := by
  induction b with
  | nil => exact Run.nil
  | cons a b ih =>
    have htail : Run t (canon r b) := ih (by
      intro i hi
      have h := hc (i+1) (by simp; omega)
      rw [List.getD_cons_succ,List.length_cons] at h
      omega)
    change Run t ((a,r+b.length)::canon r b)
    apply Run.push htail
    have hhead := hc 0 (by simp)
    rw [List.getD_cons_zero,List.length_cons] at hhead
    refine ⟨by omega,?_,?_⟩
    · intro hm
      have := (active_canon r t b (r+b.length)).mp hm
      omega
    · intro q hqa hqp
      apply (active_canon r t b q).mpr
      omega

theorem getD_take_eq (b : List Nat) (k i : Nat) (hi : i < k) :
    (b.take k).getD i 0 = b.getD i 0 := by
  induction b generalizing i k with
  | nil => simp
  | cons a b ih =>
    cases k with
    | zero => omega
    | succ k =>
      cases i with
      | zero => rfl
      | succ i => simpa [List.take_succ_cons,List.getD_cons_succ] using ih k i (by omega)

theorem sorted_getD_antitone (b : List Nat) (hs : b.Pairwise (fun a c => c ≤ a))
    (i j : Nat) (hij : i ≤ j) : b.getD j 0 ≤ b.getD i 0 := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases h : i ≤ j
    · exact Nat.le_trans (sorted_getD_mono b hs j) (ih h)
    · have he : i = j+1 := by omega
      subst i; exact Nat.le_refl _

-- Strong constructive conclusion: exact canonical preference prefix and length.
theorem cut_witness {N t : Nat} {b : List Nat} {j : Nat}
    (_hv : ∀ a ∈ b, 1 ≤ a ∧ a < N) (hs : b.Pairwise (fun a c => c ≤ a))
    (hc : Cut N t b j) :
    ∃ (a : Nat) (h : List Entry), Run t ((a,N)::h) ∧
      (∀ x ∈ h, x.2 < N) ∧ h.length = j ∧
      ((a,N)::h).map Prod.fst = b.take (j+1) := by
  obtain ⟨hj,hzero,hbound⟩ := hc
  let r := b.getD j 0
  let pre := b.take (j+1)
  have hprelen : pre.length = j+1 := by
    simp [pre,List.length_take, Nat.min_eq_left (by omega : j+1 ≤ b.length)]
  have hNr : r+j = N := hzero
  have hp : ∀ i, i < pre.length → r ≤ pre.getD i 0 ∧
      pre.getD i 0+i+1 ≤ r+pre.length ∧ r+pre.length ≤ pre.getD i 0+i+1+t := by
    intro i hi
    have hi' : i < j+1 := by omega
    have he : pre.getD i 0 = b.getD i 0 := getD_take_eq b (j+1) i hi'
    rw [he,hprelen]
    refine ⟨sorted_getD_antitone b hs i j (by omega),?_,?_⟩
    · by_cases h : i=j
      · subst i; omega
      · have hb := (hbound i (by omega)).1
        omega
    · by_cases h : i=j
      · subst i; omega
      · have hb := (hbound i (by omega)).2
        omega
  have hr := canon_valid r t pre hp
  cases he : pre with
  | nil => rw [he] at hprelen; simp at hprelen
  | cons a tail =>
    have hta : tail.length = j := by rw [he,List.length_cons] at hprelen; omega
    have hhead : r+tail.length=N := by omega
    have he' : canon r pre = (a,N)::canon r tail := by rw [he,canon,hhead]
    rw [he'] at hr
    refine ⟨a,canon r tail,hr,?_,by simpa using hta,?_⟩
    · intro x hx
      obtain ⟨i,hi,hx'⟩ := List.mem_iff_getElem.mp hx
      have hp := canon_pos r tail i hi
      rw [hx'] at hp
      omega
    · rw [← he',canon_fst]

theorem cut_failing_prefix {N t : Nat} {b : List Nat} {j : Nat}
    (hv : ∀ a ∈ b, 1 ≤ a ∧ a < N) (hs : b.Pairwise (fun a c => c ≤ a)) (hc : Cut N t b j) :
    FailingPrefix N t b (j+1) := by
  obtain ⟨a,h,hr,hlt,hlen,hmap⟩ := cut_witness hv hs hc
  refine ⟨a,h,b.drop (j+1),hr,hlt,by omega,?_⟩
  rw [hmap,List.take_append_drop]

theorem cut_unique {N t : Nat} {b : List Nat} {i j : Nat}
    (hi : Cut N t b i) (hj : Cut N t b j) : i=j := by
  by_cases h : i<j
  · have := (hj.2.2 i h).1
    have := hi.2.1
    omega
  by_cases h : j<i
  · have := (hi.2.2 j h).1
    have := hj.2.1
    omega
  omega

-- All lengths, meters and streets, not a bounded finite census.
theorem unsafe_iff_cut {N t : Nat} {b : List Nat} (hN : 1 ≤ N)
    (hv : ∀ a ∈ b, 1 ≤ a ∧ a < N) (hs : b.Pairwise (fun a c => c ≤ a)) :
    Unsafe N t b ↔ ∃ j, Cut N t b j := by
  constructor
  · intro hu
    obtain ⟨k,hk⟩ := unsafe_prefix (fun a ha => (hv a ha).2) hu
    obtain ⟨j,hj,_⟩ := failing_prefix_cut hN hv hs hk
    exact ⟨j,hj⟩
  · intro h
    obtain ⟨j,hj⟩ := h
    exact prefix_unsafe (cut_failing_prefix hv hs hj)

theorem shortest_failure {N t : Nat} {b : List Nat} {j : Nat} (hN : 1 ≤ N)
    (hv : ∀ a ∈ b, 1 ≤ a ∧ a < N) (hs : b.Pairwise (fun a c => c ≤ a))
    (hc : Cut N t b j) : FailingPrefix N t b (j+1) ∧
      ∀ k, FailingPrefix N t b k → j+1 ≤ k := by
  refine ⟨cut_failing_prefix hv hs hc,?_⟩
  intro k hk
  obtain ⟨i,hi,hik⟩ := failing_prefix_cut hN hv hs hk
  have he := cut_unique hc hi
  omega

#print axioms firstFree_exists
#print axioms firstFree_unique
#print axioms run_exists
#print axioms run_unique
#print axioms overflow_prefix
#print axioms terminal_coverage
#print axioms failing_prefix_cut
#print axioms cut_witness
#print axioms unsafe_iff_cut
#print axioms shortest_failure


-- Literal chronological preference words, and success under every permutation.
def MPF (N t : Nat) (w : List Nat) : Prop :=
  ∃ h : List Entry, Run t h ∧ h.map Prod.fst = w.reverse ∧ ∀ x ∈ h, x.2 < N

def Universal (N t : Nat) (w : List Nat) : Prop :=
  ∀ v : List Nat, v.Perm w → MPF N t v

theorem universal_iff_not_unsafe (N t : Nat) (w : List Nat) :
    Universal N t w ↔ ¬Unsafe N t w := by
  constructor
  · intro hu hf
    obtain ⟨h,hr,hperm,x,hx,hbad⟩ := hf
    let v := (h.map Prod.fst).reverse
    obtain ⟨k,kr,hm,hgood⟩ := hu v ((List.reverse_perm _).trans hperm)
    have he : k.map Prod.fst = h.map Prod.fst := by simpa [v] using hm
    have he' := run_unique kr hr he
    subst k
    have := hgood x hx
    omega
  · intro hu v hv
    obtain ⟨h,hr,hm⟩ := run_exists t v.reverse
    refine ⟨h,hr,hm,?_⟩
    intro x hx
    by_cases hbad : N ≤ x.2
    · apply False.elim (hu ⟨h,hr,?_,x,hx,hbad⟩)
      rw [hm]
      exact (List.reverse_perm v).trans hv
    · omega

def descending (w : List Nat) : List Nat := w.mergeSort (fun a b => decide (b ≤ a))

theorem descending_perm (w : List Nat) : (descending w).Perm w := List.mergeSort_perm _ _

theorem descending_sorted (w : List Nat) : (descending w).Pairwise (fun a b => b ≤ a) := by
  have h := List.pairwise_mergeSort (le := fun (a b : Nat) => decide (b ≤ a))
    (by intro a b c hab hbc; simp at hab hbc ⊢; omega)
    (by intro a b; simp; omega) w
  exact h.imp (by intro a b h; simpa using h)

theorem unsafe_perm {N t : Nat} {b w : List Nat} (hp : b.Perm w) :
    Unsafe N t b ↔ Unsafe N t w := by
  constructor
  · intro h
    obtain ⟨l,hr,hm,hbad⟩ := h
    exact ⟨l,hr,hm.trans hp,hbad⟩
  · intro h
    obtain ⟨l,hr,hm,hbad⟩ := h
    exact ⟨l,hr,hm.trans hp.symm,hbad⟩

-- The literal original question: all permutations of any valid preference word.
-- N = n+1; the theorem also handles t=0 and the empty word, harmless extensions.
theorem problem1_solution (N t : Nat) (w : List Nat) (hN : 1 ≤ N)
    (hv : ∀ a ∈ w, 1 ≤ a ∧ a < N) :
    Universal N t w ↔ ¬∃ j, Cut N t (descending w) j := by
  have hp := descending_perm w
  have hs := descending_sorted w
  have hv' : ∀ a ∈ descending w, 1 ≤ a ∧ a < N := by
    intro a ha
    exact hv a (hp.mem_iff.mp ha)
  rw [universal_iff_not_unsafe,← unsafe_perm hp,unsafe_iff_cut hN hv' hs]

#print axioms descending_sorted
#print axioms universal_iff_not_unsafe
#print axioms problem1_solution

end MeteredEndToEnd38
