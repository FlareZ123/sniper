import Std

/-! Integer interval used by the exact ellipsoid search.  No analytic
ellipsoid or full search formalization is claimed. -/
namespace MakEllipsoid14

theorem integer_interval (d m cv r k : Int)
    (hd : 0 < d) (hr : 0 ≤ r)
    (hs : cv < (r+1)*(r+1))
    (hk : (k*d-m)*(k*d-m) ≤ cv) :
    -((r-m)/d) ≤ k ∧ k ≤ (m+r)/d := by
  have hhi : k*d-m ≤ r := by
    by_cases hn : k*d-m ≤ r
    · exact hn
    · have h : r+1 ≤ k*d-m := by omega
      have h' := Int.mul_self_le_mul_self (show 0 ≤ r+1 by omega) h
      omega
  have hlo : -r ≤ k*d-m := by
    by_cases hn : -r ≤ k*d-m
    · exact hn
    · have h : r+1 ≤ -(k*d-m) := by omega
      have h' := Int.mul_self_le_mul_self (show 0 ≤ r+1 by omega) h
      rw [Int.neg_mul_neg] at h'
      omega
  constructor
  · have h : (-k)*d ≤ r-m := by
      rw [Int.neg_mul]
      omega
    have h' := Int.le_ediv_of_mul_le hd h
    omega
  · apply Int.le_ediv_of_mul_le hd
    omega

-- A coordinate whose conditional variance is zero must be fixed.
theorem zero_variance (d m k : Int) (_hd : 0 < d)
    (hk : (k*d-m)*(k*d-m) ≤ 0) : k*d = m := by
  by_cases hn : k*d = m
  · exact hn
  · rcases Int.lt_or_gt_of_ne hn with hlt | hgt
    · have h1 : 1 ≤ -(k*d-m) := by omega
      have h2 := Int.mul_self_le_mul_self (show 0 ≤ (1:Int) by decide) h1
      rw [Int.neg_mul_neg] at h2
      omega
    · have h1 : 1 ≤ k*d-m := by omega
      have h2 := Int.mul_self_le_mul_self (show 0 ≤ (1:Int) by decide) h1
      omega

-- Each positive-variance slice has a nonnegative remaining squared radius.
theorem slice_budget (c v w : Int) (_hv : 0 < v) (hw : w*w ≤ c*v) :
    0 ≤ c*v-w*w := by omega

-- Direct rank-one update algebra for any single tested affine form.
-- Here v is its covariance with itself, a its covariance with the slice,
-- and u the old variance numerator of the tested form.
theorem covariance_nonnegative (u v a : Int) (h : a*a ≤ u*v) :
    0 ≤ u*v-a*a := by omega

#print axioms integer_interval
#print axioms zero_variance
#print axioms slice_budget
#print axioms covariance_nonnegative
end MakEllipsoid14
