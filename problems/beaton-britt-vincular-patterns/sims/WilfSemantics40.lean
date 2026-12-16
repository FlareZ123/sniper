import Std

/-! Literal adjacent-index definitions and exact insertion semantics, for
arbitrary finite initial segments of natural-valued functions. These are
zero-based ranks and indices. The tree-state block/count bridge is analytic. -/
namespace WilfSemantics40
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def OccA (n : Nat) (p : Nat → Nat) : Prop :=
  ∃ i j k : Nat, i+1<j ∧ j<k ∧ k<n ∧ p i<p j ∧ p j<p k ∧ p k<p (i+1)

def OccB (n : Nat) (p : Nat → Nat) : Prop :=
  ∃ i j k : Nat, i<j ∧ j+1<k ∧ k<n ∧ p j<p i ∧ p i<p k ∧ p k<p (j+1)

def Inactive (n : Nat) (p : Nat→Nat) (i : Nat) : Prop :=
  ∃ j k : Nat, i<j ∧ j<k ∧ k<n ∧ p j<p k ∧ p k<p i

def Active (n : Nat) (p : Nat→Nat) (i : Nat) : Prop := ¬ Inactive n p i

def LegalA (n : Nat) (p : Nat→Nat) (q : Nat) : Prop := q=n ∨ q<n ∧ Active n p q

def liftI (q i : Nat) : Nat := if i<q then i else i+1

def dropI (q i : Nat) : Nat := if i<q then i else i-1

def minIns (p : Nat→Nat) (q i : Nat) : Nat := if i=q then 0 else p (dropI q i)+1

theorem lift_ne (q i : Nat) : liftI q i ≠ q := by unfold liftI; split <;> omega

theorem lift_lt (q i j : Nat) : liftI q i < liftI q j ↔ i<j := by unfold liftI; split <;> split <;> omega

theorem lift_le (q i j : Nat) : liftI q i ≤ liftI q j ↔ i≤j := by unfold liftI; split <;> split <;> omega

theorem lift_q (q i : Nat) : liftI q i < q ↔ i<q := by unfold liftI; split <;> omega

theorem lift_after (q i : Nat) : q<liftI q i ↔ q≤i := by unfold liftI; split <;> omega

theorem lift_bound (q n i : Nat) (hq : q≤n) : liftI q i<n+1 ↔ i<n := by unfold liftI; split <;> omega

theorem lift_adj (q i : Nat) (h : q≠i+1) : liftI q (i+1)=liftI q i+1 := by unfold liftI; split <;> split <;> omega

theorem drop_lift (q i : Nat) : dropI q (liftI q i)=i := by unfold dropI liftI; split <;> (try split) <;> omega

theorem lift_drop (q i : Nat) (h : i≠q) : liftI q (dropI q i)=i := by unfold dropI liftI; split <;> (try split) <;> omega

theorem drop_lt (q i j : Nat) (hi : i≠q) (hj : j≠q) : dropI q i < dropI q j ↔ i<j := by
  have h := lift_lt q (dropI q i) (dropI q j)
  rw [lift_drop q i hi, lift_drop q j hj] at h
  exact h.symm

theorem drop_adj (q i : Nat) (hi : i≠q) (hj : i+1≠q) : dropI q (i+1)=dropI q i+1 := by unfold dropI; split <;> split <;> omega

theorem drop_bound (q n i : Nat) (hq : q≤n) (hi : i≠q) : dropI q i<n ↔ i<n+1 := by
  have h := lift_bound q n (dropI q i) hq
  rw [lift_drop q i hi] at h
  exact h.symm

theorem min_at (p : Nat→Nat) (q : Nat) : minIns p q q=0 := by simp [minIns]

theorem min_lift (p : Nat→Nat) (q i : Nat) : minIns p q (liftI q i)=p i+1 := by simp [minIns,lift_ne,drop_lift]

theorem min_nonmin (p : Nat→Nat) (q i : Nat) (h : i≠q) : minIns p q i=p (dropI q i)+1 := by simp [minIns,h]

theorem lift_succ_q (q : Nat) : liftI q q=q+1 := by simp [liftI]

