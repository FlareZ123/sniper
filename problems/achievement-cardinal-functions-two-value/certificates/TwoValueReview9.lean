import Std

namespace TwoValueReview9

variable {α : Type u} {β : Type v}

-- Propagation along an actual finite deletion chain, with an explicit zero end.
def middle (k a : Nat) : Prop := 2 <= a ∧ a+2 <= k

theorem noMiddleChain (k N : Nat) (g : Nat → Nat) (hz : g N = 0)
    (hstep : ∀ n, n < N → g n + g (n+1) = 0 ∨ g n + g (n+1) = 1 ∨ g n + g (n+1) = k) :
    ¬ middle k (g 0) := by
  intro h
  have all : ∀ n, n ≤ N → middle k (g n) := by
    intro n
    induction n with
    | zero => intro _; exact h
    | succ n ih =>
      intro hn
      have hm := ih (by omega)
      have hs := hstep n (by omega)
      unfold middle at *
      omega
  have hN := all N (by omega)
  unfold middle at hN
  omega

-- Count true/false bits in a finite indexed enumeration.
theorem bitPartition (L : List Nat) (b : Nat → Bool) :
    (L.filter b).length + (L.filter (fun i => !b i)).length = L.length := by
  induction L with
  | nil => rfl
  | cons i L ih => cases h : b i <;> simp [h] <;> omega

theorem twoCount (k i j : Nat) (b : Nat → Bool) (hi : i < k) (hj : j < k)
    (hne : i ≠ j) (bi : b i = true) (bj : b j = true) :
    2 ≤ ((List.range k).filter b).length := by
  have hnd : ([i,j] : List Nat).Nodup := by simp [hne]
  have sub : ([i,j] : List Nat) ⊆ (List.range k).filter b := by
    intro a ha
    simp at ha
    rcases ha with rfl | rfl
    · exact List.mem_filter.mpr ⟨List.mem_range.mpr hi,bi⟩
    · exact List.mem_filter.mpr ⟨List.mem_range.mpr hj,bj⟩
  exact hnd.length_le_of_subset sub

def majority (k : Nat) (v : Nat → α → Bool) (c : α) : Bool :=
    decide (2*((List.range k).filter (fun i => v i c)).length ≥ k)

theorem minority (k : Nat) (v : Nat → α → Bool) (_hk : k ≥ 4)
    (hcount : ∀ c, ¬ middle k (((List.range k).filter (fun i => v i c)).length)) :
    ∀ c i j, i < k → j < k → i ≠ j → v i c ≠ majority k v c → v j c = majority k v c := by
  intro c i j hi hj hij hv
  let n := ((List.range k).filter (fun i => v i c)).length
  let z := ((List.range k).filter (fun i => !(v i c))).length
  have hsum : n+z=k := by
    simpa [n,z] using bitPartition (List.range k) (fun i => v i c)
  have hn : ¬ middle k n := hcount c
  unfold middle at hn
  unfold majority at *
  change v i c ≠ decide (2*n ≥ k) at hv
  change v j c = decide (2*n ≥ k)
  by_cases hh : 2*n ≥ k
  · simp [hh] at hv ⊢
    cases h : v j c
    · have h2 : 2 ≤ z := twoCount k i j (fun i => !(v i c)) hi hj hij (by simp [hv]) (by simp [h])
      omega
    · rfl
  · simp [hh] at hv ⊢
    cases h : v j c
    · rfl
    · have h2 : 2 ≤ n := twoCount k i j (fun i => v i c) hi hj hij hv h
      omega

-- Enumerate every increasing pair, not just a selected set of k+1 pairs.
def pairs (k : Nat) : List (Nat × Nat) :=
  (List.range k).flatMap (fun j => (List.range j).map (fun i => (i,j)))

theorem memPairs (k i j : Nat) : (i,j) ∈ pairs k ↔ i < j ∧ j < k := by
  simp [pairs,List.mem_flatMap,List.mem_map]
  constructor
  · rintro ⟨a,ha,b,hb,h1,h2⟩
    omega
  · intro h
    exact ⟨j,h.2,i,h.1,rfl,rfl⟩

