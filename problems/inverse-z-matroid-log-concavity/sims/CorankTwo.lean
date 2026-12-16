import Std

-- The denominator-cleared all-size curvature threshold.
theorem corankTwoTail (n : Int) (hn : 24 <= n) :
    2*n*(n-1)*(n+2) < (n+4)*(3*(n-3)*(n-2)-14*n) := by
  let t := n-24
  have ht : 0 <= t := by omega
  have h2 : 0 <= t*t := Int.mul_nonneg ht ht
  have h3 : 0 <= t*t*t := Int.mul_nonneg h2 ht
  dsimp [t] at *
  grind

-- Central monotonicity of the uncorrected lower-half coefficients when
-- every part has size at most n-4 (even and odd n respectively).
theorem centralEven (m : Int) (hm : 4 <= m) :
    (2*m+2)*(2*m+1)*(2*m+3) < 4*(2*m-2)*(m+2)*(m+3) := by
  have ht : 0 <= m-4 := by omega
  have h2 := Int.mul_nonneg ht ht
  grind

theorem centralOdd (m : Int) (hm : 4 <= m) :
    (2*m+3)*(2*m+2)*((m+2)*(m+4)-m*(m+3)) <
      8*(2*m-1)*(m+3)*(m+4) := by
  have ht : 0 <= m-4 := by omega
  have h2 := Int.mul_nonneg ht ht
  have h3 := Int.mul_nonneg h2 ht
  grind

-- The remaining giant-part (n-3) central comparisons.
theorem giantEven (m b : Int) (hm : 2 <= m) (hb : 0 <= b) :
    0 < 2*b*m+4*b+7*m*m-5*m-14 := by
  have ht : 0 <= m-2 := by omega
  have h2 := Int.mul_nonneg ht ht
  have h3 := Int.mul_nonneg hb (show 0 <= m by omega)
  grind

theorem giantOdd (m b : Int) (hm : 2 <= m) (hb : 0 <= b) :
    0 < 2*b*m+6*b+7*m*m+9*m-12 := by
  have ht : 0 <= m-2 := by omega
  have h2 := Int.mul_nonneg ht ht
  have h3 := Int.mul_nonneg hb (show 0 <= m by omega)
  grind

#print axioms corankTwoTail
#print axioms centralEven
#print axioms centralOdd
#print axioms giantEven
#print axioms giantOdd
