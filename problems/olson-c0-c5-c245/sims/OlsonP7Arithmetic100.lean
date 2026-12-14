import Lean

-- Specialization of the general-prime structural arithmetic to p=7.
-- The group argument and finite quotient-width certificate are not formalized.
theorem p7Budget (n E k : Nat) (h : 49*n - 210 + 7*E <= k)
    (hn : 210 <= 49*n) (hk : k < 49*n) : E <= 29 := by omega

theorem p7Long (n a z : Nat) (hn : 77 <= n) (hz : z <= 4)
    (ha : 7*n+11 <= 8*a+z) : 66 <= a ∧ 7*n < 9*(a+z+1) := by omega

theorem p7MixedLong (n a z h : Nat) (hn : 77 <= n) (hz : z <= 4)
    (hh : h+2 <= n) (ha : 7*n+11 <= 7*a+z+h) :
    66 <= a ∧ 7*n < 9*(a+z+1) := by omega

theorem p7Gap (n a z e m q r : Int)
    (hs : 7*n+11 = a+z+7*q+r) (hm : m = a+z+e+1) :
    7*n-m-7*q = r-12-e := by omega

theorem p7SingleGap (m d g1 g2 slack : Int)
    (hm : 67 <= m) (hd : d <= 30) (hg1 : m < g1) (hg2 : m < g2)
    (hs : slack <= m+d-7) (hg : g1-7+g2-7 <= slack) : False := by omega

theorem p7PeriodOnePower (n e r m qgood qbad : Int)
    (hn : 77 <= n) (he : 0 <= e) (hr : r <= 42) (hb : qbad <= 42)
    (hm : m+7*(qgood+qbad)=7*n+12+e-r) : n<=m+7*qgood := by omega

theorem p7PeriodHigherPower (n e r m qgood qbad : Int)
    (hn : 77 <= n) (he : 0 <= e) (hr : r <= 42) (hb : 7*qbad<=n-2)
    (hm : m+7*(qgood+qbad)=7*n+12+e-r) : n<=m+7*qgood := by omega

theorem p7Peel (r b : Nat) (hr : 13 <= r) (hb : b <= 6) :
    6 <= r-b ∧ b <= r/2 := by omega

theorem p7SoundnessContradiction (r e w : Int) (he : 0 <= e)
    (hw : r-12 <= w) (hc : w <= r-13-e) : False := by omega

theorem p7Signs : ∀ b : Fin 7, b.val ≠ 0 →
    (1 <= b.val ∧ b.val <= 3) ∨ (1 <= (7-b.val)%7 ∧ (7-b.val)%7 <= 3) := by decide

#print axioms p7Budget
#print axioms p7Long
#print axioms p7MixedLong
#print axioms p7Gap
#print axioms p7SingleGap
#print axioms p7PeriodOnePower
#print axioms p7PeriodHigherPower
#print axioms p7Peel
#print axioms p7SoundnessContradiction
#print axioms p7Signs