theorem parent_occA (n : Nat) (p : Nat→Nat) (q : Nat) (hq : q≤n) :
    OccA n p → OccA (n+1) (minIns p q) := by
  rintro ⟨i,j,k,hij,hjk,hk,h1,h2,h3⟩
  by_cases h : q=i+1
  · refine ⟨q,liftI q j,liftI q k,?_,(lift_lt q j k).2 hjk,(lift_bound q n k hq).2 hk,?_,?_,?_⟩
    · have hlt : liftI q q < liftI q j := (lift_lt q q j).2 (by omega)
      rw [lift_succ_q] at hlt; exact hlt
    · rw [min_at,min_lift]; omega
    · rw [min_lift,min_lift]; omega
    · rw [←lift_succ_q,min_lift,min_lift,h]; omega
  · refine ⟨liftI q i,liftI q j,liftI q k,?_,(lift_lt q j k).2 hjk,(lift_bound q n k hq).2 hk,?_,?_,?_⟩
    · rw [←lift_adj q i h]; exact (lift_lt q (i+1) j).2 hij
    · rw [min_lift,min_lift]; omega
    · rw [min_lift,min_lift]; omega
    · rw [←lift_adj q i h,min_lift,min_lift]; omega

theorem inactive_creates_occA (n : Nat) (p : Nat→Nat) (q : Nat) (hq : q≤n) (h : Inactive n p q) :
    OccA (n+1) (minIns p q) := by
  rcases h with ⟨j,k,hj,hjk,hk,h1,h2⟩
  refine ⟨q,liftI q j,liftI q k,?_,(lift_lt q j k).2 hjk,(lift_bound q n k hq).2 hk,?_,?_,?_⟩
  · rw [←lift_succ_q]; exact (lift_lt q q j).2 hj
  · rw [min_at,min_lift]; omega
  · rw [min_lift,min_lift]; omega
  · rw [←lift_succ_q,min_lift,min_lift]; omega

theorem child_occA (n : Nat) (p : Nat→Nat) (q : Nat) (hq : q≤n) :
    OccA (n+1) (minIns p q) → OccA n p ∨ Inactive n p q := by
  rintro ⟨i,j,k,hij,hjk,hk,h1,h2,h3⟩
  have hj : j≠q := by intro h; rw [h,min_at] at h1; omega
  have hkq : k≠q := by intro h; rw [h,min_at] at h2; omega
  have hi1 : i+1≠q := by intro h; rw [h,min_at] at h3; omega
  by_cases hi : i=q
  · right
    refine ⟨dropI q j,dropI q k,?_,(drop_lt q j k hj hkq).2 hjk,(drop_bound q n k hq hkq).2 hk,?_,?_⟩
    · have h : q+1<j := by omega
      have hh := (drop_lt q (q+1) j (by omega) hj).2 h
      rw [←lift_succ_q,drop_lift] at hh
      exact hh
    · rw [min_nonmin p q j hj,min_nonmin p q k hkq] at h2; omega
    · rw [hi,←lift_succ_q,min_lift,min_nonmin p q k hkq] at h3; omega
  · left
    refine ⟨dropI q i,dropI q j,dropI q k,?_,(drop_lt q j k hj hkq).2 hjk,(drop_bound q n k hq hkq).2 hk,?_,?_,?_⟩
    · rw [←drop_adj q i hi hi1]; exact (drop_lt q (i+1) j hi1 hj).2 hij
    · rw [min_nonmin p q i hi,min_nonmin p q j hj] at h1; omega
    · rw [min_nonmin p q j hj,min_nonmin p q k hkq] at h2; omega
    · rw [←drop_adj q i hi hi1,min_nonmin p q k hkq,min_nonmin p q (i+1) hi1] at *; omega

