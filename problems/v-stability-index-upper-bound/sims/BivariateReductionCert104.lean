import BivariateReduction104

/-! Exact bitset certificate for two four-generator ideals. The generic
    bitset interpretation is proved, so literal computed reductions and
    adjacent-gap predicates transfer to the same arithmetic model. -/
namespace Bivariate104

def FourGen (d a b : Nat) (x : Nat) : Prop :=
  x=0 ∨ x=a ∨ x=b ∨ x=d

def bits (d a b : Nat) : Nat → Nat
  | 0 => 1
  | k+1 =>
      let z := bits d a b k
      z ||| (z <<< a) ||| (z <<< b) ||| (z <<< d)

theorem shift_bit_iff (z a s : Nat) :
    (z <<< a).testBit s = true ↔ ∃ t, z.testBit t=true ∧ s=t+a := by
  rw [Nat.testBit_shiftLeft]
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · intro ⟨h,ht⟩
    exact ⟨s-a,ht,by omega⟩
  · rintro ⟨t,ht,he⟩
    refine ⟨by omega,?_⟩
    have hh : s-a=t := by omega
    rwa [hh]

theorem bits_member (d a b : Nat) :
    ∀ k s, (bits d a b k).testBit s=true ↔ Sums (FourGen d a b) k s := by
  intro k
  induction k with
  | zero =>
    intro s
    by_cases h : s=0
    · subst s; simp [bits,Sums,Nat.testBit_zero]
    · have hlt : 1<2^s := Nat.one_lt_pow h (by decide)
      have hh := Nat.testBit_lt_two_pow hlt
      change (1:Nat).testBit s=true ↔ s=0
      rw [hh]
      simp [h]
  | succ k ih =>
    intro s
    simp only [bits,Nat.testBit_or,Bool.or_eq_true,shift_bit_iff,ih]
    constructor
    · intro h
      rcases h with ((h|⟨t,ht,he⟩)|⟨t,ht,he⟩)|⟨t,ht,he⟩
      · exact ⟨0,s,Or.inl rfl,h,by omega⟩
      · exact ⟨a,t,Or.inr (Or.inl rfl),ht,he⟩
      · exact ⟨b,t,Or.inr (Or.inr (Or.inl rfl)),ht,he⟩
      · exact ⟨d,t,Or.inr (Or.inr (Or.inr rfl)),ht,he⟩
    · rintro ⟨x,t,hx,ht,rfl⟩
      rcases hx with h|h|h|h
      · subst x
        exact Or.inl (Or.inl (Or.inl (by simpa using ht)))
      · subst x
        exact Or.inl (Or.inl (Or.inr ⟨t,ht,rfl⟩))
      · subst x
        exact Or.inl (Or.inr ⟨t,ht,rfl⟩)
      · subst x
        exact Or.inr ⟨t,ht,rfl⟩

theorem bits_reduce_iff (d a b R : Nat) :
    Reduce (FourGen d a b) d R ↔
      bits d a b (R+1) = bits d a b R ||| (bits d a b R <<< d) := by
  constructor
  · intro hR
    apply Nat.eq_of_testBit_eq
    intro s
    apply Bool.eq_iff_iff.2
    rw [Nat.testBit_or,Bool.or_eq_true,shift_bit_iff,bits_member,bits_member]
    simp only [bits_member]
    constructor
    · exact hR s
    · intro h
      rcases h with hs|⟨t,ht,rfl⟩
      · simpa using append hs (show FourGen d a b 0 from Or.inl rfl)
      · exact append ht (Or.inr (Or.inr (Or.inr rfl)))
  · intro h s hs
    have ht := (bits_member d a b (R+1) s).2 hs
    rw [h,Nat.testBit_or,Bool.or_eq_true,shift_bit_iff] at ht
    simpa only [bits_member] using ht

