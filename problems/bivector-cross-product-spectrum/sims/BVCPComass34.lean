import Std

/-! Arithmetic elimination for the three comass row-sum equations.
The geometric input (first variation and the row-norm sums) is proved in
general-comass-bound-agent34.md; this file checks their exact algebraic
consequence without importing Mathlib or adding axioms. -/

theorem bvcp_comass_identity (n h t0 t1 t2 : Int)
    (hp : 6*h + t2 = 6)
    (hm : 4*t2 + 3*t1 = 4*(n-4))
    (ho : 2*(t2 + 3*t1 + 6*t0) = (n-4)*(n-5)) :
    12*t0 = n*n - 17*n + 88 - 36*h := by
  have ht2 : t2 = 6 - 6*h := by omega
  have ht1 : 3*t1 = 4*n - 40 + 24*h := by omega
  have ho' : 2*((6 - 6*h) + (4*n - 40 + 24*h) + 6*t0) = (n-4)*(n-5) := by
    simpa [ht2, ht1] using ho
  simp [Int.sub_mul, Int.mul_sub] at ho'
  omega

theorem bvcp_comass_upper_bound (n h t0 t1 t2 : Int)
    (hp : 6*h + t2 = 6)
    (hm : 4*t2 + 3*t1 = 4*(n-4))
    (ho : 2*(t2 + 3*t1 + 6*t0) = (n-4)*(n-5))
    (ht0 : 0 <= t0) :
    36*h <= n*n - 17*n + 88 := by
  have hid := bvcp_comass_identity n h t0 t1 t2 hp hm ho
  omega

#print axioms bvcp_comass_identity
#print axioms bvcp_comass_upper_bound
