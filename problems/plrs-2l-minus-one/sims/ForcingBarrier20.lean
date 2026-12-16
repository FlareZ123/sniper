import Std

namespace ForcingBarrier20

-- A special leaf contributes the full penalty at its midpoint and a penalty
-- smaller by two at the endpoints.  A smoothing interval supplies enough
-- mass on neighboring shifts to absorb the excess of the midpoint weight.
theorem midpoint_gate (a u v w R : Int)
    (ha : 4 ≤ a) (hv : 0 ≤ v) (hu : v ≤ u)
    (hR : u + v + w ≤ R) :
    a*v + (a-2)*w ≤ (a-2)*R := by
  have hp : 0 ≤ a-2 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right (show 2 ≤ a-2 by omega) hv
  have h2 := Int.mul_le_mul_of_nonneg_left hu hp
  have h3 := Int.mul_le_mul_of_nonneg_left hR hp
  rw [Int.mul_add, Int.mul_add] at h3
  have h4 : a*v = (a-2)*v + 2*v := by rw [Int.sub_mul]; omega
  omega

-- If the sum of deficits is zero the gap is -2; any missing full penalty
-- (each is at least two) makes the gap nonnegative.
theorem rare_conjunction_gate (a missing : Int)
    (ha : 2 ≤ a) (hm : 0 ≤ missing) :
    (if missing = 0 then -2 else a + missing - 2) < 0 ↔ missing = 0 := by
  split <;> omega

-- If p divides t or t+1, it divides the common product.
theorem endpoint_divisibility (p t : Nat)
    (h : p ∣ t ∨ p ∣ t+1) : p ∣ t*(t+1) := by
  cases h with
  | inl h => exact Nat.dvd_mul_right_of_dvd h (t+1)
  | inr h => exact Nat.dvd_mul_left_of_dvd h t

-- The congruence-tuning parameter runs through every residue modulo 6.
theorem tune_six (x : Nat) : ∃ j : Nat, j < 6 ∧ (x+j)%6=0 := by
  let j := (6-x%6)%6
  refine ⟨j, ?_, ?_⟩
  · dsimp [j]; omega
  · dsimp [j]; omega

-- The weighted mass target can be checked after clearing denominators.
theorem mass_target (P D q K C N : Int)
    (h : 3*C*P = 5*((q-K+2)*P+N-D)) :
    5*((K-2+C)*P-N)-(2*C*P) = 5*(q*P-D) := by
  rw [Int.mul_assoc] at h
  rw [Int.mul_assoc 2 C P]
  simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_sub] at h ⊢
  omega

#print axioms midpoint_gate
#print axioms rare_conjunction_gate
#print axioms endpoint_divisibility
#print axioms tune_six
#print axioms mass_target
end ForcingBarrier20
