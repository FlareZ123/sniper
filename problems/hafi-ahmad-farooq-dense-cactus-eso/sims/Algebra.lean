import Std

-- The high-degree defect gap after the explicit analytic estimates.
theorem high_degree_gap (d : Int) (hd : d >= 7) :
    d^3 + 2*d^2 - 43*d > d^2 + 3*d + 9 := by
  have ht : 0 ≤ d - 7 := by omega
  have ht2 : 0 ≤ (d - 7) * (d - 7) := Int.mul_nonneg ht ht
  have ht3 : 0 ≤ (d - 7) * ((d - 7) * (d - 7)) := Int.mul_nonneg ht ht2
  have h : d*d*d + 2*d*d - 43*d - (d*d + 3*d + 9) =
      (d-7)*((d-7)*(d-7)) + 22*((d-7)*(d-7)) + 115*(d-7) + 61 := by grind
  simp [Int.pow_succ] at *
  grind

theorem s_x_identity (n k : Int) : (n - 1 - 2*k) + (3*k - n) = k - 1 := by omega
theorem cycle_shared_identity (c : Int) (_hc : 2 ≤ c) :
    c = 2*(c-1) - (c-2) := by omega
theorem leaf_identity (n1 n2 n3 : Int) :
    n1 = 2*(n1+n2+n3) - (n1+2*n2+3*n3) + n3 := by omega
theorem pair_identity (n1 n2 n3 : Int) :
    n2+3*n3 = (n1+2*n2+3*n3) - (n1+n2+n3) + n3 := by omega
theorem high_degree_bound (d : Int) (hd : d >= 7) :
    10*(d^3 + 2*d^2 - 43*d) > 10*d*d + 30*d + 90 := by
  have h := high_degree_gap d hd
  grind
