import Std

/-- The cubic Lagrange interpolant at four distinct rational nodes. -/
def lagrange4 (l0 l1 l2 l3 m0 m1 m2 m3 x : ℚ) : ℚ :=
  m0 * (((x-l1)*(x-l2)*(x-l3)) / ((l0-l1)*(l0-l2)*(l0-l3))) +
  m1 * (((x-l0)*(x-l2)*(x-l3)) / ((l1-l0)*(l1-l2)*(l1-l3))) +
  m2 * (((x-l0)*(x-l1)*(x-l3)) / ((l2-l0)*(l2-l1)*(l2-l3))) +
  m3 * (((x-l0)*(x-l1)*(x-l2)) / ((l3-l0)*(l3-l1)*(l3-l2)))

/-- A cubic polynomial can prescribe arbitrary values on four distinct scalars. -/
theorem lagrange4_interpolates (l0 l1 l2 l3 m0 m1 m2 m3 : ℚ)
    (h01 : l0 ≠ l1) (h02 : l0 ≠ l2) (h03 : l0 ≠ l3)
    (h12 : l1 ≠ l2) (h13 : l1 ≠ l3) (h23 : l2 ≠ l3) :
    lagrange4 l0 l1 l2 l3 m0 m1 m2 m3 l0 = m0 ∧
    lagrange4 l0 l1 l2 l3 m0 m1 m2 m3 l1 = m1 ∧
    lagrange4 l0 l1 l2 l3 m0 m1 m2 m3 l2 = m2 ∧
    lagrange4 l0 l1 l2 l3 m0 m1 m2 m3 l3 = m3 := by
  have d0 : (l0-l1)*(l0-l2)*(l0-l3) ≠ 0 := by
    apply mul_ne_zero
    · exact mul_ne_zero (sub_ne_zero.mpr h01) (sub_ne_zero.mpr h02)
    · exact sub_ne_zero.mpr h03
  have d1 : (l1-l0)*(l1-l2)*(l1-l3) ≠ 0 := by
    apply mul_ne_zero
    · exact mul_ne_zero (sub_ne_zero.mpr (Ne.symm h01)) (sub_ne_zero.mpr h12)
    · exact sub_ne_zero.mpr h13
  have d2 : (l2-l0)*(l2-l1)*(l2-l3) ≠ 0 := by
    apply mul_ne_zero
    · exact mul_ne_zero (sub_ne_zero.mpr (Ne.symm h02)) (sub_ne_zero.mpr (Ne.symm h12))
    · exact sub_ne_zero.mpr h23
  have d3 : (l3-l0)*(l3-l1)*(l3-l2) ≠ 0 := by
    apply mul_ne_zero
    · exact mul_ne_zero (sub_ne_zero.mpr (Ne.symm h03)) (sub_ne_zero.mpr (Ne.symm h13))
    · exact sub_ne_zero.mpr (Ne.symm h23)
  constructor
  · simp [lagrange4, d0, d1, d2, d3]
  constructor
  · simp [lagrange4, d0, d1, d2, d3]
  constructor
  · simp [lagrange4, d0, d1, d2, d3]
  · simp [lagrange4, d0, d1, d2, d3]
