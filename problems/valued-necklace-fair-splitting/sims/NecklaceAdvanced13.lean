import Lean
namespace NecklaceAdvanced13

theorem centered_coin (p m : Rat) (h : 0 < p+m) :
    m/(p+m) * p - p/(p+m) * m = 0 := by
  have hn : p+m ≠ 0 := by grind
  have e1 : m/(p+m)*(p+m)=m := Rat.div_mul_cancel hn
  have e2 : p/(p+m)*(p+m)=p := Rat.div_mul_cancel hn
  have hc : (m/(p+m)*p-p/(p+m)*m)*(p+m)=0 := by grind
  have he := Rat.mul_eq_zero.mp hc
  grind

theorem coin_range (p m a R : Rat) (hp : 0 ≤ p) (hm : 0 ≤ m)
    (hs : p+m ≤ 1) (hR : 0 ≤ R) (ha : -R ≤ a ∧ a ≤ R) :
    -R ≤ p*a-(-m*a) ∧ p*a-(-m*a) ≤ R := by
  have h0 : 0 ≤ p+m := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left ha.1 h0
  have h2 := Rat.mul_le_mul_of_nonneg_left ha.2 h0
  have h3 := Rat.mul_le_mul_of_nonneg_right hs hR
  grind

theorem balance_composes (H a b z w : Int) (ha : 0 < a) (hb : 0 < b)
    (hl : a*z-a < H) (hu : H < a*z+a)
    (gl : b*w-b < z) (gu : z < b*w+b) :
    a*b*w-a*b < H ∧ H < a*b*w+a*b := by
  have zl : b*w-b+1 ≤ z := by omega
  have zu : z ≤ b*w+b-1 := by omega
  have m1 := Int.mul_le_mul_of_nonneg_left zl (Int.le_of_lt ha)
  have m2 := Int.mul_le_mul_of_nonneg_left zu (Int.le_of_lt ha)
  grind

theorem bounded_square (l u x : Rat) (hl : l ≤ x) (hu : x ≤ u) :
    x*x ≤ (l+u)*x-l*u := by
  have p := Rat.mul_nonneg (show 0 ≤ x-l by grind) (show 0 ≤ u-x by grind)
  grind

theorem popoviciu_scalar (l u : Rat) : -4*l*u ≤ (u-l)*(u-l) := by
  have p := Rat.mul_nonneg (show 0 ≤ if 0 ≤ u+l then u+l else -(u+l) by split <;> grind)
    (show 0 ≤ if 0 ≤ u+l then u+l else -(u+l) by split <;> grind)
  by_cases h : 0 ≤ u+l
  · simp [h] at p
    grind
  · simp [h] at p
    grind

#print axioms centered_coin
#print axioms coin_range
#print axioms balance_composes
#print axioms bounded_square
#print axioms popoviciu_scalar
end NecklaceAdvanced13
