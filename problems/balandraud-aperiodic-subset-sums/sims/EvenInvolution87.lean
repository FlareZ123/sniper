import Std

namespace EvenInvolution87

-- If the lower bound on full cosets has deficit at most delta, each
-- nonfull coset can omit at most its 1/k fraction. Scale by four to
-- retain exact quarter-integer bounds.
theorem missing_credit (k D delta4 : Int)
    (h : 4*k*D ≤ 4*(D-1)+delta4) :
    4*(k-1)*D ≤ delta4-4 := by
  grind

theorem one_direction (m v D : Int) (hD : 1 ≤ D)
    (h : v*v+4*D ≤ 2*m-3 ∨ v*v+12*D ≤ 2*m+1) :
    v*v+4*D ≤ 2*m-3 := by
  omega

theorem two_directions (m D : Int) (hm : 14 ≤ m)
    (h : 12*D ≤ 2*m+1 ∨ 3*D ≤ 8 ∨ 28*D ≤ 2*m+33) :
    12*D ≤ 2*m+1 := by
  omega

theorem three_matching (m v : Int) (hm : 14 ≤ m) (hv : 0 ≤ v)
    (h : v*v ≤ 2*m-7) : 8 < m-v := by
  by_cases hn : 8 < m-v
  · exact hn
  have hmv : m ≤ v+8 := by omega
  have hv6 : 6 ≤ v := by omega
  have hv2 : v*v ≥ 6*v := by
    have := Int.mul_nonneg (show 0 ≤ v-6 by omega) hv
    grind
  omega

-- The exact identity behind the affine-coset extraction comparison.
theorem quadratic_identity (m d N : Int) :
    4*N+(m-d)*(m-d)+2*N*(m-d)-(m*m+2*m+5) =
      2*m*(N-d-1)+d*d-2*N*d+4*N-5 := by
  grind

-- N >= 32, d <= 9N/16, m >= 7N/5 yield strict positivity
-- of the large stabilizer comparison. The auxiliary variables below
-- make all products explicit and avoid any rational arithmetic.
theorem large_stabilizer (N m d : Int)
    (hN : 32 ≤ N) (hm : 7*N ≤ 5*m) (hd : 16*d ≤ 9*N) :
    0 ≤ 2*m*(N-d-1)+d*d-2*N*d+4*N-5 := by
  have hA : 13*N ≤ 32*(N-d-1) := by omega
  have hB : 0 ≤ N-d-1 := by omega
  have hC : 0 ≤ N := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hm hB
  have h2 := Int.mul_le_mul_of_nonneg_left hA hC
  have h3 := Int.mul_le_mul_of_nonneg_left hd hC
  have h4 : 0 ≤ d*d := by
    by_cases h : 0 ≤ d
    · exact Int.mul_nonneg h h
    · have hneg : 0 ≤ -d := by omega
      have := Int.mul_nonneg hneg hneg
      grind
  have h5 := Int.mul_le_mul_of_nonneg_right hN hC
  grind

-- Exact layer variance in the only two one-direction residual orders.
theorem variance_two (a b : Int) :
    2*(a*a+b*b) = (a+b)*(a+b)+(a-b)*(a-b) := by
  grind

theorem variance_four (a b c d : Int) :
    4*(a*a+b*b+c*c+d*d) =
      (a+b+c+d)*(a+b+c+d)+(a+b-c-d)*(a+b-c-d)+
      2*(a-b)*(a-b)+2*(c-d)*(c-d) := by
  grind

-- The correction condition for the smaller half spanning index two
-- in the odd-cardinality half-density argument.
theorem index_two_correction (u M : Int) (hu : 1 ≤ u)
    (hM : 2*u*u-2 ≤ M) :
    2*(u-1)*(u-1)+3*(u-1) ≤ M+5 := by
  grind

theorem generating_half_correction (u M : Int) (hu : 1 ≤ u)
    (hM : 2*u*u-2 ≤ M) : 2*u*u+3*u ≤ 2*M+5 := by
  have h1 := Int.mul_nonneg (show 0 ≤ 2*u-1 by omega)
    (show 0 ≤ u-1 by omega)
  grind

#print axioms missing_credit
#print axioms one_direction
#print axioms two_directions
#print axioms three_matching
#print axioms quadratic_identity
#print axioms large_stabilizer
#print axioms variance_two
#print axioms variance_four
#print axioms index_two_correction
#print axioms generating_half_correction
end EvenInvolution87
