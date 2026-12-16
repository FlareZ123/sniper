import Std

namespace PeriodCarry112

-- Disjoint character clusters in a weighted product basis.
theorem separated_balls (D d a b : Nat)
    (ha : a ≤ D) (hb : b ≤ D) (triangle : d ≤ a+b) : d ≤ 2*D := by
  omega

-- For a distinguished cyclic coordinate, a merge exactly conserves mass.
theorem carry_step (old new w : Nat) (h : old = new + 2*w) : old = new + (w+w) := by
  omega

theorem cyclic_bound (W A N R D : Nat) (_hA : 0 < A)
    (mass : W = A*N+R) (hn : N ≤ D) (hr : R < A) : W < A*(D+1) := by
  have h := Nat.mul_le_mul_left A hn
  simp [Nat.mul_add] at *
  omega

theorem distinguished_bound (W A N R D L : Nat)
    (mass : W = A*N+R) (hn : N ≤ D) (hr : R ≤ L) : W ≤ A*D+L := by
  have h := Nat.mul_le_mul_left A hn
  omega

theorem rank_two_cap (a b c D : Nat)
    (hab : a+b ≤ D) (hac : a+c ≤ D) (hbc : b+c ≤ D) : 2*(a+b+c) ≤ 3*D := by
  omega

-- If the budget allows a selected set of D+1 terms, its unit-weight sum
-- already exceeds D. This is the exact scalar step in parity-bin cleanup.
theorem bin_extraction (D M b : Nat) (hb : 2*(D+1) ≤ b)
    (bound : ∀ k : Nat, k ≤ M → 2*k ≤ b → k ≤ D) : M ≤ D := by
  by_cases hn : M ≤ D
  · exact hn
  · have h := bound (D+1) (by omega) hb
    omega

-- A simple rational lower estimate on the exact square-root budget.
-- u is m - (floor(2m/7)-1), so 7u >= 5m+7.
theorem square_budget (m u : Nat) (hm : 4 ≤ m) (hu : 5*m+7 ≤ 7*u) :
    (m+1)*(m+1)+4 ≤ 2*u*u := by
  have hsq := Nat.mul_le_mul hu hu
  have hm2 := Nat.mul_le_mul_left m hm
  have e1 : (5*m+7)*(5*m+7) = 25*(m*m)+70*m+49 := by grind
  have e2 : (7*u)*(7*u) = 49*(u*u) := by grind
  have e3 : (m+1)*(m+1) = m*m+2*m+1 := by grind
  rw [e1,e2] at hsq
  rw [e3]
  have e4 : 2*u*u = 2*(u*u) := by grind
  rw [e4]
  omega

theorem split_cutoff (m b D : Nat) (hb : 2*m < 7*(b+2)) (h : b ≤ D) :
    2*m < 7*(D+2) := by omega

#print axioms separated_balls
#print axioms carry_step
#print axioms cyclic_bound
#print axioms distinguished_bound
#print axioms rank_two_cap
#print axioms bin_extraction
#print axioms square_budget
#print axioms split_cutoff

end PeriodCarry112