theorem pairsSucc (k : Nat) : pairs (k+1) = pairs k ++ (List.range k).map (fun i => (i,k)) := by
  simp [pairs,List.range_succ,List.flatMap_append]

theorem pairsNodup (k : Nat) : (pairs k).Nodup := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [pairsSucc,List.nodup_append]
    refine ⟨ih,?_,?_⟩
    · change List.Pairwise (fun a b : Nat × Nat => a ≠ b) _
      rw [List.pairwise_map]
      apply List.Pairwise.imp (R := fun a b : Nat => a ≠ b) (S := fun a b : Nat => (a,k) ≠ (b,k)) _ (List.nodup_range (n:=k))
      intro a b h he
      exact h (congrArg (fun p : Nat × Nat => p.1) he)
    · rintro ⟨i,j⟩ hp ⟨u,v⟩ hq h
      have hj := (memPairs k i j).mp hp
      obtain ⟨a,_,ha⟩ := List.mem_map.mp hq
      have h1 := congrArg Prod.snd h
      have h2 := congrArg Prod.snd ha
      simp at h1 h2
      omega

theorem pairLength (k : Nat) : 2*(pairs k).length = k*(k-1) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [pairsSucc,List.length_append,List.length_map,List.length_range,Nat.mul_add,ih]
    cases k with
    | zero => decide
    | succ k =>
      simp only [Nat.succ_sub_one]
      rw [show (k+1+1)*(k+1) = (k+1)*(k+1)+(k+1) by rw [Nat.add_mul, Nat.one_mul],
          show (k+1)*(k+1) = (k+1)*k+(k+1) by rw [Nat.mul_add, Nat.mul_one]]
      omega

theorem pairMore (k : Nat) (hk : k ≥ 4) : k < (pairs k).length := by
  obtain ⟨n,rfl⟩ := Nat.le.dest hk
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show 4+(n+1) = (4+n)+1 by omega,pairsSucc,List.length_append,List.length_map,List.length_range]
    omega

-- A pair of rows selects the minority bit if present, otherwise the majority.
def combine (v : Nat → α → Bool) (m : α → Bool) (p : Nat × Nat) : α → Bool :=
  fun c => if v p.1 c = m c then v p.2 c else v p.1 c

def bitInt (b : Bool) : Int := if b then 1 else 0

theorem combineTotal (k : Nat) (v : Nat → α → Bool) (m : α → Bool)
    (hm : ∀ c i j, i < k → j < k → i ≠ j → v i c ≠ m c → v j c = m c)
    (p : Nat × Nat) (hp : p ∈ pairs k) :
    ∀ c, bitInt (combine v m p c) + bitInt (m c) = bitInt (v p.1 c) + bitInt (v p.2 c) := by
  obtain ⟨i,j⟩ := p
  have h := (memPairs k i j).mp hp
  intro c
  unfold combine
  dsimp
  by_cases e : v i c = m c
  · simp [e,Int.add_comm]
  · have h2 := hm c i j (by omega) h.2 (by omega) e
    simp [e,h2]

def inPair (p : Nat × Nat) (a : Nat) : Prop := a=p.1 ∨ a=p.2

def diffPair (p q : Nat × Nat) (a : Nat) : Prop :=
  (inPair p a ∧ ¬ inPair q a) ∨ (inPair q a ∧ ¬ inPair p a)

theorem diffTwo (k : Nat) (p q : Nat × Nat) (hp : p ∈ pairs k) (hq : q ∈ pairs k) (hne : p ≠ q) :
    ∃ a b, a < k ∧ b < k ∧ a ≠ b ∧ diffPair p q a ∧ diffPair p q b := by
  rcases p with ⟨i,j⟩
  rcases q with ⟨u,v⟩
  have h1 := (memPairs k i j).mp hp
  have h2 := (memPairs k u v).mp hq
  unfold diffPair inPair
  dsimp
  by_cases h : i=u
  · have hj : j ≠ v := by intro e; exact hne (by simp [h,e])
    exact ⟨j,v,by omega,by omega,hj,by omega,by omega⟩
  · by_cases h' : j=v
    · exact ⟨i,u,by omega,by omega,h,by omega,by omega⟩
    · by_cases hlt : i<u
      · exact ⟨i,v,by omega,by omega,by omega,by omega,by omega⟩
      · exact ⟨u,j,by omega,by omega,by omega,by omega,by omega⟩

