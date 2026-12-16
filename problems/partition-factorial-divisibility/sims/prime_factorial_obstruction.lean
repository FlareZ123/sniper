import Init.Data.Nat.Coprime

namespace PartitionFactorialObstruction

/-- A minimal primality predicate, avoiding any external mathlib dependency. -/
def IsPrime (q : Nat) : Prop :=
  1 < q ∧ ∀ d : Nat, d ∣ q → d = 1 ∨ d = q

/-- The factorial, defined recursively using only Lean core. -/
def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

/-- A prime is coprime to every positive integer strictly below it. -/
theorem prime_coprime_of_lt {q k : Nat} (hp : IsPrime q)
    (hk : k < q) (hkpos : 0 < k) : Nat.Coprime q k := by
  apply (Nat.gcd_eq_one_iff).2
  intro d hdq hdk
  rcases hp.2 d hdq with hd | hd
  · exact hd
  · subst d
    have hle : q ≤ k := Nat.le_of_dvd hkpos hdk
    omega

/-- If q is coprime to each factor 1,...,n, it is coprime to n!. -/
theorem coprime_fact_of_each (q n : Nat)
    (h : ∀ k : Nat, 1 ≤ k → k ≤ n → Nat.Coprime q k) :
    Nat.Coprime q (fact n) := by
  induction n with
  | zero =>
      simp [fact]
  | succ n ih =>
      have hsmall : ∀ k : Nat, 1 ≤ k → k ≤ n → Nat.Coprime q k := by
        intro k hk1 hkn
        exact h k hk1 (Nat.le_succ_of_le hkn)
      have hnext : Nat.Coprime q (n + 1) := by
        exact h (n + 1) (by omega) (by omega)
      simpa [fact] using hnext.mul_right (ih hsmall)

/-- A prime q>n cannot divide n!. -/
theorem prime_gt_not_dvd_fact (n q : Nat) (hp : IsPrime q)
    (hqn : n < q) : ¬ q ∣ fact n := by
  intro hdiv
  have hc : Nat.Coprime q (fact n) := by
    apply coprime_fact_of_each
    intro k hk1 hkn
    exact prime_coprime_of_lt hp (Nat.lt_of_le_of_lt hkn hqn) (by omega)
  have hone : q = 1 := Nat.Coprime.eq_one_of_dvd hc hdiv
  have hq : 1 < q := hp.1
  omega

/-- Any integer with a prime factor exceeding n cannot divide n!. -/
theorem prime_factor_gt_not_dvd_fact (m n q : Nat)
    (hp : IsPrime q) (hqn : n < q) (hqm : q ∣ m) :
    ¬ m ∣ fact n := by
  intro hdiv
  have hqfact : q ∣ fact n := Nat.dvd_trans hqm hdiv
  exact prime_gt_not_dvd_fact n q hp hqn hqfact

end PartitionFactorialObstruction

#print axioms PartitionFactorialObstruction.prime_factor_gt_not_dvd_fact
