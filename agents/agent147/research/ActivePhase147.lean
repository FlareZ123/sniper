import Lean

namespace ActivePhase147

private theorem sqNonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hm := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

theorem twoColumnUniform (phi delta h M H : Rat)
    (hp : phi <= 1) (hd0 : 0 <= delta) (hd1 : delta <= 1/2)
    (hh : h = phi-delta) (hm : M = 1/2-delta*(1-phi))
    (hH : H = max phi (1-delta)) : M + 7*h/81 < 35*H/54 := by
  have hsq := sqNonneg (324*delta-77)
  have hbal : 1/2-delta^2+7*(1-2*delta)/81 < 35*(1-delta)/54 := by
    grind
  by_cases h1 : phi <= 1-delta
  · rw [Rat.max_def, ite_eq_left h1] at hH
    have hprod := Rat.mul_nonneg (a := 1-delta-phi) (b := delta+7/81) (by grind) (by grind)
    grind
  · rw [Rat.max_def, ite_eq_right h1] at hH
    have he : 1/2+7*(1-delta)/81 < 35/54 := by grind
    by_cases hc : delta+7/81 <= 35/54
    · have hp' := Rat.mul_nonneg (a := phi-(1-delta)) (b := 35/54-delta-7/81) (by grind) (by grind)
      grind
    · have hp' := Rat.mul_nonneg (a := 1-phi) (b := delta+7/81-35/54) (by grind) (by grind)
      grind

theorem twoColumnQ2M4 (phi delta h M H : Rat)
    (_hp : phi <= 1) (hd0 : 0 <= delta) (hd1 : delta <= 1/2)
    (hh : h = phi-delta) (hm : M = 1/2-delta*(1-phi))
    (hH : H = max phi (1-delta)) : M+h/16 <= 5*H/8 := by
  have hsq := sqNonneg (delta-1/4)
  have hbal : 1/2-delta^2+(1-2*delta)/16 <= 5*(1-delta)/8 := by grind
  by_cases h1 : phi <= 1-delta
  · rw [Rat.max_def, ite_eq_left h1] at hH
    have hprod := Rat.mul_nonneg (a := 1-delta-phi) (b := delta+1/16) (by grind) (by grind)
    grind
  · rw [Rat.max_def, ite_eq_right h1] at hH
    have hprod := Rat.mul_nonneg (a := phi-(1-delta)) (b := 5/8-delta-1/16) (by grind) (by grind)
    grind

theorem manyColumnsUniform (M H h : Rat) (hh : 0 < h)
    (hH : 2*h <= H) (hM : M+h/2 <= 5*(H+h)/9) :
    M+7*h/81 < 35*H/54 := by grind

theorem manyColumnsQ2M4 (M H h : Rat) (hh : 0 < h)
    (hH : 2*h <= H) (hM : M+h/2 <= 5*(H+h)/9) :
    M+h/16 < 5*H/8 := by grind

theorem sevenColumnsQ2M5 (M H h : Rat) (hh : 0 < h)
    (hH : 6*h <= H) (hM : M+h/2 <= 5*(H+h)/9) :
    M+5*h/16 < 5*H/8 := by grind

theorem largeQBudget (q r n : Rat) (hq : 6 <= q) (hr : r <= q)
    (hn : (r-5)/3 <= n) :
    q+(r-1)/2-(35/54)*(2*q+n) <= (7/81)*q := by grind

theorem shortHoleBudget (q r : Rat) (hq : 4 <= q) (hr : r <= 2) :
    q+(r-1)/2-(35/54)*(2*q-1) <= 0 := by grind

theorem ratioTransfer (M H h a q B C R L mu D : Rat)
    (ha : 0 < a) (_hq : 0 < q) (hR : 0 <= R) (hh : h=q*a)
    (hC : C-R*B <= L*q) (hmu : mu <= M+C*a) (hD : H+B*a <= D)
    (hM : M+L*h <= R*H) : mu <= R*D := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hC (show 0<=a by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hD hR
  have heq : L*q*a = L*h := by rw [hh, Rat.mul_assoc]
  grind

#print axioms twoColumnUniform
#print axioms twoColumnQ2M4
#print axioms manyColumnsUniform
#print axioms manyColumnsQ2M4
#print axioms sevenColumnsQ2M5
#print axioms largeQBudget
#print axioms shortHoleBudget
#print axioms ratioTransfer
end ActivePhase147
