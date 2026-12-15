import Lean

namespace AllOrbit147

theorem tailIncrement (w B b b' d : Rat) (hd : 0 <= d)
    (hb : b = min B b') (hw : w <= B+d) :
    min (b'-b) (max 0 (w-b)) <= d := by
  by_cases h : B <= b'
  · rw [Rat.min_def, ite_eq_left h] at hb
    have h1 : max 0 (w-b) <= d := by
      rw [Rat.max_def]
      split <;> grind
    rw [Rat.min_def]
    split <;> grind
  · rw [Rat.min_def, ite_eq_right h] at hb
    rw [Rat.min_def]
    split <;> grind

theorem lowCostTransfer (h a C L : Rat)
    (hh0 : 0 < h) (hh1 : h <= 1) (ha : 0 <= a) (hC : a < C)
    (h1 : L <= C+a) : h*L < C+a*h*h ∨ h=1 := by
  by_cases he : h=1
  · exact Or.inr he
  · left
    have hhp : h < 1 := by grind
    have hp : 0 < (1-h)*(C-a*h) := Rat.mul_pos (by grind) (by
      have hm := Rat.mul_le_mul_of_nonneg_left hh1 ha
      grind)
    have hl := Rat.mul_le_mul_of_nonneg_left h1 (show 0 <= h by grind)
    grind

theorem lowCostKTwo (x s C : Rat)
    (hx : 38/21 <= x) (hs : 7/40 <= s) (hs' : s <= 1/2)
    (hC : C < 13/60) : C < x*s*(1-s) := by
  have h1 : 0 <= (s-7/40)*(1-s-7/40) := Rat.mul_nonneg (by grind) (by grind)
  have hs2 : (7/40)*(33/40) <= s*(1-s) := by grind
  have hs0 : 0 <= s*(1-s) := Rat.mul_nonneg (by grind) (by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right hx hs0
  have h3 := Rat.mul_le_mul_of_nonneg_left hs2 (show 0 <= (38/21:Rat) by grind)
  grind

theorem lowCostKOne (x s C : Rat)
    (hx : 20/21 <= x) (hs : 7/20 <= s) (hs' : s <= 1/2)
    (hC : C < 13/60) : C < x*s*(1-s) := by
  have h1 : 0 <= (s-7/20)*(1-s-7/20) := Rat.mul_nonneg (by grind) (by grind)
  have hs2 : (7/20)*(13/20) <= s*(1-s) := by grind
  have hs0 : 0 <= s*(1-s) := Rat.mul_nonneg (by grind) (by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right hx hs0
  have h3 := Rat.mul_le_mul_of_nonneg_left hs2 (show 0 <= (20/21:Rat) by grind)
  grind

theorem lowCostInterpolate (x R q C s s0 : Rat)
    (hx : 0 <= x) (hs : 0 <= s) (hs0 : s <= s0) (hpos : 0 < s0)
    (h0 : C < R*q*s0) (h1 : C < x*s0*(1-s0)) :
    C < x*s*(1-s)+R*q*(s0-s) := by
  have hdiff : 0 <= x*s*s0*(s0-s) := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hx hs) (by grind)) (by grind)
  have h0w := Rat.mul_le_mul_of_nonneg_right (show C <= R*q*s0 by grind) (show 0 <= s0-s by grind)
  have h1w := Rat.mul_le_mul_of_nonneg_right (show C <= x*s0*(1-s0) by grind) hs
  have hslt : C*s0 < (x*s*(1-s)+R*q*(s0-s))*s0 := by
    by_cases h : s=0
    · have hlt := Rat.mul_lt_mul_of_pos_right h0 hpos
      grind
    · have hlt := Rat.mul_lt_mul_of_pos_right h1 (show 0 < s by grind)
      grind
  by_cases hn : C < x*s*(1-s)+R*q*(s0-s)
  · exact hn
  · have hbad := Rat.mul_le_mul_of_nonneg_right (show x*s*(1-s)+R*q*(s0-s) <= C by grind) (show 0 <= s0 by grind)
    grind

theorem highCostTransfer (delta e A B R c V mu D : Rat)
    (hd : 0 <= delta) (he : 0 <= e) (he' : e <= delta/2)
    (_hV : 0 <= V) (hc : 0 <= R-c) (_hB : B <= 1/6)
    (hA : (R-1/4)/2 < A-2*c*B) (hc' : 1/2 <= c)
    (hV' : V <= c/2)
    (hm : mu-R*D <= -delta*(A-2*c*B)+(R-c+V)*e) :
    mu <= R*D := by
  have h1 := Rat.mul_le_mul_of_nonneg_right (show R-c+V <= R-1/4 by grind) he
  have h2 := Rat.mul_le_mul_of_nonneg_left he' (show 0 <= R-1/4 by grind)
  have h3 := Rat.mul_le_mul_of_nonneg_right (show (R-1/4)/2 <= A-2*c*B by grind) hd
  grind

theorem extendedActiveBudget (q m n : Rat)
    (hq : 50 <= q) (hm : m <= 13*q/5) (hn : (m-q-6)/3 <= n) :
    (q+m-2)/2-(1999/3000)*(2*q+n) <= (3/25)*q := by grind

theorem extendedActiveTwo (phi delta h M H : Rat)
    (hp : phi <= 1) (hd0 : 0 <= delta) (hd1 : delta <= 1/2)
    (hh : h = phi-delta) (hm : M = 1/2-delta*(1-phi))
    (hH : H = max phi (1-delta)) : M+3*h/25 < 1999*H/3000 := by
  have hsq : 0 <= (6000*delta-1279)^2 := by
    by_cases h : 0 <= 6000*delta-1279
    · have hh := Rat.mul_nonneg h h
      grind
    · have h' : 0 <= -(6000*delta-1279) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have hbal : 1/2-delta^2+3*(1-2*delta)/25 < 1999*(1-delta)/3000 := by grind
  by_cases h1 : phi <= 1-delta
  · rw [Rat.max_def, ite_eq_left h1] at hH
    have hprod := Rat.mul_nonneg (a := 1-delta-phi) (b := delta+3/25) (by grind) (by grind)
    grind
  · rw [Rat.max_def, ite_eq_right h1] at hH
    have he : 1/2+3*(1-delta)/25 < 1999/3000 := by grind
    by_cases hc : delta+3/25 <= 1999/3000
    · have hp' := Rat.mul_nonneg (a := phi-(1-delta)) (b := 1999/3000-delta-3/25) (by grind) (by grind)
      grind
    · have hp' := Rat.mul_nonneg (a := 1-phi) (b := delta+3/25-1999/3000) (by grind) (by grind)
      grind

#print axioms tailIncrement
#print axioms lowCostTransfer
#print axioms lowCostKTwo
#print axioms lowCostKOne
#print axioms lowCostInterpolate
#print axioms highCostTransfer
#print axioms extendedActiveBudget
#print axioms extendedActiveTwo

end AllOrbit147
