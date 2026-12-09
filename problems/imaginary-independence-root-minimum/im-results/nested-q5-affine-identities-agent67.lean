import Lean

namespace NestedQ5Affine

variable {R : Type} [CommRing R]

def p4 (A B C D : R) : R :=
  1 + (A - 1) + (B - 1) + (C - 1) + (D - 1)
    + (A - 1) * (B - 1)
    + (B - 1) * (C - 1)
    + (C - 1) * (D - 1)

theorem p4_left (X B C D : R) :
    p4 X B C D = B * X + C * (B + D - 1) - B := by
  simp [p4, sub_eq_add_neg, mul_add, add_mul] <;> ac_rfl

theorem p4_innerLeft (A X C D : R) :
    p4 A X C D = (A + C - 1) * X + C * (D - 1) := by
  simp [p4, sub_eq_add_neg, mul_add, add_mul] <;> ac_rfl

theorem p4_innerRight (A B X D : R) :
    p4 A B X D = (B + D - 1) * X + B * (A - 1) := by
  simp [p4, sub_eq_add_neg, mul_add, add_mul] <;> ac_rfl

theorem p4_right (A B C X : R) :
    p4 A B C X = C * X + B * (A - 1) + C * (B - 1) := by
  simp [p4, sub_eq_add_neg, mul_add, add_mul] <;> ac_rfl

theorem union_affine (X V : R) : X + V - 1 = 1 * X + (V - 1) := by
  simp [sub_eq_add_neg] <;> ac_rfl

theorem join_affine (X V : R) : X * V = V * X + 0 := by
  simp [mul_comm]

def applyAffine (a b x : R) : R := a * x + b
def composeAffine (a b c d : R) : R × R := (a * c, a * d + b)

theorem composeAffine_correct (a b c d x : R) :
    applyAffine a b (applyAffine c d x) =
      applyAffine (composeAffine a b c d).1 (composeAffine a b c d).2 x := by
  simp [applyAffine, composeAffine, mul_add, mul_assoc, add_assoc] <;> ac_rfl

theorem composeAffine_slope_ne_zero
    (a b c d : R) (h : a * c ≠ 0) :
    (composeAffine a b c d).1 ≠ 0 := by
  simpa [composeAffine] using h

end NestedQ5Affine
