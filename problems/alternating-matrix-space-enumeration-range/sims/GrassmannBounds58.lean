import Std

set_option warningAsError true

namespace GrassmannBounds58

/-- The basis-count bound for a d-space is no worse than the d=3 bound
    whenever 3 ≤ d ≤ n-6 and r ≥ n-2. -/
theorem small_dimension_exponent (n d r : Int)
    (hd : 3 ≤ d) (hdn : d ≤ n-6) (hr : n-2 ≤ r) :
    d*d+d-d*r ≤ 12-3*r := by
  have h1 : 0 ≤ d-3 := by omega
  have h2 : d+4-r ≤ 0 := by omega
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos h1 h2
  have he : (d-3)*(d+4-r) = (d*d+d-d*r)-(12-3*r) := by grind
  omega

/-- Rank-s near-scalars, for s < 16, have maximal exponent at s=1. -/
theorem small_rank_exponent (n s : Int)
    (hn : 96 ≤ n) (hs : 1 ≤ s) (hs' : s ≤ 15) :
    -s*n+6*s*s ≤ -n+6 := by
  have h1 : 0 ≤ s-1 := by omega
  have h2 : 6*(s+1)-n ≤ 0 := by omega
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos h1 h2
  have he : (s-1)*(6*(s+1)-n) = (-s*n+6*s*s)-(-n+6) := by grind
  omega

/-- At larger Grassmannian dimensions replace d(N-d)/N by n-7.
    Then the worst near-scalar rank is again s=1. -/
theorem large_dimension_near (n s : Int)
    (hn : 96 ≤ n) (hs : 1 ≤ s) (hs' : s ≤ 15) :
    2*n*s-s*(n-2*s)*(n-7) ≤ 2*n-(n-2)*(n-7) := by
  have h1 : 0 ≤ s-1 := by omega
  have ha : 0 ≤ n-7 := by omega
  have hb : n-2*(s+1) ≥ 2 := by omega
  have hc : n-2*(s+1) ≥ 3 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hc ha
  have h2 : 2*n-(n-2*(s+1))*(n-7) ≤ 0 := by grind
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos h1 h2
  have he : (s-1)*(2*n-(n-2*(s+1))*(n-7)) =
      (2*n*s-s*(n-2*s)*(n-7))-(2*n-(n-2)*(n-7)) := by grind
  omega

/-- Four times the final near-scalar exponent for d≥n-5. -/
theorem near_final_exponent (n : Int) (hn : 96 ≤ n) :
    8*n+20+3*n*(n-1)-4*(n-2)*(n-7) ≤ 4*(23-n) := by
  have h0 : 0 ≤ n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hn h0
  have he : (8*n+20+3*n*(n-1)-4*(n-2)*(n-7))-4*(23-n) =
      -n*n+45*n-128 := by grind
  grind

/-- Large conjugacy classes, scaled by four to remove all denominators. -/
theorem far_final_exponent (n L : Int) (hn : 96 ≤ n) (hL : 16*n ≤ L) :
    4*L+12*n+3*n*(n-1)-2*(L-2*n)*(n-7) ≤ 4*(23-n) := by
  have ha : 0 ≤ L-16*n := by omega
  have hb : 2*(9-n) ≤ 0 := by omega
  have hc := Int.mul_nonpos_of_nonneg_of_nonpos ha hb
  have h0 : 0 ≤ n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hn h0
  have he : (4*L+12*n+3*n*(n-1)-2*(L-2*n)*(n-7))-4*(23-n) =
      (L-16*n)*(2*(9-n)) + (-25*n*n+273*n-92) := by grind
  grind

#print axioms small_dimension_exponent
#print axioms small_rank_exponent
#print axioms large_dimension_near
#print axioms near_final_exponent
#print axioms far_final_exponent

end GrassmannBounds58