theorem min_insert_iff (n : Nat) (p : Nat→Nat) (q : Nat) (hq : q≤n) :
    ¬ OccA (n+1) (minIns p q) ↔ ¬OccA n p ∧ LegalA n p q := by
  constructor
  · intro h
    refine ⟨fun ho => h (parent_occA n p q hq ho),?_⟩
    by_cases hqn : q=n
    · exact Or.inl hqn
    · exact Or.inr ⟨by omega,fun hi => h (inactive_creates_occA n p q hq hi)⟩
  · rintro ⟨ha,hq'⟩ ho
    rcases child_occA n p q hq ho with h | h
    · exact ha h
    · rcases hq' with he | ⟨_,hg⟩
      · rcases h with ⟨j,k,hj,hjk,hk,_,_⟩; omega
      · exact hg h

-- Exact activity update for every old entry, whether or not its word avoids A.
theorem active_update (n : Nat) (p : Nat→Nat) (q i : Nat) (hq : q≤n) (hi : i<n) :
    Active (n+1) (minIns p q) (liftI q i) ↔
    Active n p i ∧ (i<q → ∀ j, q≤j → j<n → p i≤p j) := by
  constructor
  · intro h
    constructor
    · rintro ⟨j,k,hij,hjk,hk,h1,h2⟩
      apply h
      refine ⟨liftI q j,liftI q k,(lift_lt q i j).2 hij,(lift_lt q j k).2 hjk,(lift_bound q n k hq).2 hk,?_,?_⟩
      · rw [min_lift,min_lift]; omega
      · rw [min_lift,min_lift]; omega
    · intro hiq j hqj hj
      apply Nat.le_of_not_gt
      intro hb
      apply h
      refine ⟨q,liftI q j,(lift_q q i).2 hiq,(lift_after q j).2 hqj,(lift_bound q n j hq).2 hj,?_,?_⟩
      · rw [min_at,min_lift]; omega
      · rw [min_lift,min_lift]; omega
  · rintro ⟨ha,hcut⟩ ⟨j,k,hij,hjk,hk,h1,h2⟩
    have hkq : k≠q := by intro h; rw [h,min_at] at h1; omega
    by_cases hjq : j=q
    · have hiq : i<q := (lift_q q i).1 (by omega)
      have hqk : q≤dropI q k := by
        apply (lift_after q (dropI q k)).1
        rw [lift_drop q k hkq]; omega
      have hk' : dropI q k<n := (drop_bound q n k hq hkq).2 hk
      have hle := hcut hiq (dropI q k) hqk hk'
      rw [min_nonmin p q k hkq,min_lift] at h2; omega
    · apply ha
      refine ⟨dropI q j,dropI q k,?_,(drop_lt q j k hjq hkq).2 hjk,(drop_bound q n k hq hkq).2 hk,?_,?_⟩
      · have ht := (drop_lt q (liftI q i) j (lift_ne q i) hjq).2 hij
        rw [drop_lift] at ht; exact ht
      · rw [min_nonmin p q j hjq,min_nonmin p q k hkq] at h1; omega
      · rw [min_nonmin p q k hkq,min_lift] at h2; omega

theorem inserted_min_active (n : Nat) (p : Nat→Nat) (q : Nat) : Active (n+1) (minIns p q) q := by
  rintro ⟨j,k,_,_,_,_,h⟩; rw [min_at] at h; omega

theorem active_avoids312 (n : Nat) (p : Nat→Nat) (i j k : Nat) (h : Active n p i)
    (hij : i<j) (hjk : j<k) (hk : k<n) : ¬ (p j<p k ∧ p k<p i) := by
  rintro ⟨h1,h2⟩; exact h ⟨j,k,hij,hjk,hk,h1,h2⟩

theorem suffix_min_active (n : Nat) (p : Nat→Nat) (i : Nat)
    (h : ∀ j, i<j → j<n → p i≤p j) : Active n p i := by
  rintro ⟨j,k,hij,hjk,hk,h1,h2⟩
  have := h k (by omega) hk; omega

-- Plane-pattern append semantics.
def shiftV (q x : Nat) : Nat := if x<q then x else x+1

def appIns (n : Nat) (p : Nat→Nat) (q i : Nat) : Nat := if i=n then q else shiftV q (p i)

def Forbidden (n : Nat) (p : Nat→Nat) (q : Nat) : Prop :=
  ∃ i j : Nat, i<j ∧ j+1<n ∧ p j<p i ∧ p i<q ∧ q≤p (j+1)

