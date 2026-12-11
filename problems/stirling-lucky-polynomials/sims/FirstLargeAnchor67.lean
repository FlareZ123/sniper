import Std

namespace FirstLargeAnchor67

/-- Arithmetic at a legal displacement-one event of a positive primitive block. -/
theorem unit_classification (q c : Nat) (hc : c = 1 ∨ c = 2)
    (hcarry : q + c - 1 = 1) :
    (c = 1 ∧ q = 1) ∨ (c = 2 ∧ q = 0) := by omega

theorem nontrivial_second (c : Nat) (hc : c ≤ 2)
    (hpositive : 0 < 1 + c - 1) (hnotpair : c ≠ 2) : c = 1 := by omega

theorem pow_two_ge_succ (r : Nat) : r + 1 ≤ 2^r := by
  induction r with
  | zero => decide
  | succ r ih => simp only [Nat.pow_succ]; omega

theorem two_roots (r : Nat) : 2*r ≤ 2^r := by
  induction r with
  | zero => decide
  | succ r ih =>
    rw [Nat.pow_succ]
    have hp := pow_two_ge_succ r
    omega

theorem two_roots_one_exception (r : Nat) (h : 3 ≤ r) :
    2*r + 1 ≤ 2^r := by
  obtain ⟨k, hk⟩ : ∃ k : Nat, r = k+3 := ⟨r-3, by omega⟩
  subst r
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show k+1+3 = (k+3)+1 by omega, Nat.pow_succ]
    omega

theorem rooted_candidate_cover (r R : Nat) (h : r ≤ R) : 2*r ≤ 2^R :=
  Nat.le_trans (by omega) (two_roots R)

theorem blocker_candidate_cover (r R : Nat) (h : r ≤ R) :
    r+1 ≤ 2^R := Nat.le_trans (by omega) (pow_two_ge_succ R)

theorem e2_unbalanced (t r0 r1 : Nat) (ht : 2 ≤ t) (hne : r0 ≠ r1) :
    t + min r0 r1 ≤ (2*t+r0+r1-1)/2 := by omega

theorem e2_balanced (t r : Nat) (ht : 2 ≤ t) :
    (2*t+r+r-1)/2+1 = t+r := by omega

#print axioms unit_classification
#print axioms nontrivial_second
#print axioms pow_two_ge_succ
#print axioms two_roots
#print axioms two_roots_one_exception
#print axioms rooted_candidate_cover
#print axioms blocker_candidate_cover
#print axioms e2_unbalanced
#print axioms e2_balanced

end FirstLargeAnchor67
