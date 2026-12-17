import Std

-- Binomial-reference growth inequality after clearing denominators.
theorem positive_ref_bound (B d j : Int) (hd : 1 ≤ d) (hj : 0 ≤ j)
    (h : (j+1)*(j+3) ≤ B) : (j+1)*(d+j+2) ≤ B*d := by
  have h1 := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ d by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show 0 ≤ d-1 by omega)
    (show 0 ≤ (j+1)*(j+2) from Int.mul_nonneg (by omega) (by omega))
  grind

-- The one-positive quotient grows fast enough to dominate the two-positive transfer.
theorem growth_arith (B q j : Int) (h : (j+1)*(q+2*j+2)+j ≤ B) :
    (B-j)*(j+2) - (j+1)^2 ≥ (B+q+1)*(j+1) := by grind

theorem uniform_budget (B q j : Int) (hq : 1 ≤ q) (hj : 0 ≤ j) (hj' : j < q)
    (hB : 4*q*(q+1) ≤ B) :
    (j+1)*(j+3) ≤ B ∧ (j+1)*(q+2*j+2)+j ≤ B := by
  have h1 := Int.mul_le_mul_of_nonneg_right (show j+1 ≤ q by omega) (show 0 ≤ j+3 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show j+3 ≤ 4*(q+1) by omega) (show 0 ≤ q by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right (show j+1 ≤ q by omega) (show 0 ≤ q+2*j+2 by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left (show q+2*j+2 ≤ 3*q by omega) (show 0 ≤ q by omega)
  have h5 := Int.mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ q+3 by omega)
  grind

-- Integer-scaled coefficient transfer, with f/fp the degree k/k-1 coefficients.
theorem endpoint_transfer (B q j f fp r rp rn : Int)
    (hB : 0 < B) (hq : 1 ≤ q) (hj : 0 ≤ j) (hj' : j < q)
    (hf : 0 ≤ f) (hfp : 0 ≤ fp) (_hr : 0 ≤ r) (_hrp : 0 ≤ rp)
    (h1 : (B+q+1)*f ≤ B*r) (h2 : (B+q+1)*fp ≤ B*rp)
    (h3 : B*(j+1)*r + (B+q+1)*rp ≤ rn) :
    let next := B*(j+1)*f + B*rp - (B+j+1)*fp
    0 ≤ next ∧ (B+q+1)*next ≤ B*rn := by
  dsimp
  have hc := Int.mul_le_mul_of_nonneg_right (show B+j+1 ≤ B+q+1 by omega) hfp
  have hpos := Int.mul_nonneg (show 0 ≤ B*(j+1) from Int.mul_nonneg (by omega) (by omega)) hf
  constructor
  · omega
  · have hm := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ B*(j+1) from Int.mul_nonneg (by omega) (by omega))
    have hb := Int.mul_le_mul_of_nonneg_left h3 (show 0 ≤ B by omega)
    have hz := Int.mul_nonneg (show 0 ≤ B+q+1 by omega)
      (Int.mul_nonneg (show 0 ≤ B+j+1 by omega) hfp)
    grind

#print axioms positive_ref_bound
#print axioms growth_arith
#print axioms uniform_budget
#print axioms endpoint_transfer
