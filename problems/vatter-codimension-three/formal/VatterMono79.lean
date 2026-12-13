import Std

namespace VatterMono79

abbrev Cell := Nat × Nat

def conflict (p : Cell) (i : Nat) : Bool :=
  decide (i < p.1) != decide (i < p.2)

def conflicts (ps : List Cell) (i : Nat) : Bool :=
  ps.any (fun p => conflict p i)

def bad (m : Nat) (ps : List Cell) : List Nat :=
  (List.range m).filter (conflicts ps)

def bounds (m : Nat) (ps : List Cell) : Prop :=
  ∀ p ∈ ps, p.1 ≤ m ∧ p.2 ≤ m

def increasing (ps : List Cell) : Prop :=
  ps.Pairwise (fun p q => p.1 ≤ q.1 ∧ p.2 ≤ q.2)

/-- An earlier increasing occurrence using all the marked extras. The
    coordinates are the numbers of original anchors left/below each extra.
    `D` is the actual set of omitted anchors, not a count approximation.
    Within equal coordinate gaps, extras have increasing relative value order.
    Nonempty + all omissions at/after the first extra's gap is precisely the
    lex-earliest test for the marked original occurrence. -/
def early (m : Nat) (p : Cell) (tail : List Cell) : Prop :=
  bounds m (p::tail) ∧ increasing (p::tail) ∧
  ∃ D : List Nat, D.Nodup ∧ D.length = (p::tail).length ∧
    (∀ i ∈ D, p.1 ≤ i ∧ i < m) ∧
    (∀ i ∈ bad m (p::tail), i ∈ D)

theorem conflict_iff (p : Cell) (i : Nat) : conflict p i = true ↔
    (p.1 ≤ i ∧ i < p.2) ∨ (p.2 ≤ i ∧ i < p.1) := by
  unfold conflict
  by_cases hx : i < p.1 <;> by_cases hy : i < p.2 <;> simp [hx,hy] <;> omega

theorem bad_mem (m : Nat) (ps : List Cell) (i : Nat) : i ∈ bad m ps ↔
    i < m ∧ ∃ p ∈ ps, (p.1 ≤ i ∧ i < p.2) ∨ (p.2 ≤ i ∧ i < p.1) := by
  simp [bad, conflicts, List.any_eq_true, conflict_iff]

theorem bad_nodup (m : Nat) (ps : List Cell) : (bad m ps).Nodup :=
  List.filter_sublist.nodup List.nodup_range

