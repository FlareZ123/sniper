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

theorem pow_two_ne_four_of_odd (b : Nat) (hodd : b % 2 = 1) : 2 ^ b ≠ 4 := by
  intro h
  by_cases h1 : b = 1
  · subst b
    simp at h
  · have hb : 3 ≤ b := by omega
    have hdiv : 8 ∣ 2 ^ b := by
      refine ⟨2 ^ (b - 3), ?_⟩
      have hb' : b = 3 + (b - 3) := by omega
      rw [hb', Nat.pow_add]
      simp
    rw [h] at hdiv
    simp at hdiv

/-- Exact composition identity for both axes F(Y)=g(Y^n) and H(Y)=h(Y^n). -/
theorem composition_exponent (n b y : Nat) :
    y ^ (n * (b + 1)) = (y ^ n) ^ (b + 1) := by
  rw [Nat.pow_mul]

/-- The 4|n Capelli exception for norm valuation -1 at 2 is impossible. -/
theorem no_capelli_fourth_exception (d v : Int) : 2 * d + 4 * v ≠ -1 := by
  omega

/-- The 4|n Capelli exception for norm valuation +1 at 2 is impossible. -/
theorem no_capelli_fourth_exception_two (d v : Int) : 2 * d + 4 * v ≠ 1 := by
  omega

/-- The 4|n Capelli exception at an odd prime with norm valuation -1 is impossible. -/
theorem no_capelli_fourth_exception_odd_prime (v : Int) : 4 * v ≠ -1 := by
  omega

end AxisPair64

#print axioms AxisPair64.distinct_powers
#print axioms AxisPair64.pow_two_ne_four_of_odd
#print axioms AxisPair64.composition_exponent
#print axioms AxisPair64.no_capelli_fourth_exception
#print axioms AxisPair64.no_capelli_fourth_exception_two
#print axioms AxisPair64.no_capelli_fourth_exception_odd_prime