theorem atMember (k : Nat) (v : Nat → α → Bool) (m : α → Bool)
    (hm : ∀ c i j, i < k → j < k → i ≠ j → v i c ≠ m c → v j c = m c)
    (p : Nat × Nat) (hp : p ∈ pairs k) (a : Nat) (ha : inPair p a)
    (c : α) (hd : v a c ≠ m c) : combine v m p c = v a c := by
  rcases p with ⟨i,j⟩
  have h := (memPairs k i j).mp hp
  change a=i ∨ a=j at ha
  rcases ha with he | he
  · subst a
    simp [combine,hd]
  · subst a
    have he := hm c j i h.2 (by omega) (by omega) hd
    simp [combine,he]

theorem atNonmember (k : Nat) (v : Nat → α → Bool) (m : α → Bool)
    (hm : ∀ c i j, i < k → j < k → i ≠ j → v i c ≠ m c → v j c = m c)
    (p : Nat × Nat) (hp : p ∈ pairs k) (a : Nat) (ha : ¬ inPair p a) (haK : a < k)
    (c : α) (hd : v a c ≠ m c) : combine v m p c = m c := by
  rcases p with ⟨i,j⟩
  have h := (memPairs k i j).mp hp
  have h1 : a ≠ i := fun e => ha (Or.inl e)
  have h2 : a ≠ j := fun e => ha (Or.inr e)
  have e1 := hm c a i haK (by omega) h1 hd
  have e2 := hm c a j haK h.2 h2 hd
  simp [combine,e1,e2]

theorem differingRowEq (k : Nat) (v : Nat → α → Bool) (m : α → Bool)
    (hm : ∀ c i j, i < k → j < k → i ≠ j → v i c ≠ m c → v j c = m c)
    (p q : Nat × Nat) (hp : p ∈ pairs k) (hq : q ∈ pairs k) (a : Nat)
    (haK : a < k) (ha : diffPair p q a) (h : combine v m p = combine v m q) : v a = m := by
  funext c
  apply Classical.byContradiction
  intro hd
  have hc := congrFun h c
  rcases ha with ha | ha
  · rw [atMember k v m hm p hp a ha.1 c hd, atNonmember k v m hm q hq a ha.2 haK c hd] at hc
    exact hd hc
  · rw [atNonmember k v m hm p hp a ha.2 haK c hd, atMember k v m hm q hq a ha.1 c hd] at hc
    exact hd hc.symm

theorem combineInj (k : Nat) (v : Nat → α → Bool) (m : α → Bool)
    (hm : ∀ c i j, i < k → j < k → i ≠ j → v i c ≠ m c → v j c = m c)
    (hinj : ∀ i j, i < k → j < k → v i = v j → i=j)
    (p q : Nat × Nat) (hp : p ∈ pairs k) (hq : q ∈ pairs k) (h : combine v m p = combine v m q) : p=q := by
  apply Classical.byContradiction
  intro hne
  obtain ⟨a,b,ha,hb,hab,hd1,hd2⟩ := diffTwo k p q hp hq hne
  have e1 := differingRowEq k v m hm p q hp hq a ha hd1 h
  have e2 := differingRowEq k v m hm p q hp hq b hb hd2 h
  exact hab (hinj a b ha hb (e1.trans e2.symm))

