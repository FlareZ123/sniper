import Lean

namespace ZhaiFeedbackMonotoneAgent44

/-- The phase-free feedback difference is decreasing whenever the feedback
    has Lipschitz constant strictly below the target ratio. -/
theorem feedbackDifferenceMonotone
    (U : Rat -> Rat) (L R x y : Rat)
    (hxy : x <= y) (hLR : L < R)
    (hlip : U y - U x <= L*(y-x)) :
    U y - R*y <= U x - R*x := by
  have hdy : 0 <= y-x := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right (show L <= R by grind) hdy
  grind

/-- In the range q+2 <= m <= 2q+1, the exact feedback Lipschitz
    coefficient (m-q-1)/(2m) is strictly below 1/4. -/
theorem zhaiFeedbackCoefficient (q m : Rat)
    (hq : 3 <= q) (hlo : q+2 <= m) (hhi : m <= 2*q+1) :
    (m-q-1)/(2*m) < 1/4 := by
  have hm : 0 < m := by grind
  have hden : 0 < 2*m := by grind
  have hnum : m-q-1 < (1/4)*(2*m) := by grind
  exact (Rat.div_lt_iff hden).2 hnum

/-- The target Zhai ratio R_q is uniformly above 1/4. -/
theorem zhaiTargetAboveQuarter (q : Rat) (hq : 3 <= q) :
    1/4 < 2/3-1/(6*q*q) := by
  have hq0 : 0 < q := by grind
  have hq2 : 0 < q*q := Rat.mul_pos hq0 hq0
  have h3q' : 3*3 <= 3*q := Rat.mul_le_mul_of_nonneg_left (a := 3) (b := q) (c := 3) hq (by decide)
  have h3q : 9 <= 3*q := by grind
  have hqSq : 3*q <= q*q := Rat.mul_le_mul_of_nonneg_right (a := 3) (b := q) (c := q) hq (Rat.le_of_lt hq0)
  have hqSq9 : 9 <= q*q := by
    calc
      9 <= 3*q := h3q
      _ <= q*q := hqSq
  have hden : 0 < 6*q*q := by grind
  have hnum : (1/4)*(6*q*q) < 4*q*q-1 := by grind
  have h : 1/4 < (4*q*q-1)/(6*q*q) := (Rat.lt_div_iff hden).2 hnum
  have heq : (4*q*q-1)/(6*q*q) = 2/3-1/(6*q*q) := by grind
  rw [heq] at h
  exact h

/-- Combining the two exact scalar bounds justifies substitution of any
    nonnegative diameter lower form into U(D)-R_q D. -/
theorem zhaiFeedbackSubstitution
    (U : Rat -> Rat) (q m x y : Rat)
    (hq : 3 <= q) (hlo : q+2 <= m) (hhi : m <= 2*q+1)
    (hxy : x <= y)
    (hlip : U y-U x <= ((m-q-1)/(2*m))*(y-x)) :
    U y-(2/3-1/(6*q*q))*y <= U x-(2/3-1/(6*q*q))*x := by
  have hL := zhaiFeedbackCoefficient q m hq hlo hhi
  have hR := zhaiTargetAboveQuarter q hq
  have hLR : (m-q-1)/(2*m) < 2/3-1/(6*q*q) := by grind
  exact feedbackDifferenceMonotone U ((m-q-1)/(2*m)) (2/3-1/(6*q*q)) x y hxy hLR hlip

#print axioms feedbackDifferenceMonotone
#print axioms zhaiFeedbackCoefficient
#print axioms zhaiTargetAboveQuarter
#print axioms zhaiFeedbackSubstitution

end ZhaiFeedbackMonotoneAgent44