theorem suffix_mem (m x i : Nat) :
    i ∈ List.range' x (m-x) ↔ x ≤ i ∧ i < m := by
  rw [List.mem_range']
  simp only [Nat.one_mul]
  constructor
  · rintro ⟨j,hj,rfl⟩
    omega
  · intro h
    exact ⟨i-x, by omega, by omega⟩

theorem fill_suffix (m x r : Nat) (B : List Nat)
    (hB : B.Nodup) (hsub : ∀ i ∈ B, x ≤ i ∧ i < m)
    (hlo : B.length ≤ r) (hhi : r ≤ m-x) :
    ∃ D : List Nat, D.Nodup ∧ D.length = r ∧
      (∀ i ∈ D, x ≤ i ∧ i < m) ∧ (∀ i ∈ B, i ∈ D) := by
  let S := List.range' x (m-x)
  let C := S.filter (fun i => !(B.contains i))
  have hslen : S.length = m-x := by simp [S]
  have hsc : ∀ i ∈ C, i ∈ S ∧ i ∉ B := by
    intro i hi
    simpa [C] using hi
  have hcn : C.Nodup := List.filter_sublist.nodup (List.nodup_range' 1)
  have hbn : ∀ i ∈ B, i ∈ S := by
    intro i hi
    exact (suffix_mem m x i).2 (hsub i hi)
  have hBC : (B++C).Nodup := by
    rw [List.nodup_append]
    exact ⟨hB,hcn,fun a ha b hb he => (hsc b hb).2 (he ▸ ha)⟩
  have hcover : S ⊆ B++C := by
    intro i hi
    by_cases h : i ∈ B
    · simp [h]
    · have h' : i ∈ C := by simp [C,hi,h]
      simp [h']
  have hsize := (List.nodup_range' (s:=x) (n:=m-x) 1).length_le_of_subset hcover
  rw [hslen,List.length_append] at hsize
  have htake : (C.take (r-B.length)).length = r-B.length := by
    rw [List.length_take]
    omega
  let D := B ++ C.take (r-B.length)
  have hD : D.Nodup := by
    rw [show D = B ++ C.take (r-B.length) from rfl, List.nodup_append]
    exact ⟨hB,List.Sublist.nodup (List.take_sublist _ _) hcn,
      fun a ha b hb he => (hsc b (List.mem_of_mem_take hb)).2 (he ▸ ha)⟩
  refine ⟨D,hD,?_,?_,?_⟩
  · simp only [D,List.length_append,htake]
    omega
  · intro i hi
    simp only [D,List.mem_append] at hi
    rcases hi with h|h
    · exact hsub i h
    · exact (suffix_mem m x i).1 ((hsc i (List.mem_of_mem_take h)).1)
  · intro i hi
    simp [D,hi]

theorem early_iff (m : Nat) (p : Cell) (tail : List Cell) :
    early m p tail ↔
      bounds m (p::tail) ∧ increasing (p::tail) ∧
      (bad m (p::tail)).length ≤ (p::tail).length ∧
      p.1+(p::tail).length ≤ m ∧
      (∀ i ∈ bad m (p::tail), p.1 ≤ i) := by
  constructor
  · rintro ⟨hb,hi,D,hn,hl,hr,hd⟩
    refine ⟨hb,hi,?_,?_,?_⟩
    · rw [← hl]
      exact (bad_nodup m (p::tail)).length_le_of_subset hd
    · have hsub : D ⊆ List.range' p.1 (m-p.1) := by
        intro i h
        exact (suffix_mem m p.1 i).2 (hr i h)
      have hn' := hn.length_le_of_subset hsub
      rw [hl,List.length_range'] at hn'
      simp only [List.length_cons] at hn' ⊢
      omega
    · intro i h
      exact (hr i (hd i h)).1
  · rintro ⟨hb,hi,hlo,hhi,hx⟩
    refine ⟨hb,hi,?_⟩
    apply fill_suffix m p.1 (p::tail).length (bad m (p::tail))
      (bad_nodup m (p::tail))
    · intro i h
      exact ⟨hx i h,((bad_mem m (p::tail) i).1 h).1⟩
    · exact hlo
    · omega

theorem bad_subset {m : Nat} {ps qs : List Cell} (h : ps ⊆ qs) :
    bad m ps ⊆ bad m qs := by
  intro i hi
  rcases (bad_mem m ps i).1 hi with ⟨hm,p,hp,hc⟩
  exact (bad_mem m qs i).2 ⟨hm,p,h hp,hc⟩

/-- For an earlier occurrence that ceases to be earlier after dropping any
    particular later extra, the conflict union is saturated and that later
    extra has no uniquely conflicting anchor. This applies at arbitrary size. -/
theorem saturated_and_no_unique (m : Nat) (p q : Cell) (pre post : List Cell)
    (h : early m p (pre ++ q::post))
    (hmin : ¬ early m p (pre++post)) :
    (bad m (p::(pre++q::post))).length = (p::(pre++q::post)).length ∧
    (∀ i ∈ bad m (p::(pre++q::post)), i ∈ bad m (p::(pre++post))) := by
  have sub : (p::(pre++post)).Sublist (p::(pre++q::post)) :=
    List.Sublist.cons_cons p ((List.Sublist.cons q (List.Sublist.refl post)).append_left pre)
  have bsub := bad_subset (m:=m) sub.subset
  obtain ⟨hb,hi,hlo,hhi,hx⟩ := (early_iff m p (pre++q::post)).1 h
  have hlen : (p::(pre++q::post)).length = (p::(pre++post)).length + 1 := by
    simp only [List.length_cons,List.length_append]
    omega
  have hgreater : (p::(pre++post)).length < (bad m (p::(pre++post))).length := by
    by_cases ht : (p::(pre++post)).length < (bad m (p::(pre++post))).length
    · exact ht
    · exfalso
      apply hmin
      apply (early_iff m p (pre++post)).2
      exact ⟨fun a ha => hb a (sub.subset ha),List.Pairwise.sublist sub hi,
        by omega,by omega,fun i hi => hx i (bsub hi)⟩
  have hle := (bad_nodup m (p::(pre++post))).length_le_of_subset bsub
  have hsat : (bad m (p::(pre++q::post))).length = (p::(pre++q::post)).length := by omega
  refine ⟨hsat,?_⟩
  intro i hii
  by_cases hnot : i ∈ bad m (p::(pre++post))
  · exact hnot
  · exfalso
    have esub : bad m (p::(pre++post)) ⊆ (bad m (p::(pre++q::post))).erase i := by
      intro j hj
      exact (List.Nodup.mem_erase_iff (bad_nodup m (p::(pre++q::post)))).2
        ⟨by intro he; exact hnot (he ▸ hj),bsub hj⟩
    have hshort := (bad_nodup m (p::(pre++post))).length_le_of_subset esub
    rw [List.length_erase_of_mem hii] at hshort
    omega

def minimalTriple (m : Nat) (p q r : Cell) : Prop :=
  early m p [q,r] ∧
  ¬early m p [] ∧ ¬early m q [] ∧ ¬early m r [] ∧
  ¬early m p [q] ∧ ¬early m p [r] ∧ ¬early m q [r]

theorem no_early_of_large_conflict (m : Nat) (p : Cell) (tail : List Cell) (C : List Nat)
    (hn : C.Nodup) (hs : C ⊆ bad m (p::tail)) (hl : (p::tail).length < C.length) :
    ¬early m p tail := by
  intro h
  have h1 := ((early_iff m p tail).1 h).2.2.1
  have h2 := hn.length_le_of_subset hs
  omega

theorem no_early_of_prior_conflict (m : Nat) (p : Cell) (tail : List Cell) (i : Nat)
    (hbad : i ∈ bad m (p::tail)) (hprior : i < p.1) :
    ¬early m p tail := by
  intro h
  have h1 := ((early_iff m p tail).1 h).2.2.2.2 i hbad
  omega

/-- The two-parameter quadratic family of genuine minimal three-witnesses.
    No finite enumeration or assumption on m is used. -/
theorem quadratic_family (m x t : Nat) (ht : x+2 ≤ t) (hm : t < m) :
    minimalTriple m (x,x+2) (t+1,t) (t+1,t) := by
  have hp0 : x ∈ bad m ([(x,x+2)] : List Cell) := by
    apply (bad_mem m _ _).2
    exact ⟨by omega,(x,x+2),by simp,Or.inl ⟨by simp,by simp⟩⟩
  have hp1 : x+1 ∈ bad m ([(x,x+2)] : List Cell) := by
    apply (bad_mem m _ _).2
    exact ⟨by omega,(x,x+2),by simp,Or.inl ⟨by simp,by omega⟩⟩
  have hq : t ∈ bad m ([(t+1,t)] : List Cell) := by
    apply (bad_mem m _ _).2
    exact ⟨hm,(t+1,t),by simp,Or.inr ⟨by simp,by omega⟩⟩
  have pSingle : ¬ early m (x,x+2) [] := by
    apply no_early_of_large_conflict m (x,x+2) [] [x,x+1]
    · simp
    · intro i hi
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hi
      rcases hi with h|h
      · simpa [h] using hp0
      · simpa [h] using hp1
    · simp
  have qNo (tail : List Cell) : ¬early m (t+1,t) tail := by
    apply no_early_of_prior_conflict m (t+1,t) tail t
    · exact bad_subset (m:=m) (show ([(t+1,t)] : List Cell) ⊆ (t+1,t)::tail by simp) hq
    · simp
  have pqNo : ¬early m (x,x+2) [(t+1,t)] := by
    apply no_early_of_large_conflict m (x,x+2) [(t+1,t)] [x,x+1,t]
    · simp [List.nodup_cons,show x ≠ t by omega,show x+1 ≠ t by omega]
    · intro i hi
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hi
      have hs1 : ([(x,x+2)] : List Cell) ⊆ [(x,x+2),(t+1,t)] := by simp
      have hs2 : ([(t+1,t)] : List Cell) ⊆ [(x,x+2),(t+1,t)] := by simp
      rcases hi with h|h|h
      · rw [h]; exact bad_subset (m:=m) hs1 hp0
      · rw [h]; exact bad_subset (m:=m) hs1 hp1
      · rw [h]; exact bad_subset (m:=m) hs2 hq
    · simp
  refine ⟨?_,pSingle,qNo [],qNo [],pqNo,pqNo,qNo [(t+1,t)]⟩
  refine ⟨?_,?_,[x,x+1,t],?_,by simp,?_,?_⟩
  · simp [bounds]; omega
  · simp [increasing]; omega
  · simp [List.nodup_cons,show x ≠ t by omega,show x+1 ≠ t by omega]
  · intro i hi
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hi
    omega
  · intro i hi
    rcases (bad_mem m _ _).1 hi with ⟨_,u,hu,hc⟩
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hu
    simp only [List.mem_cons,List.mem_nil_iff,or_false]
    rcases hu with h|h|h <;> subst u <;> change (_ ≤ _ ∧ _ < _) ∨ (_ ≤ _ ∧ _ < _) at hc <;> omega

-- All-order algebraic checks for the active polynomial and collision weights.
def rowPower (m : Int) (i : Nat) : Int := m*(m-1)^i+(m+1)^i

def colPower (m : Int) (i : Nat) : Int := 2*m^i+(m-1)*(m-1)^i

theorem active3_polynomial (m : Int) :
    let a := m*m+1
    let r2 := rowPower m 2
    let r3 := rowPower m 3
    let c2 := colPower m 2
    let c3 := colPower m 3
    let s := 2*a+(m-1)*c2
    a^3+3*a*(r2+c2)+2*(r3+c3)+3*a^2+6*s+6*(r2+c2)+4*a =
      m^6+6*m^5+10*m^4+16*m^3+55*m^2+26*m+30 := by
  simp [rowPower,colPower]
  grind

theorem active2_polynomial (m : Int) :
    let a := m*m+1
    a^2 + rowPower m 2 + colPower m 2 + a =
      m^4+2*m^3+m^2+6*m+2 := by
  simp [rowPower,colPower]
  grind

def bit (b : Bool) : Int := if b then 1 else 0

theorem triple_ie (a b c d : Bool) (hd : d = true → a = false ∧ b = false ∧ c = false) :
    bit (!(a || b || c || d)) =
      1-bit a-bit b-bit c +bit (a&&b)+bit (a&&c)+bit (b&&c)-bit (a&&b&&c)-bit d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [bit]

#print axioms conflict_iff
#print axioms bad_mem
#print axioms fill_suffix
#print axioms early_iff
#print axioms saturated_and_no_unique
#print axioms quadratic_family
#print axioms active3_polynomial
#print axioms active2_polynomial
#print axioms triple_ie
end VatterMono79
