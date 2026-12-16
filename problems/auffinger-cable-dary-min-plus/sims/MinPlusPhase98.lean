import Std

namespace MinPlusPhase98

private theorem pow_le_one (x : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (n : Nat) : x^n ≤ 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ]
    have h := Rat.mul_le_mul_of_nonneg_right ih hx0
    simpa using Rat.le_trans h (by simpa using hx1)

private theorem pow_succ_le_self (x : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (n : Nat) :
    x^(n+1) ≤ x := by
  rw [Rat.pow_succ]
  simpa using Rat.mul_le_mul_of_nonneg_right (pow_le_one x hx0 hx1 n) hx0

/-- The binomial deficit is bounded below for every exponent, not merely
for sampled arities. Written with n+1 children to avoid natural subtraction. -/
theorem lower_deficit (x : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (n : Nat) :
    (n+1 : Nat) * x - (1 - (1-x)^(n+1)) ≥ (n : Rat)*x*x := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    have h0 : 0 ≤ 1-x := by grind
    have h1 : 1-x ≤ 1 := by grind
    have hpow := pow_succ_le_self (1-x) h0 h1 n
    have hm := Rat.mul_le_mul_of_nonneg_left hpow hx0
    rw [Rat.pow_succ]
    simp [Rat.natCast_add] at ih ⊢
    grind

/-- For d>=3, t^d<t^2 whenever 0<t<1. -/
theorem strict_power_bound (x : Rat) (hx0 : 0 < x) (hx1 : x < 1) (n : Nat) :
    x^(n+3) < x*x := by
  have hnon : 0 ≤ x := Rat.le_of_lt hx0
  have hle : x ≤ 1 := Rat.le_of_lt hx1
  have hp := pow_succ_le_self x hnon hle n
  have hxx : 0 < x*x := Rat.mul_pos hx0 hx0
  have hstrict : x*(x*x) < 1*(x*x) := Rat.mul_lt_mul_of_pos_right hx1 hxx
  have hmul := Rat.mul_le_mul_of_nonneg_right hp (Rat.le_of_lt hxx)
  rw [show n+3=(n+1)+2 by omega, Rat.pow_succ, Rat.pow_succ]
  grind

/-- Cleared-denominator literal fixed-point comparison at the critical
SUM probability 1/d. d=n+3; equivalent to f_(1/d)(x)<x. -/
theorem critical_fixedpoint_strict (x : Rat) (hx0 : 0 < x) (hx1 : x < 1) (n : Nat) :
    (1-(1-x)^(n+3)) + ((n+2 : Nat) : Rat)*x^(n+3) < ((n+3 : Nat) : Rat)*x := by
  have hl := lower_deficit x (Rat.le_of_lt hx0) (Rat.le_of_lt hx1) (n+2)
  have hs := strict_power_bound x hx0 hx1 n
  have hn : (0 : Rat) < ((n+2 : Nat) : Rat) := by grind
  have hm := Rat.mul_lt_mul_of_pos_left hs hn
  grind

#print axioms lower_deficit
#print axioms strict_power_bound
#print axioms critical_fixedpoint_strict

end MinPlusPhase98
