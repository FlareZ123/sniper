import Lean

-- Only the integer/finite sign bookkeeping is formalized here.
-- Kneser, Hall, the interval argument, and the large width DP are analytic/executable.
theorem excessBudget (n E k : Nat) (h : 25*n - 60 + 5*E <= k)
    (hn : 60 <= 25*n) (hk : k < 25*n) : E <= 11 := by omega

theorem longestLarge (n a z : Nat) (hn : 35 <= n) (hz : z <= 2)
    (ha : 5*n + 7 <= 6*a + z) : 30 <= a := by omega

theorem longestSpansPrimeGap (n a z e m : Nat) (hz : z <= 2)
    (ha : 5*n + 7 <= 6*a + z) (hm : m = a+z+e+1) : 5*n < 7*m := by omega

theorem blockComplement (n a z e m q r : Int)
    (hs : 5*n+7 = a+z+5*q+r) (hm : m = a+z+e+1) :
    5*n-m-5*q = r-8-e := by omega

theorem twoLargeGapsImpossible (m d g1 g2 slack : Int)
    (hm : 28 <= m) (hd : d <= 12) (hg1 : m < g1) (hg2 : m < g2)
    (hs : slack <= m+d-5) (hg : g1-5+g2-5 <= slack) : False := by omega

theorem widthArithmetic (r d e w : Int) (he : 0 <= e)
    (hd : d <= r-8-e) (hw : r-5 <= w) : d <= w := by omega

theorem residualSign : ∀ b : Fin 5, b.val ≠ 0 →
    b.val = 1 ∨ b.val = 2 ∨ (5-b.val)%5 = 1 ∨ (5-b.val)%5 = 2 := by decide

theorem mixedLarge (n a z h : Nat) (hn : 35 <= n) (hz : z <= 2)
    (hh : h + 2 <= n) (ha : 5*n+7 <= 5*a+z+h) :
    30 <= a ∧ 5*n < 7*(a+z+1) := by omega

theorem mixedOnePowerFill (n e r m qgood qbad : Int)
    (hn : 35 <= n) (he : 0 <= e) (hr : r <= 20) (hb : qbad <= 20)
    (hm : m+5*(qgood+qbad) = 5*n+8+e-r) : n <= m+5*qgood := by omega

theorem mixedHigherPowerFill (n e r m qgood qbad : Int)
    (hn : 35 <= n) (he : 0 <= e) (hr : r <= 20) (hb : 5*qbad <= n-2)
    (hm : m+5*(qgood+qbad) = 5*n+8+e-r) : n <= m+5*qgood := by omega

#print axioms excessBudget
#print axioms longestLarge
#print axioms longestSpansPrimeGap
#print axioms blockComplement
#print axioms twoLargeGapsImpossible
#print axioms widthArithmetic
#print axioms residualSign
#print axioms mixedLarge
#print axioms mixedOnePowerFill
#print axioms mixedHigherPowerFill
