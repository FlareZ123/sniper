import Std

namespace Agent35Residue

-- All subindices of a power of two miss the bit immediately above it.
theorem power_gap_bits (b j : Nat) (hj : j ≤ 2^b) :
    ((2^b-j) &&& (2*2^b)) = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and, Nat.zero_testBit]
  have heq : 2*2^b = 2^(b+1) := by rw [Nat.pow_succ, Nat.mul_comm]
  rw [heq, Nat.testBit_two_pow]
  by_cases h : i=b+1
  · subst i
    have hb : (2^b-j).testBit (b+1) = false := by
      apply Nat.testBit_lt_two_pow
      rw [Nat.pow_succ]
      have hp := Nat.two_pow_pos b
      omega
    simp [hb]
  · simp [show b+1 ≠ i by omega]

-- Polynomial identity after the common positive factors are canceled.
theorem e4_bracket (L : Int) :
    16*(2*L+3)*(2*L+5)*(2*L+7)
      -13*(2*L+2)*(2*L+3)*(2*L+4)
      -13*(L+5)*(L+6)*(L+7)
    = 11*L^3+258*L^2+205*L-1362 := by grind

theorem e4_shift (z : Int) :
    11*(z+9)^3+258*(z+9)^2+205*(z+9)-1362
    = 11*z^3+555*z^2+7522*z+29400 := by grind

-- Scalar gate from the weighted adjacent recurrence and eta < 1/13.
theorem mass_gate (L E C q : Nat) (hL : L+1=3*q)
    (h : 6*(2*E+6+C)<2*(L+1)) : C+E+1 ≤ q := by omega

-- 3l-1 <= 2^l for l>=3 proves the odd-cycle derivative bound at t<=1/2.
theorem odd_derivative_scalar (l : Nat) (hl : 3≤l) : 3*l-1≤2^l := by
  induction l with
  | zero => omega
  | succ l ih =>
    by_cases h : 3≤l
    · have hprev := ih h
      rw [Nat.pow_succ]
      omega
    · have hh : l=2 := by omega
      subst l
      decide

theorem offset_six_bound : 13*(110808 : Nat)<1953125 := by decide

theorem offset_two_root_sign :
    (16807:Int)-3*2401-27*343-243=100 := by decide

#print axioms power_gap_bits
#print axioms e4_bracket
#print axioms e4_shift
#print axioms mass_gate
#print axioms odd_derivative_scalar
#print axioms offset_six_bound
#print axioms offset_two_root_sign

end Agent35Residue
