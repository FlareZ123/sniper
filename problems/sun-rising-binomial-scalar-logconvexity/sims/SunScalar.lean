import Std

namespace SunScalar

/-- Cross-multiplied one-factor difference in the normalized product. -/
theorem factor_difference (n i : Int) :
    (n-i)*(2*n-2-i) - (n-1-i)*(2*n-i) = i := by
  grind

/-- Denominator lower bound used in the telescoping estimate, written
    without division. -/
theorem denominator_bound (n i : Int) (hn : 2 ≤ n) (hin : i ≤ n-1) :
    n*n-1 ≤ (2*n-i)*(2*n-2-i) := by
  have h₁ : 0 ≤ n-1-i := by omega
  have h₂ : 0 ≤ n+1 := by omega
  have h₃ : 0 ≤ n-1 := by omega
  have h₄ : 0 ≤ (n-1-i)*(n+1) := Int.mul_nonneg h₁ h₂
  have h₅ : 0 ≤ (n-1-i)*(n-1) := Int.mul_nonneg h₁ h₃
  have h₆ : 0 ≤ (n-1-i)*(n-1-i) := Int.mul_nonneg h₁ h₁
  grind

/-- Strict comparison of 8/27/(n^2-1) and 1/((n+1)(2n-1))
    for all n>=2, with positive denominators. -/
theorem central_margin (n : Int) (hn : 2 ≤ n) :
    8*(n+1)*(2*n-1) < 27*(n*n-1) := by
  have h₁ : 0 ≤ n-2 := by omega
  have h₂ : 0 ≤ (n-2)*(n-2) := Int.mul_nonneg h₁ h₁
  grind

/-- The base value of the geometric-series estimate. -/
theorem geometric_at_quarter : (2 : Int) * 4^3 * 27 = 8 * 4^2 * 3^3 := by decide

#print axioms factor_difference
#print axioms denominator_bound
#print axioms central_margin
#print axioms geometric_at_quarter
end SunScalar
