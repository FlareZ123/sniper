import Std

-- A rearrangement used in the first-leaf replacement comparison, over exact counts.
theorem firstLeafIdentity (x y u X Y U : Int) :
    x * ((Y+X)*(y+u) - (Y+U)*(y+x)) =
      (x-u)*(X*y-Y*x)+(x+y)*(X*u-U*x) := by
  grind

theorem firstLeafNonnegative (x y u X Y U : Int)
    (hx : 0 < x) (hy : 0 ≤ y) (hxu : u ≤ x)
    (hxy : Y*x ≤ X*y) (hxuMean : U*x ≤ X*u) :
    0 ≤ (Y+X)*(y+u) - (Y+U)*(y+x) := by
  have h1 : 0 ≤ (x-u)*(X*y-Y*x) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (x+y)*(X*u-U*x) := Int.mul_nonneg (by omega) (by omega)
  have hh : 0 ≤ x*((Y+X)*(y+u)-(Y+U)*(y+x)) := by
    rw [firstLeafIdentity]; omega
  exact Int.nonneg_of_mul_nonneg_right hh hx

-- Convex mixing: ratios lie between the component ratios, without division.
theorem lowerMixture (a b A B p P : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hA : a*P ≤ A*p) (hB : b*P ≤ B*p) :
    (a+b)*P ≤ (A+B)*p := by grind

-- The strict end-support comparison at fixed total leaf multiplicity.
theorem endSupportProduct (m l : Int) (hm : 1 ≤ m) (hl : 1 ≤ l) :
    m+l-1 ≤ m*l := by
  have h : 0 ≤ (m-1)*(l-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem endSupportProductStrict (m l : Int) (hm : 1 < m) (hl : 1 < l) :
    m+l-1 < m*l := by
  have h : 0 < (m-1)*(l-1) := Int.mul_pos (by omega) (by omega)
  grind

theorem affineGap (a b A B k : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (h : 0 ≤ k)
    (hA : 0 < A) (hB : 0 ≤ B) : 0 < A+k*B := by
  have hh : 0 ≤ k*B := Int.mul_nonneg h hB
  omega

#print axioms firstLeafIdentity
#print axioms firstLeafNonnegative
#print axioms lowerMixture
#print axioms endSupportProduct
#print axioms endSupportProductStrict
#print axioms affineGap
