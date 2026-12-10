import Lean
import Std

/-! Rational algebra behind the primitive-aware compensation lemma. -/

theorem primitiveProduct (h d x v A C : Rat)
    (_hh : 0 ≤ h) (hd : 0 ≤ d) (hx : 0 ≤ x) (hv : 0 ≤ v)
    (ha : h+d*x ≤ A) (hc : h+d*v ≤ C) :
    (h+d*x)*(h+d*v)+h*(A-(h+d*x)+C-(h+d*v)) ≤ A*C := by
  have ha0 : 0 ≤ A-(h+d*x) := by grind
  have hc0 : 0 ≤ C-(h+d*v) := by grind
  have p1 := Rat.mul_nonneg ha0 hc0
  have p2 := Rat.mul_nonneg (Rat.mul_nonneg hd hx) hc0
  have p3 := Rat.mul_nonneg (Rat.mul_nonneg hd hv) ha0
  grind

theorem primitiveYoung (a b p : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (_hp : 0 ≤ p)
    (hab : p*p ≤ a*b) : 2*p ≤ a+b := by
  by_cases hn : 2*p ≤ a+b
  · exact hn
  · exfalso
    have h1 : 0 < 2*p-(a+b) := by grind
    have h2 : 0 < 2*p+(a+b) := by grind
    have h3 := Rat.mul_pos h1 h2
    have hd : 0 ≤ (a-b)*(a-b) := by
      by_cases h : 0 ≤ a-b
      · exact Rat.mul_nonneg h h
      · have h' : 0 ≤ -(a-b) := by grind
        have hh := Rat.mul_nonneg h' h'
        grind
    grind

theorem primitiveCovariance (h d x v A C J a b p : Rat)
    (hh : 0 ≤ h) (hd : 0 ≤ d) (hd1 : d ≤ 1) (hx : 0 ≤ x) (hv : 0 ≤ v)
    (ha : h+d*x ≤ A) (hc : h+d*v ≤ C)
    (_hp : 0 ≤ p) (hpxv : p ≤ x*v) (hjp : J ≤ p)
    (hyoung : 2*p ≤ a+b) :
    2*(A*C-J) ≥ (2*h*A-h^2-(1-d^2)*a)+(2*h*C-h^2-(1-d^2)*b) := by
  have hprod := primitiveProduct h d x v A C hh hd hx hv ha hc
  have hxp : 0 ≤ x*v-p := by grind
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg hd hd) hxp
  have hp1 : 0 ≤ 1-d := by grind
  have hp2 : 0 ≤ 1+d := by grind
  have hp3 := Rat.mul_nonneg hp1 hp2
  have hdd : 0 ≤ 1-d*d := by grind
  have hyy : 0 ≤ a+b-2*p := by grind
  have h2 := Rat.mul_nonneg hdd hyy
  grind

theorem primitiveImproves (h d x a A : Rat)
    (hh : 0 ≤ h) (hd : 0 ≤ d) (hd1 : d ≤ 1) (hx : 0 ≤ x)
    (ha : a ≤ x) (hA : h+d*x ≤ A) :
    h^2+2*h*d*x-(1-d^2)*x^2 ≤ 2*h*A-h^2-(1-d^2)*x*a := by
  have hA0 : 0 ≤ A-h-d*x := by grind
  have h20 : 0 ≤ (2:Rat) := by decide
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg h20 hh) hA0
  have hp1 : 0 ≤ 1-d := by grind
  have hp2 : 0 ≤ 1+d := by grind
  have hp3 := Rat.mul_nonneg hp1 hp2
  have hdd : 0 ≤ 1-d*d := by grind
  have hxa : 0 ≤ x-a := by grind
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg hdd hx) hxa
  grind

#print axioms primitiveProduct
#print axioms primitiveYoung
#print axioms primitiveCovariance
#print axioms primitiveImproves
