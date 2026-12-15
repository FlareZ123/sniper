import Std

namespace AxisPair64

/-- The arithmetic obstruction used in the only exceptional rational-root case. -/
theorem pow_three_odd (n : Nat) : 3 ^ n % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
      rw [Nat.pow_succ]
      simp [Nat.mul_mod, ih]

theorem pow_two_even (n : Nat) (hn : 0 < n) : 2 ^ n % 2 = 0 := by
  cases n with
  | zero => omega
  | succ n =>
      rw [Nat.pow_succ]
      simp

theorem distinct_powers (n : Nat) (hn : 0 < n) : 3 ^ (n - 1) ≠ 2 ^ n := by
  intro h
  have hmod := congrArg (fun x : Nat => x % 2) h
  rw [pow_three_odd, pow_two_even n hn] at hmod
  omega

/-- Exact composition identity for the axis polynomial F(Y)=g(Y^p). -/
theorem composition_exponent (p b y : Nat) :
    y ^ (p * (b + 1)) = (y ^ p) ^ (b + 1) := by
  rw [Nat.pow_mul]

end AxisPair64
