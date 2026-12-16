import Std
namespace MeteredPermutation

def Trace (N t : Nat) (l : List (Nat × Nat)) : Prop :=
  (∀ a p, (a,p) ∈ l → 1 ≤ a ∧ a < N ∧ a ≤ p ∧ p ≤ a+t ∧ p ≤ N) ∧
  (∀ a p, (a,p) ∈ l → ∀ j, a ≤ j → j < p → ∃ b, (b,j) ∈ l) ∧
  (∃ a, (a,N) ∈ l)

theorem maximal_suffix (P : Nat → Prop) (N : Nat)
    (hN : 1 ≤ N) (h : P N) :
    ∃ r, 1 ≤ r ∧ r ≤ N ∧
      (∀ j, r ≤ j → j ≤ N → P j) ∧ (r = 1 ∨ ¬P (r-1)) := by
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases hz : N = 0
    · subst N
      refine ⟨1, by omega, by omega, ?_, Or.inl rfl⟩
      intro j hj hj'
      have : j = 1 := by omega
      subst j
      exact h
    · by_cases hp : P N
      · obtain ⟨r, hr, hrN, hs, hg⟩ := ih (by omega) hp
        refine ⟨r,hr,by omega,?_,hg⟩
        intro j hj hj'
        by_cases he : j = N+1
        · subst j
          exact h
        · exact hs j hj (by omega)
      · refine ⟨N+1,by omega,by omega,?_,Or.inr ?_⟩
        · intro j hj hj'
          have : j = N+1 := by omega
          subst j
          exact h
        · simpa using hp

theorem trace_suffix {N t : Nat} {l : List (Nat × Nat)}
    (hN : 1 ≤ N) (h : Trace N t l) :
    ∃ r, 1 ≤ r ∧ r < N ∧
      (∀ p, r ≤ p → p ≤ N → ∃ a, (a,p) ∈ l ∧
        r ≤ a ∧ a ≤ p ∧ p ≤ a+t) := by
  obtain ⟨r,hr,hrN,hs,hg⟩ :=
    maximal_suffix (fun j => ∃ a, (a,j) ∈ l) N hN h.2.2
  have H : ∀ p, r ≤ p → p ≤ N → ∃ a, (a,p) ∈ l ∧
        r ≤ a ∧ a ≤ p ∧ p ≤ a+t := by
    intro p hp hpN
    obtain ⟨a,ha⟩ := hs p hp hpN
    obtain ⟨ha1,haN,hap,hpt,hpN'⟩ := h.1 a p ha
    refine ⟨a,ha,?_,hap,hpt⟩
    by_cases hlt : r ≤ a
    · exact hlt
    · rcases hg with he | hgap
      · omega
      · exact False.elim (hgap (h.2.1 a p ha (r-1) (by omega) (by omega)))
  obtain ⟨a,ha,har,hap,hpt⟩ := H N hrN (by omega)
  have := (h.1 a N ha).2.1
  exact ⟨r,hr,by omega,H⟩

theorem cover_length (l : List (Nat × Nat)) (r k : Nat)
    (h : ∀ p, r ≤ p → p < r+k → ∃ a, (a,p) ∈ l) :
    k ≤ l.length := by
  induction k generalizing l with
  | zero => omega
  | succ k ih =>
    obtain ⟨a,ha⟩ := h (r+k) (by omega) (by omega)
    have h' : ∀ p, r ≤ p → p < r+k →
        ∃ b, (b,p) ∈ l.erase (a,r+k) := by
      intro p hp hp'
      obtain ⟨b,hb⟩ := h p hp (by omega)
      refine ⟨b, (List.mem_erase_of_ne ?_).2 hb⟩
      intro he
      have := congrArg Prod.snd he
      omega
    have hi := ih (l.erase (a,r+k)) h'
    rw [List.length_erase_of_mem ha] at hi
    have hpos : 0 < l.length := by
      cases l with
      | nil => simp at ha
      | cons => simp
    omega

def countGE (l : List Nat) (z : Nat) : Nat :=
  l.countP (fun a => decide (z ≤ a))

theorem count_cover (l : List (Nat × Nat)) (r k z : Nat)
    (h : ∀ p, r ≤ p → p < r+k → ∃ a, (a,p) ∈ l ∧ z ≤ a) :
    k ≤ countGE (l.map Prod.fst) z := by
  let L := l.filter (fun v => decide (z ≤ v.1))
  have hc : ∀ p, r ≤ p → p < r+k → ∃ a, (a,p) ∈ L := by
    intro p hp hp'
    obtain ⟨a,ha,hza⟩ := h p hp hp'
    exact ⟨a,List.mem_filter.mpr ⟨ha,by simpa using hza⟩⟩
  have hlen := cover_length L r k hc
  unfold countGE
  rw [List.countP_eq_length_filter,List.filter_map,List.length_map]
  exact hlen