-- Evaluator on all infinite bit vectors. Its additive bridge is a literal
-- pointwise identity; no assumption of finite support or bounded prefix.
theorem amplification (k : Nat) (v : Nat → α → Bool) (m : α → Bool)
    (hm : ∀ c i j, i < k → j < k → i ≠ j → v i c ≠ m c → v j c = m c)
    (hinj : ∀ i j, i < k → j < k → v i = v j → i=j)
    (E : (α → Bool) → β) (add : β → β → β)
    (hadd : ∀ a b c d : α → Bool, (∀ x, bitInt (a x)+bitInt (b x)=bitInt (c x)+bitInt (d x)) →
       add (E a) (E b) = add (E c) (E d))
    (hcancel : ∀ a b c, add a c = add b c → a=b)
    (t : β) (ht : ∀ i, i < k → E (v i)=t) (hk : k≥4)
    (F : β → List (α → Bool)) (hF : ∀ x a, a ∈ F x ↔ E a=x)
    (hbound : ∀ x, (F x).length ≤ k) : False := by
  let L := (pairs k).map (combine v m)
  have hnd : L.Nodup := by
    change List.Pairwise (fun a b : α → Bool => a ≠ b) L
    rw [List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ (pairsNodup k)
    intro p q hp hq hne he
    exact hne (combineInj k v m hm hinj p q hp hq he)
  let p0 : Nat×Nat := (0,1)
  have hp0 : p0 ∈ pairs k := (memPairs k 0 1).mpr ⟨by omega,by omega⟩
  have heq : ∀ p ∈ pairs k, E (combine v m p) = E (combine v m p0) := by
    intro p hp
    have h := (memPairs k p.1 p.2).mp hp
    have h0 := hadd (combine v m p) m (v p.1) (v p.2) (combineTotal k v m hm p hp)
    have h1 := hadd (combine v m p0) m (v 0) (v 1) (combineTotal k v m hm p0 hp0)
    rw [ht p.1 (by omega),ht p.2 h.2] at h0
    rw [ht 0 (by omega),ht 1 (by omega)] at h1
    exact hcancel _ _ _ (h0.trans h1.symm)
  have sub : L ⊆ F (E (combine v m p0)) := by
    intro a ha
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp ha
    exact (hF _ _).mpr (heq p hp)
  have hle := Nat.le_trans (hnd.length_le_of_subset sub) (hbound _)
  have len : L.length = (pairs k).length := List.length_map _
  rw [len] at hle
  exact Nat.not_lt_of_ge hle (pairMore k hk)

-- The exact chain counts at the chosen full fiber are supplied by deleting
-- one coordinate and reinserting it. Positivity supplies the zero endpoint.
theorem twoValueImpossible (k : Nat) (v : Nat → α → Bool) (hk : k≥4)
    (hinj : ∀ i j, i < k → j < k → v i = v j → i=j)
    (chains : ∀ c, ∃ N : Nat, ∃ g : Nat → Nat,
      g 0 = ((List.range k).filter (fun i => v i c)).length ∧ g N=0 ∧
      ∀ n, n<N → g n+g (n+1)=0 ∨ g n+g (n+1)=1 ∨ g n+g (n+1)=k)
    (E : (α → Bool) → β) (add : β → β → β)
    (hadd : ∀ a b c d : α → Bool, (∀ x, bitInt (a x)+bitInt (b x)=bitInt (c x)+bitInt (d x)) →
      add (E a) (E b)=add (E c) (E d))
    (hcancel : ∀ a b c, add a c=add b c → a=b)
    (t : β) (ht : ∀ i, i<k → E (v i)=t)
    (F : β → List (α → Bool)) (hF : ∀ x a, a ∈ F x ↔ E a=x) (hbound : ∀ x, (F x).length ≤ k) : False := by
  have hcount : ∀ c, ¬ middle k (((List.range k).filter (fun i => v i c)).length) := by
    intro c
    obtain ⟨N,g,h0,hz,hs⟩ := chains c
    rw [← h0]
    exact noMiddleChain k N g hz hs
  exact amplification k v (majority k v) (minority k v hk hcount) hinj E add hadd hcancel t ht hk F hF hbound

end TwoValueReview9

#print axioms TwoValueReview9.noMiddleChain
#print axioms TwoValueReview9.bitPartition
#print axioms TwoValueReview9.minority
#print axioms TwoValueReview9.memPairs
#print axioms TwoValueReview9.pairsNodup
#print axioms TwoValueReview9.pairLength
#print axioms TwoValueReview9.diffTwo
#print axioms TwoValueReview9.combineTotal
#print axioms TwoValueReview9.combineInj
#print axioms TwoValueReview9.amplification
#print axioms TwoValueReview9.twoValueImpossible
