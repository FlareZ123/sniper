import Std

/-! Discrete arithmetic in the weighted triangular alias proof.
    Analytic kernel bounds and real exponential sums are proved in prose. -/
namespace WeightedAlias12

theorem four_pow_ge_linear (k : Nat) (hk : 1 <= k) : 4*k <= 4^k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k = 0
    · subst k; decide
    · have h1 : 1 <= k := by omega
      have h2 := ih h1
      rw [Nat.pow_succ]
      omega

theorem lower_geometric_exponent (k : Nat) (hk : 1 <= k) :
    11 + 4*k <= 15*k := by omega

-- Multiplying all exponent coefficients by twenty avoids fractions:
-- 1.1 + 1.5 k - .85 * 4^k <= -.8 k.
theorem upper_geometric_exponent (k : Nat) (hk : 1 <= k) :
    22 + 46*k <= 17*(4^k) := by
  have h := four_pow_ge_linear k hk
  omega

theorem four_pow_ge_succ (k : Nat) : k+1 <= 4^k := by
  by_cases hk : k = 0
  · subst k; decide
  · have h := four_pow_ge_linear k (by omega)
    omega

-- With a high cutoff T=10H, the .25*T^2/H^2 exponent is 25.
-- Even after allowing .05 for polynomial weights, the tail dominates
-- the exponential index weight and a summable extra geometric decay.
theorem tail_exponent (k : Nat) : 22 + 30*k + 20*(k+1) <= 499*(4^k) := by
  have h := four_pow_ge_succ k
  omega

#print axioms four_pow_ge_linear
#print axioms lower_geometric_exponent
#print axioms upper_geometric_exponent
#print axioms four_pow_ge_succ
#print axioms tail_exponent
end WeightedAlias12
