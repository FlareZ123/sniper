import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The real-variable estimates are proved analytically in the manuscript.
-- These are their exact scalar thresholds and finite prime-order checks.
theorem dominance_base : 16 * 8^16 < (3:Nat)^33 := by decide

theorem dominance_step : (8:Nat)^3 < 3^6 := by decide

theorem dominance_general (m : Nat) : 16 * 8^(3*(m+5)+1) < (3:Nat)^(6*(m+5)+3) := by
  induction m with
  | zero => decide
  | succ m ih =>
    have he : 3*(m+1+5)+1 = (3*(m+5)+1)+3 := by omega
    have he' : 6*(m+1+5)+3 = (6*(m+5)+3)+6 := by omega
    calc
      16 * 8^(3*(m+1+5)+1) = (16 * 8^(3*(m+5)+1))*8^3 := by
        rw [he, Nat.pow_add, Nat.mul_assoc]
      _ < 3^(6*(m+5)+3)*8^3 := Nat.mul_lt_mul_of_pos_right ih (by decide)
      _ < 3^(6*(m+5)+3)*3^6 := Nat.mul_lt_mul_of_pos_left dominance_step (Nat.pow_pos (by decide))
      _ = 3^(6*(m+1+5)+3) := by
        rw [he']
        exact (Nat.pow_add 3 (6*(m+5)+3) 6).symm

def primeCheck (p : Nat) : Bool :=
  p ≥ 2 && (List.range' 2 (p-2)).all (fun k => p % k != 0)

def orderCheck (p n : Nat) : Bool :=
  2^n % p == 1 && (List.range' 1 (n-1)).all (fun k => 2^k % p != 1)

theorem exceptional_7 : primeCheck 43 = true ∧ orderCheck 43 14 = true := by decide

theorem exceptional_8 : primeCheck 257 = true ∧ orderCheck 257 16 = true := by decide

theorem exceptional_9 : primeCheck 73 = true ∧ orderCheck 73 9 = true := by decide

theorem f_lower (f : Nat) (h : 6 < f) : 7 ≤ f := by omega

theorem remaining_hull (L f : Nat) (hL : L ≤ 32) (hf : 10 ≤ f) : L+6 ≤ 4*f := by omega

theorem small_field_hull (L : Nat) (hL : L ≤ 32) : L+6 < 2*43-1 ∧ L+6 < 2*257-1 ∧ L+6 < 2*73-1 := by omega

#print axioms dominance_base
#print axioms dominance_step
#print axioms dominance_general
#print axioms exceptional_7
#print axioms exceptional_8
#print axioms exceptional_9
#print axioms f_lower
#print axioms remaining_hull
#print axioms small_field_hull