theorem shift_lt (q x y : Nat) : shiftV q x < shiftV q y ↔ x<y := by unfold shiftV; split <;> split <;> omega

theorem shift_lt_rank (q x : Nat) : shiftV q x<q ↔ x<q := by unfold shiftV; split <;> omega

theorem rank_lt_shift (q x : Nat) : q<shiftV q x ↔ q≤x := by unfold shiftV; split <;> omega

theorem app_old (n : Nat) (p : Nat→Nat) (q i : Nat) (hi : i<n) : appIns n p q i=shiftV q (p i) := by simp [appIns,show i≠n by omega]

theorem app_last (n : Nat) (p : Nat→Nat) (q : Nat) : appIns n p q n=q := by simp [appIns]

theorem app_insert_iff (n : Nat) (p : Nat→Nat) (q : Nat) :
    ¬OccB (n+1) (appIns n p q) ↔ ¬OccB n p ∧ ¬Forbidden n p q := by
  constructor
  · intro h; constructor
    · rintro ⟨i,j,k,hij,hjk,hk,h1,h2,h3⟩
      apply h
      refine ⟨i,j,k,hij,hjk,by omega,?_,?_,?_⟩
      · rw [app_old n p q j (by omega),app_old n p q i (by omega)]; exact (shift_lt q _ _).2 h1
      · rw [app_old n p q i (by omega),app_old n p q k hk]; exact (shift_lt q _ _).2 h2
      · rw [app_old n p q k hk,app_old n p q (j+1) (by omega)]; exact (shift_lt q _ _).2 h3
    · rintro ⟨i,j,hij,hj,h1,h2,h3⟩
      apply h
      refine ⟨i,j,n,hij,hj,by omega,?_,?_,?_⟩
      · rw [app_old n p q j (by omega),app_old n p q i (by omega)]; exact (shift_lt q _ _).2 h1
      · rw [app_old n p q i (by omega),app_last]; exact (shift_lt_rank q _).2 h2
      · rw [app_last,app_old n p q (j+1) hj]; exact (rank_lt_shift q _).2 h3
  · rintro ⟨ha,hf⟩ ⟨i,j,k,hij,hjk,hk,h1,h2,h3⟩
    rw [app_old n p q j (by omega),app_old n p q i (by omega)] at h1
    by_cases he : k=n
    · apply hf
      rw [he,app_last,app_old n p q i (by omega)] at h2
      rw [he,app_last,app_old n p q (j+1) (by omega)] at h3
      exact ⟨i,j,hij,by omega,(shift_lt q _ _).1 h1,(shift_lt_rank q _).1 h2,(rank_lt_shift q _).1 h3⟩
    · apply ha
      rw [app_old n p q i (by omega),app_old n p q k (by omega)] at h2
      rw [app_old n p q k (by omega),app_old n p q (j+1) (by omega)] at h3
      exact ⟨i,j,k,hij,hjk,by omega,(shift_lt q _ _).1 h1,(shift_lt q _ _).1 h2,(shift_lt q _ _).1 h3⟩

def PermSpec (n : Nat) (p : Nat→Nat) : Prop :=
  (∀ i, i<n → p i<n) ∧
  (∀ i j, i<n → j<n → p i=p j → i=j) ∧
  (∀ x, x<n → ∃ i, i<n ∧ p i=x)

theorem rank_zero_active (n : Nat) (p : Nat→Nat) : ¬Forbidden n p 0 := by
  rintro ⟨i,j,_,_,_,h,_⟩; omega

theorem rank_one_active (n : Nat) (p : Nat→Nat) : ¬Forbidden n p 1 := by
  rintro ⟨i,j,_,_,h1,h2,_⟩; omega

theorem last_plus_one_active (n : Nat) (p : Nat→Nat) (hn : 0<n) (hp : PermSpec n p) (ha : ¬OccB n p) :
    ¬Forbidden n p (p (n-1)+1) := by
  rintro ⟨i,j,hij,hj,h1,h2,h3⟩
  have hne : p i≠p (n-1) := by
    intro h; have := hp.2.1 i (n-1) (by omega) (by omega) h; omega
  have hne2 : j+1≠n-1 := by intro h; rw [h] at h3; omega
  exact ha ⟨i,j,n-1,hij,by omega,by omega,h1,by omega,by omega⟩

