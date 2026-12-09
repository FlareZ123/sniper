import Std
import Std.Tactic

-- Scalar boundaries in the two-point deletion recurrence.
theorem cut0 (k c t i q : Nat) (hq : k < q) (hc : c < q)
    (ht : 1 ≤ t) (h : 2*t+i ≤ k) :
    i % q = c ↔ i = c := by rw [Nat.mod_eq_of_lt (by omega : i < q)]

theorem cut1 (k c t i q : Nat) (hq : k < q) (hc : c < q)
    (ht : 1 ≤ t) (h : 2*t+i ≤ k) :
    (t+i) % q = c ↔ t+i = c := by rw [Nat.mod_eq_of_lt (by omega : t+i < q)]

theorem cut2 (k c t i q : Nat) (hq : k < q) (hc : c < q)
    (ht : 1 ≤ t) (h : 2*t+i ≤ k) :
    (2*t+i) % q = c ↔ 2*t+i = c := by rw [Nat.mod_eq_of_lt (by omega : 2*t+i < q)]

theorem bounds0 (k c t : Nat) (hc : c ≤ k) :
    2*t+c ≤ k ↔ t ≤ (k-c)/2 := by omega

theorem bounds1 (k c t : Nat) (hc : c ≤ k) :
    (∃ i : Nat, t+i=c ∧ 2*t+i≤k) ↔ t≤min c (k-c) := by
  constructor
  · rintro ⟨i,hi,hk⟩
    exact Nat.le_min.mpr ⟨by omega, by omega⟩
  · intro h
    obtain ⟨h1,h2⟩ := Nat.le_min.mp h
    exact ⟨c-t, by omega, by omega⟩

theorem bounds2 (k c t : Nat) (hc : c ≤ k) :
    (∃ i : Nat, 2*t+i=c ∧ 2*t+i≤k) ↔ t≤c/2 := by
  constructor
  · rintro ⟨i,hi,hk⟩
    omega
  · intro h
    exact ⟨c-2*t, by omega, by omega⟩

theorem pow2_interval (a : Nat) (ha : 1≤a) :
    ∃ j : Nat, a/2 < 2^j ∧ 2^j≤a := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    by_cases h : a=1
    · exact ⟨0, by omega, by omega⟩
    · have hpos : 1≤a/2 := by omega
      have hlt : a/2<a := by omega
      obtain ⟨j,hj1,hj2⟩ := ih (a/2) hlt hpos
      refine ⟨j+1, ?_, ?_⟩ <;> rw [Nat.pow_succ] <;> omega

#print axioms cut0
#print axioms cut1
#print axioms cut2
#print axioms bounds0
#print axioms bounds1
#print axioms bounds2
#print axioms pow2_interval
