import Std

set_option maxHeartbeats 5000000

/-- In a family of k distinct 2-sets with max degree d>=3 and no common
    vertex, the d-star versus the other edges already has k-3 disjoint pairs. -/
theorem disjoint_pair_bound (k d : Int) (hd : 3 ≤ d) (hk : d+1 ≤ k) :
    k-3 ≤ (k-d)*(d-2) := by
  have h := Int.mul_nonneg (show 0 ≤ d-3 by omega) (show 0 ≤ k-d-1 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_comm] at h ⊢
  omega

/-- Removing a maximum perfect matching from a 2h-point line metric
    leaves cut coefficients at most h(h-1). -/
theorem cross_cut_coefficient (h j : Int) (hj : 0 ≤ j) (hh : j ≤ h) :
    j*(2*h-j-1) ≤ h*(h-1) := by
  have h0 : 0 ≤ (h-j)*(h-j-1) := by
    by_cases hz : h=j
    · simp [hz]
    · exact Int.mul_nonneg (by omega) (by omega)
  rw [show (2:Int)*h = h+h by omega]
  simp only [Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add, Int.mul_comm] at h0 ⊢
  omega

/-- The arithmetic margin for deleting d>=7 pairs of labels in the
    linear-size threshold: p>=2d suffices for this regime. -/
theorem large_delete_margin (p d : Int) (hd : 7 ≤ d) (hp : 2*d ≤ p) :
    2*(d+1)*(2*d+1) < 3*p*(d-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ p-(d+d) by omega) (show 0 ≤ d-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ d-7 by omega) (show 0 ≤ d+1 by omega)
  rw [show (2:Int)*d = d+d by omega, show (2:Int)*(d+1) = (d+1)+(d+1) by omega, show (3:Int)*p = p+p+p by omega]
  simp only [Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add, Int.mul_comm] at h1 h2 ⊢
  omega

/-- For p>=20, the continuous endpoint k=(p+3)/3 already gives a
    strict margin over twice the path deficit divided by p. -/
theorem middle_chain_margin (p : Int) (hp : 20 ≤ p) :
    0 < p*p-21*p+30 := by
  have h := Int.mul_nonneg (show 0 ≤ p-20 by omega) (show 0 ≤ p-1 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_comm] at h
  omega

#print axioms disjoint_pair_bound
#print axioms cross_cut_coefficient
#print axioms large_delete_margin
#print axioms middle_chain_margin
