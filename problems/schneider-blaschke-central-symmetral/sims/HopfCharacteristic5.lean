import Std.Tactic

/-- The nonzero constant angular Fourier term has i=j, i+j=d;
real continuity forces 2d=n. Hence the characteristic exponent -n/4
is integral. This is the exact arithmetic part of the analytic proof. -/
theorem characteristicRamificationDivisibleByFour
    (n d i j : Nat) (hdegree : i + j = d) (hconstant : i = j)
    (hreal : 2 * d = n) : n % 4 = 0 := by
  omega

theorem characteristicRamificationInteger
    (n d i j : Nat) (hdegree : i + j = d) (hconstant : i = j)
    (hreal : 2 * d = n) : ∃ k : Nat, n = 4 * k := by
  exact ⟨i, by omega⟩

#print axioms characteristicRamificationDivisibleByFour
#print axioms characteristicRamificationInteger