-- A mask with its j-th bit set exactly when some internal position
-- j+1,...,j+n is present.
def interiorMask (z : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => interiorMask z n ||| (z >>> (n+1))

theorem interior_iff (z j : Nat) :
    ∀ n, (interiorMask z n).testBit j=true ↔
      ∃ i, 1≤i ∧ i≤n ∧ z.testBit (j+i)=true := by
  intro n
  induction n with
  | zero =>
    simp [interiorMask,Nat.zero_testBit]
    omega
  | succ n ih =>
    rw [interiorMask,Nat.testBit_or,Bool.or_eq_true,ih,Nat.testBit_shiftRight]
    constructor
    · intro h
      rcases h with ⟨i,hi,hin,hbit⟩|hbit
      · exact ⟨i,hi,by omega,hbit⟩
      · exact ⟨n+1,by omega,by omega,by simpa [Nat.add_comm] using hbit⟩
    · rintro ⟨i,hi,hin,hbit⟩
      by_cases h : i≤n
      · exact Or.inl ⟨i,hi,h,hbit⟩
      · have he : i=n+1 := by omega
        subst i
        exact Or.inr (by simpa [Nat.add_comm] using hbit)

def gapStarts (z h : Nat) : Nat :=
  let endpoints := z &&& (z >>> h)
  endpoints ^^^ (endpoints &&& interiorMask z (h-1))

private theorem xor_clear (x y : Bool) :
    (x ^^ (x && y)) = true ↔ x=true ∧ y=false := by
  cases x <;> cases y <;> decide

theorem gap_start_iff (z h j : Nat) (hh : 1≤h) :
    (gapStarts z h).testBit j=true ↔
      z.testBit j=true ∧ z.testBit (j+h)=true ∧
        ∀ i, 1≤i → i<h → z.testBit (j+i)=false := by
  simp only [gapStarts,Nat.testBit_xor,Nat.testBit_and,Nat.testBit_shiftRight,
    xor_clear,Bool.and_eq_true]
  rw [Bool.eq_false_iff]
  constructor
  · rintro ⟨⟨ha,hb⟩,hn⟩
    refine ⟨ha,by simpa [Nat.add_comm] using hb,?_⟩
    intro i hi hin
    apply Bool.eq_false_iff.2
    intro hbit
    apply hn
    exact (interior_iff z j (h-1)).2 ⟨i,hi,by omega,hbit⟩
  · rintro ⟨ha,hb,hn⟩
    refine ⟨⟨ha,by simpa [Nat.add_comm] using hb⟩,?_⟩
    intro htrue
    obtain ⟨i,hi,hin,hbit⟩ := (interior_iff z j (h-1)).1 htrue
    have hh' := hn i hi (by omega)
    rw [hh'] at hbit
    contradiction

theorem nonzero_iff_bit (z : Nat) :
    z≠0 ↔ ∃ j, z.testBit j=true := by
  constructor
  · intro hn
    classical
    by_cases hx : ∃ j, z.testBit j=true
    · exact hx
    · exfalso
      apply hn
      apply Nat.eq_of_testBit_eq
      intro j
      rw [Nat.zero_testBit]
      exact Bool.eq_false_iff.2 (fun h => hx ⟨j,h⟩)
  · rintro ⟨j,hj⟩ rfl
    simp at hj

theorem gap_mask_iff_adjacent (d a b k h : Nat) (hh : 1≤h) :
    gapStarts (bits d a b k) h≠0 ↔
      ∃ u v, Adjacent (FourGen d a b) k u v ∧ v-u=h := by
  rw [nonzero_iff_bit]
  constructor
  · rintro ⟨j,hj⟩
    rcases (gap_start_iff _ _ _ hh).1 hj with ⟨ha,hb,hno⟩
    refine ⟨j,j+h,⟨(bits_member ..).1 ha,(bits_member ..).1 hb,by omega,?_⟩,by omega⟩
    intro c hjc hch hc
    have hi : 1≤c-j := by omega
    have hin : c-j<h := by omega
    have hfalse := hno (c-j) hi hin
    have he : j+(c-j)=c := by omega
    rw [he] at hfalse
    have htrue := (bits_member d a b k c).2 hc
    rw [hfalse] at htrue
    contradiction
  · rintro ⟨u,v,hab,hgap⟩
    have hv : v=u+h := by have := hab.2.2.1; omega
    refine ⟨u,(gap_start_iff _ _ _ hh).2 ⟨(bits_member ..).2 hab.1,?_,?_⟩⟩
    · rw [← hv]
      exact (bits_member ..).2 hab.2.1
    · intro i hi hin
      apply Bool.eq_false_iff.2
      intro hbit
      exact hab.2.2.2 (u+i) (by omega) (by omega) ((bits_member ..).1 hbit)

theorem gap_mask_iff_defect (d a b k E : Nat) (ha : a≤d) (hb : b≤d) :
    gapStarts (bits d a b k) (E+1)≠0 ↔
      Defect (FourGen d a b) d k E := by
  have hG : ∀ t, FourGen d a b t → t≤d := by
    intro t ht
    rcases ht with h|h|h|h <;> omega
  rw [gap_mask_iff_adjacent _ _ _ _ _ (by omega)]
  constructor
  · rintro ⟨u,v,hab,hE⟩
    have hlt := hab.2.2.1
    have hbnd := upper hG k v hab.2.1
    have h1 : v-1+1=v := by omega
    have h2 : k*d-u-1+1=k*d-u := by omega
    refine ⟨v-1,k*d-u-1,(socle_iff_adjacent hG).2 ⟨u,v,hab,h1,h2⟩,?_⟩
    have hh := adjacent_degree hG hab h1 h2
    omega
  · rintro ⟨u,v,hs,hE⟩
    rcases (socle_iff_adjacent hG).1 hs with ⟨a',b',hab,hu,hv⟩
    have hdeg := adjacent_degree hG hab hu hv
    exact ⟨a',b',hab,by omega⟩

-- Exact early and late disappearance certificates. The finite reductions
-- are kernel decisions, not native_decide or unverified computed oracles.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem early_reduction_exact :
    ¬ Reduce (FourGen 4 1 3) 4 1 ∧ Reduce (FourGen 4 1 3) 4 2 := by
  rw [bits_reduce_iff,bits_reduce_iff]
  decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem early_defect_disappears :
    Defect (FourGen 4 1 3) 4 1 1 ∧ ¬ Defect (FourGen 4 1 3) 4 2 1 := by
  rw [← gap_mask_iff_defect 4 1 3 1 1 (by decide) (by decide),
      ← gap_mask_iff_defect 4 1 3 2 1 (by decide) (by decide)]
  decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem late_reduction_exact :
    ¬ Reduce (FourGen 46 9 31) 46 12 ∧ Reduce (FourGen 46 9 31) 46 13 := by
  rw [bits_reduce_iff,bits_reduce_iff]
  decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem late_defect_disappears :
    Defect (FourGen 46 9 31) 46 13 1 ∧ ¬ Defect (FourGen 46 9 31) 46 14 1 := by
  rw [← gap_mask_iff_defect 46 9 31 13 1 (by decide) (by decide),
      ← gap_mask_iff_defect 46 9 31 14 1 (by decide) (by decide)]
  decide

#print axioms bits_member
#print axioms bits_reduce_iff
#print axioms gap_mask_iff_adjacent
#print axioms gap_mask_iff_defect
#print axioms early_reduction_exact
#print axioms early_defect_disappears
#print axioms late_reduction_exact
#print axioms late_defect_disappears


theorem four_bound {d a b k E : Nat} (ha : a≤d) (hb : b≤d)
    (hD : 0<d) (h : Defect (FourGen d a b) d k E) : E<d := by
  have hG : ∀ t, FourGen d a b t → t≤d := by
    intro t ht
    rcases ht with h|h|h|h <;> omega
  rcases (defect_iff_block (show FourGen d a b 0 from Or.inl rfl)
    (show FourGen d a b d from Or.inr (Or.inr (Or.inr rfl))) hG hD).1 h with
    ⟨j,u,v,hj,hblock,hE⟩
  have hv := hblock.2.1.1
  omega

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem early_gap_table :
    (∀ e : Fin 4, (gapStarts (bits 4 1 3 1) (e.val+1)≠0 ↔
      e.val=0 ∨ e.val=1)) ∧
    (∀ j : Fin 2, ∀ e : Fin 4,
      (gapStarts (bits 4 1 3 (2+j.val)) (e.val+1)≠0 ↔ e.val=0)) := by
  decide

theorem early_all_defects :
    (∀ E, Defect (FourGen 4 1 3) 4 1 E ↔ E=0 ∨ E=1) ∧
    (∀ k E, 2≤k → (Defect (FourGen 4 1 3) 4 k E ↔ E=0)) := by
  have h0 : FourGen 4 1 3 0 := Or.inl rfl
  have hd : FourGen 4 1 3 4 := Or.inr (Or.inr (Or.inr rfl))
  have hG : ∀ t, FourGen 4 1 3 t → t≤4 := by
    intro t ht
    rcases ht with h|h|h|h <;> omega
  have hR := early_reduction_exact.2
  constructor
  · intro E
    by_cases h : E<4
    · exact (gap_mask_iff_defect 4 1 3 1 E (by decide) (by decide)).symm.trans
        (early_gap_table.1 ⟨E,h⟩)
    · constructor
      · intro hh
        have := four_bound (by decide : 1≤4) (by decide : 3≤4) (by decide : 0<4) hh
        omega
      · omega
  · intro k E hk
    by_cases h : E<4
    · by_cases hk' : k<4
      · have he : k=2+(k-2) := by omega
        rw [he]
        exact (gap_mask_iff_defect 4 1 3 _ E (by decide) (by decide)).symm.trans
          (early_gap_table.2 ⟨k-2,by omega⟩ ⟨E,h⟩)
      · have he : k=2+(k-2) := by omega
        rw [he]
        have hstable := all_defects_stabilize h0 hd hG (by decide : 0<4)
          (by decide : 1≤2) hR (by omega : 2-1≤k-2) (E:=E)
        exact hstable.trans
          ((gap_mask_iff_defect 4 1 3 3 E (by decide) (by decide)).symm.trans
            (early_gap_table.2 ⟨1,by decide⟩ ⟨E,h⟩))
    · constructor
      · intro hh
        have := four_bound (by decide : 1≤4) (by decide : 3≤4) (by decide : 0<4) hh
        omega
      · omega

def LateSet (E : Nat) : Prop :=
  E=0 ∨ E=2 ∨ E=3 ∨ E=4 ∨ E=5 ∨ E=6 ∨ E=7 ∨ E=8 ∨ E=14

instance (E : Nat) : Decidable (LateSet E) := by unfold LateSet; infer_instance

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem late_gap_table :
    (∀ e : Fin 46, (gapStarts (bits 46 9 31 13) (e.val+1)≠0 ↔
      LateSet e.val ∨ e.val=1)) ∧
    (∀ j : Fin 12, ∀ e : Fin 46,
      (gapStarts (bits 46 9 31 (14+j.val)) (e.val+1)≠0 ↔ LateSet e.val)) := by
  decide

theorem late_all_defects :
    (∀ E, Defect (FourGen 46 9 31) 46 13 E ↔ LateSet E ∨ E=1) ∧
    (∀ k E, 14≤k → (Defect (FourGen 46 9 31) 46 k E ↔ LateSet E)) := by
  have h0 : FourGen 46 9 31 0 := Or.inl rfl
  have hd : FourGen 46 9 31 46 := Or.inr (Or.inr (Or.inr rfl))
  have hG : ∀ t, FourGen 46 9 31 t → t≤46 := by
    intro t ht
    rcases ht with h|h|h|h <;> omega
  have hR := late_reduction_exact.2
  constructor
  · intro E
    by_cases h : E<46
    · exact (gap_mask_iff_defect 46 9 31 13 E (by decide) (by decide)).symm.trans
        (late_gap_table.1 ⟨E,h⟩)
    · constructor
      · intro hh
        have := four_bound (by decide : 9≤46) (by decide : 31≤46) (by decide : 0<46) hh
        omega
      · intro hh
        unfold LateSet at hh
        omega
  · intro k E hk
    by_cases h : E<46
    · by_cases hk' : k<26
      · have he : k=14+(k-14) := by omega
        rw [he]
        exact (gap_mask_iff_defect 46 9 31 _ E (by decide) (by decide)).symm.trans
          (late_gap_table.2 ⟨k-14,by omega⟩ ⟨E,h⟩)
      · have he : k=13+(k-13) := by omega
        rw [he]
        have hstable := all_defects_stabilize h0 hd hG (by decide : 0<46)
          (by decide : 1≤13) hR (by omega : 13-1≤k-13) (E:=E)
        exact hstable.trans
          ((gap_mask_iff_defect 46 9 31 25 E (by decide) (by decide)).symm.trans
            (late_gap_table.2 ⟨11,by decide⟩ ⟨E,h⟩))
    · constructor
      · intro hh
        have := four_bound (by decide : 9≤46) (by decide : 31≤46) (by decide : 0<46) hh
        omega
      · intro hh
        unfold LateSet at hh
        omega

#print axioms early_all_defects
#print axioms late_gap_table
#print axioms late_all_defects

end Bivariate104
