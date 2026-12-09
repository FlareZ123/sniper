import Std

namespace OddPairDominance83

/-- The factor retained by Vandermonde dominates the entire character count
    when the least prime divisor is at least five. -/
theorem large_odd_dom (p q M : Nat) (hp : 5 ≤ p) (hpq : p ≤ q) (hqM : q ≤ M) :
    2*(q*p*M) < ((p-1)*M)*(((p-1)*M)-1) := by
  have hM : 0 < M := by omega
  have h1 : 2*p < 4*(p-2) := by omega
  have h2 : 4*(p-2) ≤ (p-1)*(p-2) := Nat.mul_le_mul_right _ (by omega)
  have h3 : (p-2)*M + M = (p-1)*M := by
    have hh := Nat.add_mul (p-2) 1 M
    rw [show p-2+1 = p-1 by omega, Nat.one_mul] at hh
    exact hh.symm
  have h4 : (p-2)*M ≤ (p-1)*M - 1 := by omega
  have h5 : 2*p*M < (p-1)*(p-2)*M := Nat.mul_lt_mul_of_pos_right (Nat.lt_of_lt_of_le h1 h2) hM
  have h6 : (p-1)*(p-2)*M ≤ (p-1)*((p-1)*M-1) := by
    rw [Nat.mul_assoc]
    exact Nat.mul_le_mul_left _ h4
  have h7 : 2*p*q ≤ 2*p*M := Nat.mul_le_mul_left _ hqM
  have h8 : 2*p*q < (p-1)*((p-1)*M-1) := Nat.lt_of_le_of_lt h7 (Nat.lt_of_lt_of_le h5 h6)
  have h9 := Nat.mul_lt_mul_of_pos_right h8 hM
  calc
    2*(q*p*M) = 2*p*q*M := by ac_rfl
    _ < (p-1)*((p-1)*M-1)*M := h9
    _ = ((p-1)*M)*(((p-1)*M)-1) := by ac_rfl

/-- For smallest prime three, the quadratic comparison needs only this linear threshold. -/
theorem three_dom (q M : Nat) (h : 3*q+1 ≤ 2*M) :
    2*(q*3*M) ≤ (2*M)*(2*M-1) := by
  have h1 : 3*q ≤ 2*M-1 := by omega
  have h2 := Nat.mul_le_mul_left (2*M) h1
  calc
    2*(q*3*M) = (2*M)*(3*q) := by ac_rfl
    _ ≤ (2*M)*(2*M-1) := h2

/-- The sole mixed-prime low-multiplicity case is even easier with the exact
    number of characters whose cyclic subgroups can contribute. -/
theorem exceptional_mixed (q : Nat) (hq : 5 ≤ q) :
    2*(4*(q-1)) < (2*q)*(2*q-1) := by
  have h1 : 8*(q-1) < (2*q)*9 := by omega
  have h2 : (2*q)*9 ≤ (2*q)*(2*q-1) := Nat.mul_le_mul_left _ (by omega)
  omega

example : 2*6 < (2*3)*(2*3-1) := by decide

#print axioms large_odd_dom
#print axioms three_dom
#print axioms exceptional_mixed

end OddPairDominance83
