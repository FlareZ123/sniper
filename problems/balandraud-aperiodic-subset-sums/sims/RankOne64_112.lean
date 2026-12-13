import Lean

/- Scalar part of rank-one extraction. No group results are encoded here. -/

theorem evenLiftIdentity (a h n : Int) :
    (n-a)^2 + h*(n-a) + 2*h =
      n^2 + 2*n - a^2 + 2*a + 4 + (h-2*a-2)*(n-a+2) := by grind

theorem evenLiftSharp (a h n : Int)
    (ha : 0 ≤ a) (hh : 2*a+2 ≤ h) (hc : 4 ≤ n-a)
    (hF : a^2 + 2*a + 8 ≤ 4*h)
    (h7 : a = 7 → 18 ≤ h) :
    n^2 + 2*n - 20 ≤ (n-a)^2 + h*(n-a) + 2*h := by
  have hd : 0 ≤ h-2*a-2 := by omega
  have hc' : 0 ≤ n-a+2 := by omega
  have hprod := Int.mul_nonneg hd hc'
  rw [evenLiftIdentity]
  by_cases hs : a ≤ 6
  · have hsmall : a*a - 2*a ≤ 24 := by
      have hh := Int.mul_nonneg (show 0 ≤ 6-a by omega) (show 0 ≤ a+4 by omega)
      grind
    grind
  · have hlarge : a*a - 2*a - 24 ≤ 6*(h-2*a-2) := by
      by_cases he : a = 7
      · have := h7 he
        subst a
        omega
      · have h8 : 8 ≤ a := by omega
        have hs' := Int.mul_nonneg (show 0 ≤ a-6 by omega) (show 0 ≤ a-8 by omega)
        grind
    have hprod' := Int.mul_nonneg hd (show 0 ≤ n-a-4 by omega)
    have heq : (h-2*a-2)*(n-a+2) = 6*(h-2*a-2)+(h-2*a-2)*(n-a-4) := by grind
    grind

theorem evenBudget64 (m n : Int) (hm : 64 ≤ m) (hn : 3*m ≤ 4*n) :
    m*m + 4*m + 10 < 2*(n*n+2*n-20) := by
  have hpos : 0 ≤ 4*n-3*m := by omega
  have hpos' : 0 ≤ 4*n+3*m := by omega
  have hsq := Int.mul_nonneg hpos hpos'
  have hp := Int.mul_nonneg (show 0 ≤ m-64 by omega) (show 0 ≤ m+56 by omega)
  grind

theorem oddLiftTail (m h a k : Int)
    (hm : h ≤ m) (hh : 64 ≤ h) (ha : 0 ≤ a) (hk : 0 ≤ k)
    (hk' : k ≤ 4) (hcap : 4*a ≤ h) :
    m*m+2*m+5 ≤ 4*h+(m-a-k)^2+2*h*(m-a-k) := by
  have h1 : 0 ≤ h-a-k-1 := by omega
  have h2 := Int.mul_nonneg (show 0 ≤ m-h by omega) h1
  have h3 := Int.mul_nonneg (show 0 ≤ h by omega) (show 0 ≤ h-2*(a+k) by omega)
  have h4 := Int.mul_nonneg (show 0 ≤ a+k by omega) (show 0 ≤ a+k by omega)
  grind

theorem ternaryZero (m : Int) :
    12+(m-2)^2+6*(m-2) = m*m+2*m+4 := by grind

theorem fiveWorst (m : Int) :
    20+(m-4)^2+10*(m-4)+12 = m*m+2*m+8 := by grind

#print axioms evenLiftIdentity
#print axioms evenLiftSharp
#print axioms evenBudget64
#print axioms oddLiftTail
#print axioms ternaryZero
#print axioms fiveWorst
