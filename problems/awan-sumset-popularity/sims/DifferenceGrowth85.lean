import Std

namespace DifferenceGrowth85

-- The three constraints on tail coordinates of a sum-zero triple
-- are exactly the weight condition.
def weight (x y z : Int) : Int := max x 0 + max y 0 + max z 0

theorem triple_weight_iff (y z h : Int) :
    weight (-y-z) y z ≤ h ↔
    (-h ≤ y ∧ y ≤ h) ∧ (-h ≤ z ∧ z ≤ h) ∧ (-h ≤ y+z ∧ y+z ≤ h) := by
  unfold weight
  omega

-- The parametric form of the integer line in a normalized triple.
theorem line_value (u v y z n : Int) :
    u * (y+v*n) + v * (z-u*n) = u*y+v*z := by
  simp only [Int.mul_add, Int.mul_sub]
  rw [← Int.mul_assoc, ← Int.mul_assoc, Int.mul_comm u v]
  omega

-- Integer lattice parameters at either end of the fiber differ by
-- at most 2h/v: this supplies the triple overlap bound.
theorem span (v y n₁ n₂ h : Int)
    (lo : -h ≤ y+v*n₁) (hi : y+v*n₂ ≤ h) :
    v*(n₂-n₁) ≤ 2*h := by
  rw [Int.mul_sub]
  omega

theorem span_floor (v y n₁ n₂ h : Int) (hv : 0 < v)
    (lo : -h ≤ y+v*n₁) (hi : y+v*n₂ ≤ h) :
    n₂-n₁ ≤ (2*h)/v := by
  apply (Int.le_ediv_iff_mul_le hv).2
  rw [Int.mul_comm]
  exact span v y n₁ n₂ h lo hi

-- Adjacent distinct hits require normalized diameter at most 2h.
theorem diameter_bound (v y n₁ n₂ h : Int) (hv : 0 < v)
    (hn : n₁ < n₂) (lo : -h ≤ y+v*n₁) (hi : y+v*n₂ ≤ h) : v ≤ 2*h := by
  have hstep : 1 ≤ n₂-n₁ := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hstep (by omega : 0 ≤ v)
  simp only [Int.mul_one] at hmul
  exact Int.le_trans hmul (span v y n₁ n₂ h lo hi)

-- Monotone affine coordinates keep all intermediate integer parameters.
theorem convex_increasing (c a n₁ n n₂ h : Int) (hc : 0 ≤ c)
    (hl : n₁ ≤ n) (hr : n ≤ n₂)
    (hlo : -h ≤ a+c*n₁) (hhi : a+c*n₂ ≤ h) :
    -h ≤ a+c*n ∧ a+c*n ≤ h := by
  have l := Int.mul_le_mul_of_nonneg_left hl hc
  have r := Int.mul_le_mul_of_nonneg_left hr hc
  omega

theorem convex_decreasing (c a n₁ n n₂ h : Int) (hc : 0 ≤ c)
    (hl : n₁ ≤ n) (hr : n ≤ n₂)
    (hlo : -h ≤ a-c*n₂) (hhi : a-c*n₁ ≤ h) :
    -h ≤ a-c*n ∧ a-c*n ≤ h := by
  have l := Int.mul_le_mul_of_nonneg_left hl hc
  have r := Int.mul_le_mul_of_nonneg_left hr hc
  omega

#print axioms triple_weight_iff
#print axioms line_value
#print axioms span
#print axioms span_floor
#print axioms diameter_bound
#print axioms convex_increasing
#print axioms convex_decreasing

end DifferenceGrowth85
