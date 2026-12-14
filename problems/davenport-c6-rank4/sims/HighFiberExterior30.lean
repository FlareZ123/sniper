import Lean

-- Integer bounds in the flat-coefficient / finite-difference obstruction.
-- All linear arithmetic is checked by omega; the polynomial arguments are in the proof text.
theorem highRange (p d D q : Nat) (hd : d <= D)
    (hp : 22*D+28 < p) (hq : 2*q+3+2*d = 3*p) :
    p <= q ∧ 5*p <= 4*q+1 ∧ 4*p < 3*q+3 := by omega

theorem repeatBudget (p d D q s mu : Nat) (hd : d <= D)
    (hp : 22*D+28 < p) (hq : 2*q+3+2*d=3*p)
    (hs : 2*s <= q-1 ∧ q-1 < 2*s+2)
    (hm : p <= mu+2+2*d) :
    1 <= s ∧ s < p ∧ s <= mu ∧ q+2*s <= 2*q-1 := by omega

theorem flatRepeatThreshold (p d e D q k s delta Delta : Nat)
    (hde : d+e <= D) (hp : 22*D+28 < p)
    (hq : 2*q+3+2*e=3*p) (hk : 2*k+3=3*p+2*d)
    (hs : 2*s <= q-1 ∧ q-1 < 2*s+2)
    (hd : delta <= 1+2*d) (hD : Delta <= 2+4*d) :
    delta+1 <= s ∧ 2*(p-s)+Delta <= k := by omega

theorem exteriorDefect (p D R b : Nat)
    (hp : 22*D+28 < p) (hR : R+2=p+D)
    (hb : p <= b+5) : R <= b+D+3 ∧ 10*(D+1)<b := by omega

theorem exteriorCountBound (D k l M N : Nat)
    (hk : k+l <= 9) (hm : M <= k*(D+1))
    (hn : N <= D+3) (hz : l=0 -> N=0) :
    M+N+1 <= 9*D+12 := by
  by_cases hl : l=0
  · have hM : k <= 9 := by omega
    have hMul := Nat.mul_le_mul_right (D+1) hM
    have hN := hz hl
    omega
  · have hM : k <= 8 := by omega
    have hMul := Nat.mul_le_mul_right (D+1) hM
    omega

theorem twoSmallDeficits (a b c d : Nat) (hab : a <= b) (hbc : b <= c)
    (h : a+b+c <= 2+4*d) : 3*(a+b) <= 4+8*d := by omega

theorem binomialBudgetContradiction (p D d q a b L : Nat)
    (hd : d <= D) (hp : 22*D+28 < p)
    (hq : 2*q+3+2*d=3*p)
    (hab : 3*(a+b) <= 4+8*d)
    (hl : L <= 9*D+12) :
    q+L+a+b+2 < 2*p := by omega

theorem deficitOneImprovement (p q a b L : Nat)
    (hp : 67 < p) (hq : 2*q+5=3*p)
    (hab : a+b <= 4) (hl : L <= 30) : q+L+a+b+2 < 2*p := by omega

theorem deficitOneSmoothed (p q a b L : Nat)
    (hp : 63 < p) (hq : 2*q+5=3*p)
    (hab : a+b <= 2) (hl : L <= 30) : q+L+a+b+2 < 2*p := by omega

theorem differenceRange (p t r L N : Nat)
    (_ht : 1 <= t) (hL : t+L < p) (_hr : t <= r)
    (hN : L+2 <= N) (hUpper : r+N <= p) :
    t+L < p ∧ r+(L+1)<p ∧ 1 <= L+1 := by omega

#print axioms highRange
#print axioms repeatBudget
#print axioms flatRepeatThreshold
#print axioms exteriorDefect
#print axioms exteriorCountBound
#print axioms twoSmallDeficits
#print axioms binomialBudgetContradiction
#print axioms deficitOneImprovement
#print axioms deficitOneSmoothed
#print axioms differenceRange
