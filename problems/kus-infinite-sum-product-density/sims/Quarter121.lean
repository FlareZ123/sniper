import Std

namespace Quarter121

theorem square_nonneg (z : Int) : 0 ≤ z*z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- Exact integer-scaled pointwise bound behind the arithmetic sign barrier.
theorem cross_product_lower (k H x y e : Int)
    (_hk : 0 ≤ k) (hH0 : 0 ≤ H) (_hHk : H ≤ k)
    (hx0 : 0 ≤ x) (hxh : x ≤ H)
    (hy0 : 0 ≤ y) (hyh : y ≤ k-H)
    (_he0 : 0 ≤ e) (he1 : 2*H-k ≤ e) (he2 : k-2*H ≤ e) :
    2*k*(x+y)-k*k-2*k*e ≤ 4*x*y := by
  have p := Int.mul_nonneg (show 0 ≤ H-x by omega) (show 0 ≤ k-H-y by omega)
  have q1 : 0 ≤ e + (2*H-k) := by omega
  have q2 : 0 ≤ e - (2*H-k) := by omega
  have q3 : 0 ≤ k + (y-x) := by omega
  have q4 : 0 ≤ k - (y-x) := by omega
  have b1 := Int.mul_nonneg q1 q3
  have b2 := Int.mul_nonneg q2 q4
  have sq : 0 ≤ (2*H-k)*(2*H-k) := square_nonneg _
  grind

-- A simpler endpoint proof when the two local supports do not meet.
theorem separated_support (k H x y e : Int)
    (hx : x ≤ H) (hy : y ≤ k-H)
    (he1 : 2*H-k ≤ e) (he2 : k-2*H ≤ e)
    (hsep : x = 0 ∨ y = 0) :
    2*(x+y) ≤ k+e := by
  rcases hsep with h | h <;> omega

-- Cardinality ceiling, including the integer improvement for odd m.
theorem quarter_cardinality (m i : Int) : 4*i*(m-i) ≤ m*m := by
  have h := square_nonneg (m-2*i)
  grind

theorem odd_cardinality (m i t : Int) (hm : m = 2*t+1) :
    4*i*(m-i) ≤ m*m-1 := by
  have h : m-2*i ≠ 0 := by omega
  have hs : 1 ≤ (m-2*i)*(m-2*i) := by
    rcases (show m-2*i ≤ -1 ∨ 1 ≤ m-2*i by omega) with hh | hh
    · have h1 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ -(m-2*i) by omega) (show 0 ≤ -(m-2*i) by omega)
      grind
    · have h1 := Int.mul_le_mul_of_nonneg_right hh (show 0 ≤ m-2*i by omega)
      grind
  grind

#print axioms cross_product_lower
#print axioms separated_support
#print axioms quarter_cardinality
#print axioms odd_cardinality
end Quarter121
