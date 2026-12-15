import Lean

set_option maxHeartbeats 1000000

-- All quantities below are rational averages, not assumed integral.
theorem boxLower (a b c h : Rat)
    (ha₁ : -h ≤ a) (ha₂ : a ≤ h)
    (hb₁ : -h ≤ b) (hb₂ : b ≤ h)
    (hc₁ : -h ≤ c) (hc₂ : c ≤ h) :
    -(h*h) ≤ a*b+a*c+b*c := by
  by_cases hs : 0 ≤ b+c
  · have h1 : 0 ≤ (a+h)*(b+c) := Rat.mul_nonneg (by grind) hs
    have h2 : 0 ≤ (h-b)*(h-c) := Rat.mul_nonneg (by grind) (by grind)
    grind
  · have h1 : 0 ≤ (h-a)*(-(b+c)) := Rat.mul_nonneg (by grind) (by grind)
    have h2 : 0 ≤ (h+b)*(h+c) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem scalarRewrite (K w p q r : Rat) :
    4*(K*K-K*(p+q+r)+p*q+p*r+q*r-K*w+w*w-w) =
    (K-2*w)*(K-2*w)-4*w+(2*p-K)*(2*q-K)+(2*p-K)*(2*r-K)+(2*q-K)*(2*r-K) := by
  grind

theorem marginRewrite (m w s δ : Rat)
    (hδ : δ=2*m-3*s-3*w-1) :
    (m-w)*(m-w+s)-w = (m-w-1)*(m-w-1)+s*(m-w+3)+δ := by
  grind

#print axioms boxLower
#print axioms scalarRewrite
#print axioms marginRewrite

def projectedE (K w p q r : Rat) : Rat :=
  K*K-K*(p+q+r)+p*q+p*r+q*r-K*w+w*w-w

theorem projectedMargin (K w p q r m n : Rat)
    (hn : n=3*(K+w)+1)
    (hp₁ : m ≤ p) (hp₂ : p ≤ K-m)
    (hq₁ : m ≤ q) (hq₂ : q ≤ K-m)
    (hr₁ : m ≤ r) (hr₂ : r ≤ K-m) :
    (m-w-1)*(m-w-1)+(K-2*m)*(m-w+3)+(8*m-n) ≤ projectedE K w p q r := by
  have hbox := boxLower (2*p-K) (2*q-K) (2*r-K) (K-2*m)
    (by grind) (by grind) (by grind) (by grind) (by grind) (by grind)
  have he := scalarRewrite K w p q r
  have hf : (K-2*w)*(K-2*w)-(K-2*m)*(K-2*m) = 4*(m-w)*(K-m-w) := by grind
  have hmargin := marginRewrite m w (K-2*m) (8*m-n) (by grind)
  have hbound : (m-w)*(m-w+(K-2*m))-w ≤ K*K-K*(p+q+r)+p*q+p*r+q*r-K*w+w*w-w := by grind
  unfold projectedE
  grind

theorem positiveGap (K w p q r m n : Rat)
    (hn : n=3*(K+w)+1) (hw : 0 ≤ w) (hdelta : 0 ≤ 8*m-n)
    (hp₁ : m ≤ p) (hp₂ : p ≤ K-m)
    (hq₁ : m ≤ q) (hq₂ : q ≤ K-m)
    (hr₁ : m ≤ r) (hr₂ : r ≤ K-m) :
    8*m-n ≤ projectedE K w p q r := by
  have hm := projectedMargin K w p q r m n hn hp₁ hp₂ hq₁ hq₂ hr₁ hr₂
  have hs : 0 ≤ K-2*m := by grind
  have hx : 0 ≤ m-w+3 := by grind
  have hprod := Rat.mul_nonneg hs hx
  have hsq : 0 ≤ (m-w-1)*(m-w-1) := by
    by_cases h : 0 ≤ m-w-1
    · exact Rat.mul_nonneg h h
    · have hneg : 0 ≤ -(m-w-1) := by grind
      have := Rat.mul_nonneg hneg hneg
      grind
  grind

#print axioms projectedMargin
#print axioms positiveGap

theorem projectedZero (K w p q r m n : Rat)
    (hn : n=3*(K+w)+1) (hw : 0 ≤ w) (hdelta : 0 ≤ 8*m-n)
    (hp₁ : m ≤ p) (hp₂ : p ≤ K-m)
    (hq₁ : m ≤ q) (hq₂ : q ≤ K-m)
    (hr₁ : m ≤ r) (hr₂ : r ≤ K-m)
    (he : projectedE K w p q r ≤ 0) :
    n=16 ∧ m=2 ∧ K=4 ∧ w=1 ∧ p=2 ∧ q=2 ∧ r=2 := by
  have hm := projectedMargin K w p q r m n hn hp₁ hp₂ hq₁ hq₂ hr₁ hr₂
  have hs : 0 ≤ K-2*m := by grind
  have hx : 0 < m-w+3 := by grind
  have hprod := Rat.mul_nonneg hs (Rat.le_of_lt hx)
  have hsq : 0 ≤ (m-w-1)*(m-w-1) := by
    by_cases h : 0 ≤ m-w-1
    · exact Rat.mul_nonneg h h
    · have hneg : 0 ≤ -(m-w-1) := by grind
      have := Rat.mul_nonneg hneg hneg
      grind
  have hz : (m-w-1)*(m-w-1)=0 := by grind
  have hprodZ : (K-2*m)*(m-w+3)=0 := by grind
  have hsZ : K-2*m=0 := by grind
  have hxZ : m-w-1=0 := by grind
  grind

#print axioms projectedZero
