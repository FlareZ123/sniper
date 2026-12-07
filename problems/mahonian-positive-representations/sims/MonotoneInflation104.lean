import Std

namespace MonotoneInflation104

/-- Under affine redistribution, nonnegativity on the two neighbours of a zero
forces the redistribution slope to vanish. -/
theorem zero_transfer (v slope : Int) (hz : v = 0)
    (hp : 0 <= v + slope) (hm : 0 <= v - slope) : slope = 0 := by
  omega

/-- If both cells can transfer more than k units, a nonzero integer slope
would make the value negative in one direction. -/
theorem low_level_transfer (v slope L R : Int)
    (hv : 0 <= v) (hL : v < L) (hR : v < R)
    (hp : 0 <= v + L * slope) (hm : 0 <= v - R * slope) : slope = 0 := by
  rcases Int.lt_trichotomy slope 0 with hneg | heq | hpos
  · have hs : slope <= -1 := by omega
    have hl : 0 <= L := by omega
    have h := Int.mul_le_mul_of_nonneg_left hs hl
    simp at h
    omega
  · exact heq
  · have hs : 1 <= slope := by omega
    have hr : 0 <= R := by omega
    have h := Int.mul_le_mul_of_nonneg_left hs hr
    simp at h
    omega

/-- Uniform nonnegativity implies every positive-cost cell uses at most k
units of surplus when the base and other charges are nonnegative. -/
theorem positive_cost_bound (base other d x k : Int)
    (hb : 0 <= base) (ho : 0 <= other) (hd : 1 <= d) (hx : 0 <= x)
    (hk : k = base + other + d*x) : x <= k := by
  have h := Int.mul_le_mul_of_nonneg_right hd hx
  simp at h
  omega

/-- The diagonal and off-diagonal terms of two aligned, equally typed cells
combine to depend only on their total size. The doubled form avoids division. -/
theorem equal_category_quadratic (a b : Int) :
    a*a + 2*a*b + b*b = (a+b)*(a+b) := by
  rw [Int.add_mul, Int.mul_add, Int.mul_add]
  rw [Int.mul_comm b a, Int.mul_assoc]
  omega

#print axioms zero_transfer
#print axioms low_level_transfer
#print axioms positive_cost_bound
#print axioms equal_category_quadratic
end MonotoneInflation104
