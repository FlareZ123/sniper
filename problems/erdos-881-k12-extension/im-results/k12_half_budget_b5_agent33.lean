import Lean

namespace K12BEL

theorem one_le_pow_of_one_le (nu n : Nat) (hnu : 1 ≤ nu) : 1 ≤ nu^n := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Nat.pow_succ]
      have hm := Nat.mul_le_mul_left (nu^n) hnu
      exact Nat.le_trans ih (by simpa only [Nat.mul_one] using hm)

/-- The stage-compatible half-budget implies the B5 union-bound input.
The quotient identity holds for nu=2^i with i>=1. -/
theorem half_budget_implies_b5_budget (nu o E : Nat)
    (hnu : 1024 ≤ nu)
    (hE : 128 * E = nu^141)
    (hOld : 2 * o ≤ nu^14) :
    8 * (o + 11 * nu^13 + 1)^10 ≤ E := by
  have hnu1 : 1 ≤ nu := by omega
  have hpow12 : 1 ≤ nu^12 := one_le_pow_of_one_le nu 12 hnu1
  have hnu13 : nu ≤ nu^13 := by
    have hm := Nat.mul_le_mul_left nu hpow12
    calc
      nu = nu * 1 := by simp
      _ ≤ nu * nu^12 := hm
      _ = nu^13 := by simp [Nat.pow_succ, Nat.mul_comm]
  have h23 : 23 ≤ nu := by omega
  have h2 : 2 ≤ nu^13 := by omega
  have h22K : 22 * nu^13 + 2 ≤ nu^14 := by
    have hm := Nat.mul_le_mul_right (nu^13) h23
    calc
      22 * nu^13 + 2 ≤ 22 * nu^13 + nu^13 := Nat.add_le_add_left h2 _
      _ = 23 * nu^13 := by omega
      _ ≤ nu * nu^13 := hm
      _ = nu^14 := (Nat.mul_comm nu (nu^13)).trans (Nat.pow_succ nu 13).symm
  have hOld' : o + 11 * nu^13 + 1 ≤ nu^14 := by
    have hadd := Nat.add_le_add hOld h22K
    omega
  have hpow : ∀ n : Nat, (o + 11 * nu^13 + 1)^n ≤ (nu^14)^n := by
    intro n
    exact Nat.pow_le_pow_left hOld' n
  have hpow10 := hpow 10
  have hpow140 : (nu^14)^10 = nu^140 := by
    exact (Nat.pow_mul nu 14 10).symm
  have hbase : 1024 * (nu^14)^10 ≤ nu^141 := by
    have hm := Nat.mul_le_mul_right ((nu^14)^10) hnu
    calc
      1024 * (nu^14)^10 ≤ nu * (nu^14)^10 := hm
      _ = nu * nu^140 := by rw [hpow140]
      _ = nu^141 := (Nat.mul_comm nu (nu^140)).trans (Nat.pow_succ nu 140).symm
  have hscaled : 1024 * (o + 11 * nu^13 + 1)^10 ≤ 128 * E := by
    calc
      1024 * (o + 11 * nu^13 + 1)^10 ≤ 1024 * (nu^14)^10 := Nat.mul_le_mul_left 1024 hpow10
      _ ≤ nu^141 := hbase
      _ = 128 * E := hE.symm
  omega

end K12BEL