-- Collapse the two split gaps back to their unique old gap.
def oldGap (q r : Nat) : Nat := if r≤q then r else r-1

theorem interval_shift (q r x z : Nat) (_h : ¬(x<q ∧ q≤z)) :
    (shiftV q x<r ∧ r≤shiftV q z) ↔ (x<oldGap q r ∧ oldGap q r≤z) := by
  unfold shiftV oldGap
  split <;> split <;> split <;> omega

-- Exact update of inactive appending gaps, including the new ascent interval.
theorem forbidden_update (n : Nat) (p : Nat→Nat) (q r : Nat) (hn : 0<n) (hq : q≤n)
    (hp : PermSpec n p) (hactive : ¬Forbidden n p q) :
    Forbidden (n+1) (appIns n p q) r ↔
    Forbidden n p (oldGap q r) ∨ (p (n-1)+2≤r ∧ r≤q) := by
  constructor
  · rintro ⟨i,j,hij,hj,h1,h2,h3⟩
    by_cases he : j+1<n
    · left
      rw [app_old n p q i (by omega),app_old n p q j (by omega)] at h1
      rw [app_old n p q i (by omega)] at h2
      rw [app_old n p q (j+1) he] at h3
      have hh := (shift_lt q _ _).1 h1
      have hno : ¬(p i<q ∧ q≤p (j+1)) := fun h => hactive ⟨i,j,hij,he,hh,h.1,h.2⟩
      have hb := (interval_shift q r (p i) (p (j+1)) hno).1 ⟨h2,h3⟩
      exact ⟨i,j,hij,he,hh,hb.1,hb.2⟩
    · right
      have hj' : j=n-1 := by omega
      rw [app_old n p q i (by omega),app_old n p q j (by omega)] at h1
      rw [app_old n p q i (by omega)] at h2
      rw [show j+1=n by omega,app_last] at h3
      have hh := (shift_lt q _ _).1 h1
      have hx : p i<q := (shift_lt_rank q _).1 (by omega : shiftV q (p i)<q)
      rw [hj'] at hh
      unfold shiftV at h2; split at h2 <;> omega
  · rintro (⟨i,j,hij,hj,h1,h2,h3⟩ | ⟨hs,hr⟩)
    · have hno : ¬(p i<q ∧ q≤p (j+1)) := fun h => hactive ⟨i,j,hij,hj,h1,h.1,h.2⟩
      have hb := (interval_shift q r (p i) (p (j+1)) hno).2 ⟨h2,h3⟩
      refine ⟨i,j,hij,by omega,?_,?_,?_⟩
      · rw [app_old n p q j (by omega),app_old n p q i (by omega)]; exact (shift_lt q _ _).2 h1
      · rw [app_old n p q i (by omega)]; exact hb.1
      · rw [app_old n p q (j+1) hj]; exact hb.2
    · have hs' : p (n-1)+1<n := by omega
      rcases hp.2.2 (p (n-1)+1) hs' with ⟨i,hi,hei⟩
      have hin : i<n-1 := by
        by_cases h : i<n-1
        · exact h
        · have he : i=n-1 := by omega
          rw [he] at hei; omega
      refine ⟨i,n-1,hin,by omega,?_,?_,?_⟩
      · rw [app_old n p q (n-1) (by omega),app_old n p q i hi]
        exact (shift_lt q _ _).2 (by omega)
      · rw [app_old n p q i hi,hei]; unfold shiftV; split <;> omega
      · rw [show n-1+1=n by omega,app_last]; exact hr

#print axioms min_insert_iff
#print axioms active_update
#print axioms inserted_min_active
#print axioms active_avoids312
#print axioms suffix_min_active
#print axioms app_insert_iff
#print axioms last_plus_one_active
#print axioms forbidden_update
end WilfSemantics40
