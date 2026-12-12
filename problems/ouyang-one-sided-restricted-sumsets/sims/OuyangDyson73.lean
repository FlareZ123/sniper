import Lean

/-! Scalar consequences of the minimal-cardinality Dyson reduction.
The combinatorial injection and additive-combinatorial theorems are
proved/applied in the companion manuscript. -/

set_option maxHeartbeats 800000
set_option linter.unusedVariables false

theorem dyson_linear_bound (m n c p k : Int)
    (hn : 5 ≤ n) (hm : n ≤ m) (hc : m ≤ c)
    (hp : p = m + c + n - 4)
    (hk : k ≤ c - m)
    (hcount : m*c ≤ (n-1)*p + (m-n+1)*k) :
    (m-n+1)^2 ≤ (n-1)*(2*n-5) := by
  have hz : 0 ≤ m-n+1 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hk hz
  have heq : (n-1)*p + (m-n+1)*(c-m) - m*c = (n-1)*(2*n-5) - (m-n+1)^2 := by
    subst p
    grind
  omega

theorem dyson_balanced (m n : Int) (hn : 5 ≤ n) (hm : n ≤ m)
    (h : (m-n+1)^2 ≤ (n-1)*(2*n-5)) : 2*m < 5*n := by
  by_cases hgood : 2*m < 5*n
  · exact hgood
  have hh : 5*n ≤ 2*m := by omega
  have h1 : 0 ≤ 2*(m-n+1) - 3*n := by omega
  have h2 : 0 ≤ 2*(m-n+1) + 3*n := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 : 0 ≤ n*n + 28*n - 20 := by
    have := Int.mul_nonneg (show 0 ≤ n by omega) (show 0 ≤ n by omega)
    omega
  have heq1 : (2*(m-n+1)-3*n)*(2*(m-n+1)+3*n) = 4*(m-n+1)^2 - 9*n*n := by grind
  have heq2 : 9*n*n - 4*((n-1)*(2*n-5)) = n*n+28*n-20 := by grind
  have h5 : 0 < n*n+28*n-20 := by
    have := Int.mul_nonneg (show 0 ≤ n by omega) (show 0 ≤ n by omega)
    omega
  omega

theorem dyson_no_full (m n c p : Int)
    (hn : 5 ≤ n) (hm : n ≤ m) (hc : m ≤ c)
    (hp : p = m+c+n-4)
    (hcount : m*c ≤ (n-1)*p) : m < 2*(n-1)+n := by
  by_cases hgood : m < 2*(n-1)+n
  · exact hgood
  have h1 : 2*(n-1)+n ≤ m := by omega
  have h2 : 0 ≤ m-n+1 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hc h2
  have heq : m*c-(n-1)*p = (m-n+1)*c-(n-1)*(m+n-4) := by
    subst p
    grind
  have h3 : 0 ≤ (m-n+1)*(m-n+1) := Int.mul_nonneg h2 h2
  have h4 : 0 ≤ (m-n+1-2*(n-1))*(m-n+1+2*(n-1)) := by
    apply Int.mul_nonneg <;> omega
  have heq2 : (m-n+1-2*(n-1))*(m-n+1+2*(n-1)) = (m-n+1)^2-4*(n-1)^2 := by grind
  have heq3 : 4*(n-1)^2-(n-1)*(2*n-5) = (n-1)*(2*n+1) := by grind
  have h5 : 0 < (n-1)*(2*n+1) := Int.mul_pos (by omega) (by omega)
  have heq4 : (m-n+1)*m-(n-1)*(m+n-4) = (m-n+1)^2-(n-1)*(2*n-5) := by grind
  omega

theorem dual_slack (p n m c : Int)
    (hp : p = m+c+n-4) (hn : n ≥ 5) (hm : n ≤ m) (hc : m ≤ c)
    (hlarge : p ≥ 24) (hadm : m+2*n ≤ p) : 4*(m+n) ≤ 3*p := by omega

theorem inverse_margin (n r : Int) (hn : n ≥ 8) (hr : 8*r ≤ n) :
    8*r ≤ n ∧ n+r ≤ (9*n)/8 := by omega

#print axioms dyson_linear_bound
#print axioms dyson_balanced
#print axioms dyson_no_full
#print axioms dual_slack
#print axioms inverse_margin
