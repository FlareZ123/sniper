import Lean

/- Integer scalar checks for the conditional rank-one cutoff.
The additive-combinatorial reductions are in the manuscript. -/

theorem lengthSquare (g q r : Int) (_hg : 0 < g) (_hq : 0 ≤ q)
    (_hr : 0 ≤ r) (_hrg : r ≤ g) :
    4*g*(g*q*(q+1)+2*r*(q+1)) ≤ (2*(g*q+r)+g)^2 := by
  have hs : 0 ≤ (g-2*r)*(g-2*r) := by
    by_cases h : 0 ≤ g-2*r
    · exact Int.mul_nonneg h h
    · have hp := Int.mul_nonneg (show 0 ≤ 2*r-g by omega) (show 0 ≤ 2*r-g by omega)
      grind
  grind

theorem fiveLevels (x y ell : Int) (_hx : 0 ≤ x) (_hy : 0 ≤ y)
    (_hell : 0 ≤ ell) :
    10*(2*x+y) - 15*ell ≤
      3*(6*x+2*y+max (2*x) (2*y)-5*ell) := by
  by_cases h : 2*x ≤ 2*y
  · rw [Int.max_eq_right h]
    omega
  · rw [Int.max_eq_left (show 2*y ≤ 2*x by omega)]
    omega

theorem periodAverage (x y h ell a b : Int)
    (ha : 2*x-ell ≤ a) (hb : 2*y-ell ≤ b)
    :
    x+y-ell ≤ max h (a+b-h) := by
  by_cases h1 : h ≤ a+b-h
  · rw [Int.max_eq_right h1]
    omega
  · rw [Int.max_eq_left (show a+b-h ≤ h by omega)]
    omega

theorem oddLiftLarge (m h a k : Int)
    (hm : h ≤ m) (hh : 128 ≤ h) (ha : 0 ≤ a) (hk : 0 ≤ k)
    (hcap : 4*a ≤ h) (hkcap : 4*k ≤ h) :
    m*m+2*m+5 < 4*h+(m-a-k)^2+2*h*(m-a-k) := by
  have h1 : 0 ≤ h-a-k-1 := by omega
  have h2 := Int.mul_nonneg (show 0 ≤ m-h by omega) h1
  have h3 := Int.mul_nonneg (show 0 ≤ h by omega) (show 0 ≤ h-2*(a+k) by omega)
  have h4 : 0 ≤ (a+k)*(a+k) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem greedyUpdateMonotone (z t d : Int) (_hz : 0 ≤ z) (ht : z ≤ t)
    (hd : t ≤ d) :
    d*z+z*(t-z+1) ≤ d*(z+1)+(z+1)*(t-z) := by grind

theorem smoothMonotone (b c q : Int) (_hb : 0 ≤ b) (hbc : b ≤ c) (hq : 0 ≤ q) :
    b*(4*c+q) ≤ c*(4*b+q) := by
  have h := Int.mul_nonneg (show 0 ≤ c-b by omega) hq
  grind

theorem vosperRatioMonotone (b c q k : Int) (hb : 1 ≤ b) (hbc : b ≤ c)
    (hq : 0 ≤ q) (hk : 0 ≤ k) :
    b*(b-1)*(16*c*c+q*c+k) ≤ c*(c-1)*(16*b*b+q*b+k) := by
  have h1 := Int.mul_nonneg (show 0 ≤ b by omega) (show 0 ≤ c by omega)
  have h2 := Int.mul_nonneg h1 (show 0 ≤ c-b by omega)
  have h3 := Int.mul_nonneg h2 (show 0 ≤ 16+q by omega)
  have h4 := Int.mul_nonneg (show 0 ≤ c-b by omega) (show 0 ≤ c+b-1 by omega)
  have h5 := Int.mul_nonneg h4 hk
  grind

#print axioms lengthSquare
#print axioms fiveLevels
#print axioms periodAverage
#print axioms oddLiftLarge
#print axioms greedyUpdateMonotone
#print axioms smoothMonotone
#print axioms vosperRatioMonotone
