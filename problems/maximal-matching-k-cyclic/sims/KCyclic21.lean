import Std
namespace KCyclic21

def num : Nat → Nat
  | 0 => 1
  | s+1 => 2*(s+1)*num s

def den : Nat → Nat
  | 0 => 1
  | s+1 => (2*s+3)*den s

theorem factor_bound (s : Nat) : 2*(s+2)*(s+3) ≤ (s+4)*(2*s+3) := by
  have h : (s+4)*(2*s+3) = 2*(s+2)*(s+3)+s := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm]
    omega
  rw [h]; omega

theorem beta_integral_bound (s : Nat) : 3*(s+1)*num s ≤ (s+3)*den s := by
  induction s with
  | zero => decide
  | succ s ih =>
    simp only [num,den]
    calc
      3*(s+1+1)*(2*(s+1)*num s) = 2*(s+2)*(3*(s+1)*num s) := by
        simp only [show s+1+1=s+2 by omega]; ac_rfl
      _ ≤ 2*(s+2)*((s+3)*den s) := Nat.mul_le_mul_left _ ih
      _ = (2*(s+2)*(s+3))*den s := by ac_rfl
      _ ≤ ((s+4)*(2*s+3))*den s := Nat.mul_le_mul_right _ (factor_bound s)
      _ = (s+1+3)*((2*s+3)*den s) := by
        rw [show s+1+3=s+4 by omega]; ac_rfl

#print axioms factor_bound
#print axioms beta_integral_bound
end KCyclic21
