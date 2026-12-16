import Std
namespace BoseBurton53

-- Discrete geometric sum with ratio 1/4.
def geometricFour : Nat → Nat
  | 0 => 1
  | n+1 => 4 * geometricFour n + 1
theorem geometricFour_identity (n : Nat) :
    3 * geometricFour n + 1 = 4^(n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [geometricFour, Nat.pow_succ]
    omega

-- q>=2 implies (q+1)/(2q) <= 3/4.
theorem fourth_term (q : Nat) (hq : 2 ≤ q) :
    4*(q+1) ≤ 6*q := by omega

-- Successive ratio of 6/[j*(j-3)!] is <=1/4.
theorem tail_ratio (j : Nat) (hj : 6 ≤ j) :
    4*j ≤ (j+1)*(j-2) := by
  have h : 4 ≤ j-2 := by omega
  calc
    4*j ≤ (j-2)*j := Nat.mul_le_mul_right j h
    _ ≤ (j-2)*(j+1) := Nat.mul_le_mul_left _ (by omega)
    _ = (j+1)*(j-2) := Nat.mul_comm ..

-- Total 3/4+2/9 = 35/36 < 1.
theorem strict_budget : 27+8 < (36 : Nat) := by decide

theorem binary_small_gap (d3 d4 : Nat) (h3 : 3 ≤ d3)
    (h4 : d4 ≤ 35) : d4 < 12*d3 := by omega

theorem binary_k3_threshold (n : Nat) :
    16*(n+3)+8 ≤ 2^(n+6) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n+1+6 = n+6+1 by omega, Nat.pow_succ]
    omega

#print axioms geometricFour_identity
#print axioms fourth_term
#print axioms tail_ratio
#print axioms strict_budget
#print axioms binary_small_gap
#print axioms binary_k3_threshold
end BoseBurton53
