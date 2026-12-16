import Std
namespace PrimeCenter87

-- Positivity of the exact Beta comparison, for N >= 6.
theorem beta_gap (n : Int) (hn : 6 <= n) :
    15*n < (2*n-3)*(2*n-1) := by
  have h := Int.mul_nonneg (show 0 <= n-6 by omega) (show 0 <= 4*n+1 by omega)
  grind

-- The central-adjacent target grows by more than four over two ranks.
theorem two_rank_growth (n : Int) (hn : 3 <= n) :
    (n+3)*(n+2)^2 < n*(2*n+1)*(2*n+3) := by
  have h := Int.mul_nonneg (show 0 <= n-3 by omega) (show 0 <= 3*n*n+10*n+17 by
    have := Int.mul_nonneg (show 0 <= n by omega) (show 0 <= n by omega)
    grind)
  grind

-- The same target grows by more than three at each rank N>=8.
theorem one_rank_growth (n : Int) (hn : 8 <= n) :
    3*(n+1)*(n+2) < 2*n*(2*n+1) := by
  have h := Int.mul_nonneg (show 0 <= n-8 by omega) (show 0 <= n+1 by omega)
  grind

-- R_N = 15N/((2N-3)(2N-1)) decays by at most 2/3 per step.
theorem ratio_decay (n : Int) (hn : 4 <= n) :
    2*n*(2*n+1) <= 3*(n+1)*(2*n-3) := by
  have h := Int.mul_nonneg (show 0 <= n-4 by omega) (show 0 <= 2*n+3 by omega)
  grind

-- All nonendpoint Beta candidates fit R_N <= 5/N for N>=8.
theorem band_bound (n : Int) (hn : 8 <= n) :
    15*n*n <= 5*(2*n-3)*(2*n-1) := by
  have h := Int.mul_nonneg (show 0 <= n-8 by omega) (show 0 <= n by omega)
  grind

-- Exact initial inequality for the uniform small-a bound at N=15.
theorem small_a_base : (4:Rat)*2^15*15^2*27*29 < 15*15*145422675 := by grind

-- Rational exceptional evaluations and all base cases.
theorem finite_comparisons :
    (3:Rat)<7/2 ∧ (3:Rat)<42/5 ∧ (9:Rat)<429/7 ∧
    (35:Rat)<429/7 ∧ (20:Rat)<22 ∧ (2:Rat)<42/5 ∧
    (266:Rat)<4862/9 ∧ (4:Rat)<22 := by grind

#print axioms beta_gap
#print axioms two_rank_growth
#print axioms one_rank_growth
#print axioms ratio_decay
#print axioms band_bound
#print axioms small_a_base
#print axioms finite_comparisons
end PrimeCenter87