theorem failure_counts {N t : Nat} {l : List (Nat × Nat)}
    (hN : 1 ≤ N) (h : Trace N t l) :
    ∃ r, 1 ≤ r ∧ r < N ∧
      N-r+1 ≤ countGE (l.map Prod.fst) r ∧
      ∀ p, r ≤ p → p ≤ N → N-p+1 ≤ countGE (l.map Prod.fst) (p-t) := by
  obtain ⟨r,hr,hrN,H⟩ := trace_suffix hN h
  refine ⟨r,hr,hrN,?_,?_⟩
  · apply count_cover l r (N-r+1) r
    intro p hp hp'
    obtain ⟨a,ha,har,_,_⟩ := H p hp (by omega)
    exact ⟨a,ha,har⟩
  · intro p hp hpN
    apply count_cover l p (N-p+1) (p-t)
    intro q hq hq'
    obtain ⟨a,ha,har,hap,hpt⟩ := H q (by omega) (by omega)
    exact ⟨a,ha,by omega⟩

theorem canonical_first_free {r p t a : Nat}
    (hr : r ≤ p) (ha : r ≤ a) (hap : a ≤ p) (hpt : p ≤ a+t) :
    ¬ (r ≤ p ∧ p < p ∧ p ≤ p+t) ∧
    ∀ q, a ≤ q → q < p → r ≤ q ∧ q < p ∧ p ≤ q+t := by
  refine ⟨by omega,?_⟩
  intro q hq hqp
  omega

theorem rank_of_count (b : List Nat) (i z : Nat)
    (hs : b.Pairwise (fun a c => c ≤ a))
    (hc : i+1 ≤ countGE b z) :
    z ≤ b.getD i 0 := by
  induction b generalizing i with
  | nil => simp [countGE] at hc
  | cons a b ih =>
    obtain ⟨hhead,htail⟩ := List.pairwise_cons.mp hs
    have hc' : countGE (a::b) z = countGE b z + (if z ≤ a then 1 else 0) := by
      unfold countGE
      simp [List.countP_cons]
    cases i with
    | zero =>
      rw [List.getD_cons_zero]
      by_cases h : z ≤ a
      · exact h
      · have hb : countGE b z = 0 := by
          unfold countGE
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
      · simp [h] at hc'
        omega
      · simp [h] at hc'
        omega

theorem getD_mono (b : List Nat) (hs : b.Pairwise (fun a c => c ≤ a)) :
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
      | cons c b =>
        rw [List.getD_cons_zero]
        exact hhead c (by simp)
    | succ i =>
      rw [List.getD_cons_succ,List.getD_cons_succ]
      exact ih htail i

theorem least_hit (P : Nat → Prop) (k : Nat) (h : ∃ i, i ≤ k ∧ P i) :
    ∃ j, j ≤ k ∧ P j ∧ ∀ i, i < j → ¬P i := by
  induction k with
  | zero =>
    obtain ⟨i,hi,hp⟩ := h
    have : i = 0 := by omega
    subst i
    exact ⟨0,by omega,hp,by omega⟩
  | succ k ih =>
    by_cases hprev : ∃ i, i ≤ k ∧ P i
    · obtain ⟨j,hj,hp,hmin⟩ := ih hprev
      exact ⟨j,by omega,hp,hmin⟩
    · obtain ⟨i,hi,hp⟩ := h
      have hie : i = k+1 := by
        by_cases he : i = k+1
        · exact he
        · exact False.elim (hprev ⟨i,by omega,hp⟩)
      subst i
      refine ⟨k+1,by omega,hp,?_⟩
      intro i hi hpi
      exact hprev ⟨i,by omega,hpi⟩

theorem first_cross (b : Nat → Nat) (N k : Nat)
    (hstart : b 0 < N) (hm : ∀ i, b (i+1) ≤ b i)
    (hk : N ≤ b k+k) :
    ∃ j, j ≤ k ∧ b j+j = N ∧ ∀ i, i < j → b i+i < N := by
  obtain ⟨j,hj,hcross,hmin⟩ := least_hit (fun i => N ≤ b i+i) k ⟨k,by omega,hk⟩
  refine ⟨j,hj,?_,?_⟩
  · cases j with
    | zero => simp at hcross; omega
    | succ j =>
      have h := hmin j (by omega)
      have hm' := hm j
      omega
  · intro i hi
    have := hmin i hi
    omega

#print axioms rank_of_count
#print axioms getD_mono
#print axioms least_hit
#print axioms first_cross
#print axioms maximal_suffix
#print axioms trace_suffix
#print axioms cover_length
#print axioms count_cover
#print axioms failure_counts
#print axioms canonical_first_free
end MeteredPermutation
