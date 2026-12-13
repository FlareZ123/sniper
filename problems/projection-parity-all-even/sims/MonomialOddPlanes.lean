import Std

theorem translationClassBound (L D C : Int)
    (hD : 2*D <= 3*L*(L-1))
    (hC : 3*C = 3*L*(2*L-1)-2*D) : L*L <= C := by
  have h1 : 3*L*(2*L-1) - 3*L*(L-1) = 3*(L*L) := by
    grind
  omega

theorem baseFactor (m : Int) (hm : 8 <= m) :
    64*(m-1)*(m-2) >= 42*m*m := by
  have h : 0 <= (m-8)*(22*m-16) := by
    apply Int.mul_nonneg <;> omega
  grind

theorem layerFactor (L : Int) (hL : 1 <= L) :
    25*L*L >= (4*L+1)*(4*L+1) := by
  have h : 0 <= (L-1)*(9*L+1) := by
    apply Int.mul_nonneg <;> omega
  grind

theorem apTwoShifts (d : Int) (hd : 0 < d) (i j k : Int)
    (hi : 0 <= i) (hk : k <= 2*d)
    (hij : j = i+d) (hjk : k=j+d) : i=0 ∧ j=d ∧ k=2*d := by omega

#print axioms translationClassBound
#print axioms baseFactor
#print axioms layerFactor
#print axioms apTwoShifts
