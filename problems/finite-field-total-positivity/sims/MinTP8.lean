import Std

namespace MinTP8

def GoodPow (b t : Nat) : Prop := (∃ e : Nat, b=2^e) ∧ t≤b ∧ ∀ q : Nat, (∃ e : Nat, q=2^e) → t≤q → b≤q

theorem pow_pos (e : Nat) : 0<2^e := Nat.pow_pos (by decide)

theorem least_pow_lt_twice (b t : Nat) (ht : 0<t) (h : GoodPow b t) : b<2*t := by
  obtain ⟨⟨e,rfl⟩,htb,hmin⟩ := h
  cases e with
  | zero => simp at *; omega
  | succ e =>
    rw [Nat.pow_succ]
    have he : ¬ t≤2^e := by
      intro he
      have hm := hmin (2^e) ⟨e,rfl⟩ he
      have hpos := pow_pos e
      rw [Nat.pow_succ] at hm
      omega
    omega

-- The elementary two-row normalization bound comes from the exact
-- positive-positive intersection size (q-4-eps)/4, for eps = chi(-1).
theorem odd_intersection_bound (q M C : Nat) (eps : Int)
    (hM : 2≤M) (he : eps=1 ∨ eps= -1)
    (hC : 4*(C : Int)=(q : Int)-4-eps) (hinj : M-1≤C) : 4*M-1≤q := by
  rcases he with he | he <;> omega

theorem odd_not_min (q r M B : Nat) (hr : 2≤r) (hM : r≤M)
    (hodd : 4*M-1≤q) (hB : GoodPow B (r+M-1)) : B<q := by
  have h := least_pow_lt_twice B (r+M-1) (by omega) hB
  omega

theorem mds_nonexception (r M q : Nat) (hr : 4≤r) (hM : r≤M)
    (h : r+M≤if r=3 ∨ r=q-1 then q+2 else q+1) : r+M-1≤q := by
  by_cases hEx : r=3 ∨ r=q-1
  · rw [if_pos hEx] at h
    rcases hEx with h3 | hq <;> omega
  · rw [if_neg hEx] at h
    omega

-- This is the exact universal minimality theorem for an actual feasibility
-- predicate. The analytic field/arc bridges are explicit hypotheses.
theorem minimum (r M : Nat) (hr : 2≤r) (hM : r≤M)
    (F : Nat → Prop) (b B : Nat)
    (hb : GoodPow b (if r≤3 then M+1 else r+M-1))
    (hB : GoodPow B (r+M-1))
    (ratio : ∀ q, F q → M+1≤q)
    (field : ∀ q, F q → (∃ e : Nat, q=2^e) ∨ 4*M-1≤q)
    (mds : ∀ q, F q → (∃ e : Nat, q=2^e) → 4≤r →
      r+M≤if r=3 ∨ r=q-1 then q+2 else q+1)
    (construct : F b) : F b ∧ ∀ q, F q → b≤q := by
  refine ⟨construct,?_⟩
  have hbB : b≤B := by
    apply hb.2.2 B hB.1
    have hge := hB.2.1
    split <;> omega
  intro q hq
  rcases field q hq with he | ho
  · apply hb.2.2 q he
    by_cases hsmall : r≤3
    · simp [hsmall, ratio q hq]
    · simp only [if_neg hsmall]
      exact mds_nonexception r M q (by omega) hM (mds q hq he (by omega))
  · have hlt := odd_not_min q r M B hr hM ho hB
    omega

-- Explicit exponent-power rounding bounds give linear growth in both dimensions.
theorem growth (r M b : Nat) (hr : 2≤r) (hM : r≤M)
    (hb : GoodPow b (if r≤3 then M+1 else r+M-1)) :
    M+1≤b ∧ b<2*(r+M-1) := by
  have h := least_pow_lt_twice b (if r≤3 then M+1 else r+M-1) (by split <;> omega) hb
  have hge := hb.2.1
  split at hge <;> split at h <;> omega

end MinTP8

#print axioms MinTP8.least_pow_lt_twice
#print axioms MinTP8.odd_intersection_bound
#print axioms MinTP8.odd_not_min
#print axioms MinTP8.mds_nonexception
#print axioms MinTP8.minimum
#print axioms MinTP8.growth
