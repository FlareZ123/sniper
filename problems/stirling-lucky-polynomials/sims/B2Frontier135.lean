import Std
namespace B2Frontier135
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

theorem fact_two (h : Nat) (hh : 2 ≤ h) :
    fact h = h * (h-1) * fact (h-2) := by
  cases h with
  | zero => omega
  | succ h =>
    cases h with
    | zero => omega
    | succ n => simp [fact, Nat.mul_assoc]

theorem h_ge_K_plus_one (K t p h : Nat)
    (hK : 4 ≤ K) (ht : K ≤ t)
    (hslots : t + 2*K - 2 ≤ p) (hh : h = (p+1)/2) :
    K+1 ≤ h := by omega

theorem endpoint_to_two_slot_saving (M E p h k : Nat)
    (hE : E ≤ 2*M) (hp : p = 2*M-E)
    (hh : h = (p+1)/2) (hbudget : k+M ≤ p+2) :
    k ≤ h+2-(E+1)/2 := by omega

theorem fixed_suffix_bound (E h k : Nat)
    (hE : 7 ≤ E) (hk : k ≤ h + 2 - (E+1)/2) :
    k ≤ h-2 := by omega

theorem suffix_factorial_payment (K h Q : Nat)
    (hK : 4 ≤ K) (hQ : 2*Q ≤ K*(K+1)) (hH : K+1 ≤ h) :
    Q * fact (h-2) ≤ fact h := by
  have hKle : K ≤ h-1 := by omega
  have hProd : K*(K+1) ≤ (h-1)*h := Nat.mul_le_mul hKle hH
  have hQprod : 2*Q ≤ h*(h-1) := by
    calc
      2*Q ≤ K*(K+1) := hQ
      _ ≤ (h-1)*h := hProd
      _ = h*(h-1) := Nat.mul_comm _ _
  have hQle : Q ≤ 2*Q := by omega
  have hQle2 : Q ≤ h*(h-1) := Nat.le_trans hQle hQprod
  have hhh : 2 ≤ h := by omega
  rw [fact_two h hhh]
  have hmul := Nat.mul_le_mul_right (fact (h-2)) hQle2
  simpa [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using hmul

#print axioms B2Frontier135.h_ge_K_plus_one
#print axioms B2Frontier135.endpoint_to_two_slot_saving
#print axioms B2Frontier135.fixed_suffix_bound
#print axioms B2Frontier135.suffix_factorial_payment
end B2Frontier135
