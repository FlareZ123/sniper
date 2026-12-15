import Std.Tactic

namespace ReciprocalBoundary69

-- The real centered Taylor disk comparison in the Pringsheim obstruction.
theorem centeredDisk (c L x y : Rat)
    (h : x*x+y*y < 2*(c+L)*x) :
    (c+L-x)*(c+L-x)+y*y < (c+L)*(c+L) := by
  grind

-- Explicit admissible center for any rightward displacement x>0.
theorem centerExists (L x y : Rat) (hL : 0 < L) (hx : 0 < x) :
    let c := (x*x+y*y)/(2*x)+1
    0 < c ∧ x*x+y*y < 2*(c+L)*x := by
  dsimp
  have hxx : 0 ≤ x*x := Rat.mul_nonneg (Rat.le_of_lt hx) (Rat.le_of_lt hx)
  have hyy : 0 ≤ y*y := by
    rcases Rat.le_total (a := 0) (b := y) with hy | hy
    · exact Rat.mul_nonneg hy hy
    · have hny : 0 ≤ -y := by grind
      have hh := Rat.mul_nonneg hny hny
      grind
  have hd : 0 < 2*x := by grind
  have hn : 0 ≤ x*x+y*y := by grind
  have hne : 2*x ≠ 0 := by grind
  have hmul : (x*x+y*y)/(2*x)*(2*x) = x*x+y*y := Rat.div_mul_cancel hne
  have hdiv : 0 ≤ (x*x+y*y)/(2*x) := by
    by_cases h : 0 ≤ (x*x+y*y)/(2*x)
    · exact h
    · have hlt : (x*x+y*y)/(2*x) < 0 := by grind
      have hh := Rat.mul_lt_mul_of_pos_right hlt hd
      grind
  have hpos := Rat.mul_lt_mul_of_pos_right (show 0 < 1+L by grind) hd
  grind

-- Robustness of the leading normalized determinant AD-BC=1.
theorem normalizedDet (A B C D : Rat)
    (ha1 : -(17/16) ≤ A) (_ha2 : A ≤ -(15/16))
    (hb : 15/16 ≤ B) (hc : C ≤ -(31/16))
    (hd1 : 15/16 ≤ D) (hd2 : D ≤ 17/16) :
    0 < A*D-B*C := by
  have hd : 0 ≤ D := by grind
  have hb0 : 0 ≤ B := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right ha1 hd
  have h2 := Rat.mul_le_mul_of_nonneg_left hd2 (by decide +kernel : (0 : Rat) ≤ 17/16)
  have h3 := Rat.mul_le_mul_of_nonneg_left hc hb0
  have h4 := Rat.mul_le_mul_of_nonneg_right hb (by decide +kernel : (0 : Rat) ≤ 31/16)
  grind

theorem beta2DerivativeMargin : (2/3 : Rat)+(3/4)*(-9/2+2/9+2/3) < 0 := by decide +kernel

theorem intervalLength : (1 : Rat)+600*(1/1000)=8/5 := by decide +kernel

#print axioms centeredDisk
#print axioms centerExists
#print axioms normalizedDet
#print axioms beta2DerivativeMargin
#print axioms intervalLength
end ReciprocalBoundary69
