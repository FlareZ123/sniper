import Lean

-- Clearing the positive denominator 4r in the final curvature estimate.
theorem threshold_margin (k r : Int) (hk : k >= 2) (hr : r >= 2*k) :
    8*r*r - 4*r - 12*r*k - 3*k*k > 0 := by
  have h1 : r - 2*k >= 0 := by omega
  have h2 : r >= 4 := by omega
  have h3 : 8*(r-2*k)*(r-2*k) >= 0 := by
    exact Int.mul_nonneg (Int.mul_nonneg (by decide : (0:Int) <= 8) h1) h1
  have h4 : (r-2*k)*(20*k-4) >= 0 := Int.mul_nonneg h1 (by omega)
  have h5 : k*(5*k-8) > 0 := Int.mul_pos (by omega) (by omega)
  have h : 8*r*r-4*r-12*r*k-3*k*k =
      8*(r-2*k)*(r-2*k)+(r-2*k)*(20*k-4)+k*(5*k-8) := by grind
  omega

theorem log_four_margin : (7:Int)*7 < 2*5*5 := by decide

theorem count_variance_bound (k : Int) (hk : k >= 1) :
    k*k > k*(k-1) := by
  have h : k*k - k*(k-1) = k := by grind
  omega

#print axioms threshold_margin
#print axioms log_four_margin
#print axioms count_variance_bound
