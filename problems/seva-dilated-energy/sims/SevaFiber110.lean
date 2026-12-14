import Std

-- Algebraic core of the sharp three-length inequality. Positive parts
-- have been eliminated by the indicated order cases in the manuscript.

theorem first_case_identity (c x y : Int) :
  15*(c+y+c+x)*(c+y)*c - 6*c*((c+y+c+x)^2+(c+y)^2)
  - 6*(c+y)*c^2 + (c+x+c)^3 - x^3 =
  c*(2*c^2+3*c*x+3*c*y+3*x*y+3*y^2) := by
  grind

theorem second_case_identity (d x y : Int) :
  15*(d+x+y+d)*(d+x+y)*(d+x)
  - 6*(d+x)*((d+x+y+d)^2+(d+x+y)^2)
  - 6*(d+x+y)*(d+x)^2 + (d+d+x)^3 + 2*x^3 =
  2*d^3+3*d^2*x+3*d^2*y+3*d*x*y+3*d*y^2+3*x*y^2 := by
  grind

theorem first_case_nonnegative (c x y : Int) (hc : 0 ≤ c) (hx : 0 ≤ x) (hy : 0 ≤ y) :
  0 ≤ 15*(c+y+c+x)*(c+y)*c - 6*c*((c+y+c+x)^2+(c+y)^2)
  - 6*(c+y)*c^2 + (c+x+c)^3 - x^3 := by
  rw [first_case_identity]
  apply Int.mul_nonneg hc
  have h1 : 0 ≤ 2*c^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hc)
  have h2 : 0 ≤ 3*c*x := Int.mul_nonneg (Int.mul_nonneg (by decide) hc) hx
  have h3 : 0 ≤ 3*c*y := Int.mul_nonneg (Int.mul_nonneg (by decide) hc) hy
  have h4 : 0 ≤ 3*x*y := Int.mul_nonneg (Int.mul_nonneg (by decide) hx) hy
  have h5 : 0 ≤ 3*y^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hy)
  omega

theorem second_case_nonnegative (d x y : Int) (hd : 0 ≤ d) (hx : 0 ≤ x) (hy : 0 ≤ y) :
  0 ≤ 15*(d+x+y+d)*(d+x+y)*(d+x)
  - 6*(d+x)*((d+x+y+d)^2+(d+x+y)^2)
  - 6*(d+x+y)*(d+x)^2 + (d+d+x)^3 + 2*x^3 := by
  rw [second_case_identity]
  have h1 : 0 ≤ 2*d^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg hd)
  have h2 : 0 ≤ 3*d^2*x := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hd)) hx
  have h3 : 0 ≤ 3*d^2*y := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hd)) hy
  have h4 : 0 ≤ 3*d*x*y := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) hd) hx) hy
  have h5 : 0 ≤ 3*d*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) hd) (Int.pow_nonneg hy)
  have h6 : 0 ≤ 3*x*y^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) hx) (Int.pow_nonneg hy)
  omega

#print axioms first_case_identity
#print axioms second_case_identity
#print axioms first_case_nonnegative
#print axioms second_case_nonnegative
