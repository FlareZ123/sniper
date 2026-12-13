import Std.Tactic

theorem massSmall (k : Int) (hk : k ≥ 787) : 6*k*k-44*k-99 > 2*k*k := by
  have h : 0 ≤ k-787 := by omega
  have h2 := Int.mul_nonneg h h
  grind

theorem massLarge (k : Int) (hk : k ≥ 787) :
    25*(6*k*k-44*k-99) > 28*k*k+350*(12*k+8) := by
  have h : 0 ≤ k-787 := by omega
  have h2 := Int.mul_nonneg h h
  grind

theorem quotient3 (n : Int) (hn : n ≥ 131) :
    9*(3*n-2)*(3*n-3) > 504*n+56*n*n := by
  have h : 0 ≤ n-131 := by omega
  have h2 := Int.mul_nonneg h h
  grind

theorem quotient4 (n : Int) (hn : n ≥ 131) :
    (3*n-2)*(3*n-3)*(3*n-4) > 168*n+28*n*n := by
  have h : 0 ≤ n-131 := by omega
  have h2 := Int.mul_nonneg h h
  have h3 := Int.mul_nonneg h2 h
  grind

theorem binomialGap3 (m : Int) (hm : m ≥ 393) : m*m > 15360 := by
  have h : 0 ≤ m-393 := by omega
  have h2 := Int.mul_nonneg h h
  grind

theorem binomialGap5 (m : Int) (hm : m ≥ 393) : m*m*m > 61440 := by
  have h : 0 ≤ m-393 := by omega
  have h2 := Int.mul_nonneg h h
  have h3 := Int.mul_nonneg h2 h
  grind

theorem primeSevenScalar (p : Int) :
    12*13*(7*p-1)*(7*p-2)-(p-1)*6*((p+26)*(7*p)-52-12*p)
       = -6*p*(7*p*p-1111*p+324) := by grind

theorem fourthPowerCutoff (m : Int) (hm : m ≥ 64) :
    (m-4)*(m-4)*(m-4)*(m-4) > 2*(80*m+24*m*m) := by
  have h : 0 ≤ m-64 := by omega
  have h2 := Int.mul_nonneg h h
  have h3 := Int.mul_nonneg h2 h
  have h4 := Int.mul_nonneg h3 h
  grind

#print axioms massSmall
#print axioms massLarge
#print axioms quotient3
#print axioms quotient4
#print axioms binomialGap3
#print axioms binomialGap5
#print axioms primeSevenScalar
#print axioms fourthPowerCutoff
