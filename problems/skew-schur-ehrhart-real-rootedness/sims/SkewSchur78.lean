import Std

namespace SkewSchur78

-- The exact Jacobi-Trudi product-pair identity (in the integer polynomial ring).
theorem pairDifference (r x y n i : Int) :
    ((r+x)*n+i)*((r+y)*n+i) - ((r+x+y)*n+i+1)*(r*n+i-1)
      = (x*n+1)*(y*n+1) := by
  grind

-- Coefficient identities after n=t/(1-t), clearing (1-t)^2.
theorem magicConstant (i : Int) : i*i-(i+1)*(i-1)=1 := by grind

theorem magicLinear (r x y i : Int) :
    i*(r+x-i)+i*(r+y-i) - ((i-1)*(r+x+y-i-1)+(i+1)*(r-i+1))
      = x+y-2 := by grind

theorem magicQuadratic (r x y i : Int) :
    (r+x-i)*(r+y-i) - (r+x+y-i-1)*(r-i+1)
      = (x-1)*(y-1) := by grind

-- A factor with coefficient a and deficit b lies between -a and a
-- as soon as the deficit lies between 0 and 2a.
theorem signedDominance (a b : Int) (h0 : 0 ≤ b) (h1 : b ≤ 2*a) :
    -a ≤ a-b ∧ a-b ≤ a := by omega

-- In the large-fringe region, each factor slope is nonnegative.
theorem largeSlopes (r m x y i : Int) (hr : 0 ≤ m-r)
    (hx : 4*(m-r) ≤ x) (hy : 4*(m-r) ≤ y) (hi : i ≤ m) :
    0 ≤ r+x-i ∧ 0 ≤ r+y-i ∧ 3*x ≤ 4*(r+x-i) ∧ 3*y ≤ 4*(r+y-i) := by omega

-- Multiplicative inequality used to compare quadratic coefficients.
theorem largeQuadraticBound (r m x y i : Int) (hr : 0 ≤ m-r)
    (hx : 4*(m-r) ≤ x) (hy : 4*(m-r) ≤ y) (hi : i ≤ m)
    (hx1 : 1 ≤ x) (hy1 : 1 ≤ y) :
    (x-1)*(y-1) ≤ 2*(r+x-i)*(r+y-i) := by
  have h := largeSlopes r m x y i hr hx hy hi
  have hxy : 0 ≤ x*y := Int.mul_nonneg (by omega) (by omega)
  have hprod1 : (3*x)*(3*y) ≤ (4*(r+x-i))*(3*y) :=
    Int.mul_le_mul_of_nonneg_right h.2.2.1 (by omega)
  have hprod2 : (4*(r+x-i))*(3*y) ≤ (4*(r+x-i))*(4*(r+y-i)) :=
    Int.mul_le_mul_of_nonneg_left h.2.2.2 (by omega)
  have hprod := Int.le_trans hprod1 hprod2
  have hfringe : (x-1)*(y-1) ≤ x*y := by
    have h1 := Int.mul_le_mul_of_nonneg_right (show x-1 ≤ x by omega) (show 0 ≤ y-1 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left (show y-1 ≤ y by omega) (show 0 ≤ x by omega)
    exact Int.le_trans h1 h2
  grind

-- The standard root-of-negative-integer argument uses this exact equality.
theorem leadingDifference (r x y : Int) : (r+x)*(r+y) - (r+x+y)*r = x*y := by grind

#print axioms pairDifference
#print axioms magicConstant
#print axioms magicLinear
#print axioms magicQuadratic
#print axioms signedDominance
#print axioms largeSlopes
#print axioms largeQuadraticBound
#print axioms leadingDifference

end SkewSchur78
