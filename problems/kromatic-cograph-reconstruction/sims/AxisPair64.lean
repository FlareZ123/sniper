import Std

namespace AxisPair64

/-- The parity obstruction used in the exceptional rational-root case. -/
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

/-- Exact composition identity for the axis polynomial F(Y)=g(Y^n). -/
theorem composition_exponent (n b y : Nat) :
    y ^ (n * (b + 1)) = (y ^ n) ^ (b + 1) := by
  rw [Nat.pow_mul]

/-- The extra Capelli exception when 4 divides n is excluded because its
    norm valuation would be even, unlike v_2(N(alpha))=-1. -/
theorem no_capelli_fourth_exception (d v : Int) : 2 * d + 4 * v ≠ -1 := by
  omega

end AxisPair64

#print axioms AxisPair64.distinct_powers
#print axioms AxisPair64.composition_exponent
#print axioms AxisPair64.no_capelli_fourth_exception
