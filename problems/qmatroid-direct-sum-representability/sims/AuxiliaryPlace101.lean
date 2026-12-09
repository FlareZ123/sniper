import Lean
open Nat

-- A deliberately generous all-q cutoff. N is the number of rational two-planes in F_q^4.
theorem sixSuffices (q D g : Nat) (hq : 5 ≤ q) (hD : D ≤ q+1) (hg : g ≤ q*q) :
    6*g+3+2*D*((q*q+1)*(q*q+q+1)) < q^6 := by
  have hq2 : 25 ≤ q*q := Nat.mul_le_mul hq hq
  have hq2' : 5*q ≤ q*q := Nat.mul_le_mul_right q hq
  have a : 5*(q*q+1) ≤ 6*(q*q) := by omega
  have b : 4*(q*q+q+1) ≤ 5*(q*q) := by omega
  have ab := Nat.mul_le_mul a b
  have hN0 : 20*((q*q+1)*(q*q+q+1)) ≤ 30*(q^4) := by
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using ab
  have hN : 2*((q*q+1)*(q*q+q+1)) ≤ 3*q^4 := by omega
  have hD5 : 5*D ≤ 6*q := by omega
  have hDN0 := Nat.mul_le_mul hD5 hN
  have hDN : 5*(2*D*((q*q+1)*(q*q+q+1))) ≤ 18*q^5 := by
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hDN0
  have hq3 : 125 ≤ q*q*q := Nat.mul_le_mul hq2 hq
  have hsmall : 6*g+3 ≤ 7*(q*q) := by omega
  have hsmall' : 7*(q*q) ≤ q^5 := by
    have hm := Nat.mul_le_mul_right (q*q) (show 7 ≤ q*q*q by omega)
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hm
  have h5 : 0 < q^5 := Nat.pow_pos (by omega)
  have hq6 : 5*q^5 ≤ q^6 := by
    calc
      5*q^5 ≤ q*q^5 := Nat.mul_le_mul_right (q^5) hq
      _ = q^6 := (Nat.mul_comm q (q^5)).trans (Nat.pow_succ q 5).symm
  omega
#print axioms sixSuffices

theorem carrierEightCutoffs :
  6*9+3+2*8*((7*7+1)*(7*7+7+1)) < 7^6 ∧
  6*9+3+2*8*((8*8+1)*(8*8+8+1)) < 8^6 ∧
  6*9+3+2*8*((9*9+1)*(9*9+9+1)) < 9^6 := by decide
#print axioms carrierEightCutoffs
