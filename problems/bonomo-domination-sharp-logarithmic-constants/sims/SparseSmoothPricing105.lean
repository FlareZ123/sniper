import Lean
import Std

namespace SparseSmoothPricing105

-- A two-point mean-preserving replacement within a grid cell.
theorem barycentric_mean (a d theta : Rat) :
    (1-theta)*a + theta*(a+d) = a+theta*d := by grind

theorem barycentric_variance (a d theta : Rat) :
    (1-theta)*(a-(a+theta*d))^2 + theta*(a+d-(a+theta*d))^2 =
      theta*(1-theta)*d^2 := by grind

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem bernoulli_variance_bound (theta : Rat) : theta*(1-theta) ≤ 1/4 := by
  have h : 0 ≤ (theta-1/2)*(theta-1/2) := square_nonneg _
  grind

-- If the Taylor remainders at both endpoints are bounded by M/2 times
-- squared distances, their linear terms cancel and the interpolation error
-- is at most M*d^2/8, not O(d).
theorem interpolation_remainder (d theta M e0 e1 : Rat)
    (ht : 0 ≤ theta) (ht1 : theta ≤ 1) (hM : 0 ≤ M)
    (he0 : e0 ≤ M/2*(theta*d)^2)
    (he1 : e1 ≤ M/2*((1-theta)*d)^2) :
    (1-theta)*e0+theta*e1 ≤ M*d^2/8 := by
  have ht0 : 0 ≤ 1-theta := by grind
  have h0 := Rat.mul_le_mul_of_nonneg_left he0 ht0
  have h1 := Rat.mul_le_mul_of_nonneg_left he1 ht
  have hsum : (1-theta)*(M/2*(theta*d)^2)+theta*(M/2*((1-theta)*d)^2) =
      (M/2*d^2)*(theta*(1-theta)) := by grind
  have hnon : 0 ≤ M/2*d^2 := by
    have hq : 0 ≤ M/2 := by grind
    have hdd : 0 ≤ d^2 := by grind [square_nonneg d]
    exact Rat.mul_nonneg hq hdd
  have hb := Rat.mul_le_mul_of_nonneg_left (bernoulli_variance_bound theta) hnon
  grind

-- Universal total-mass derivative, algebra in terms of normalized jump mass j.
-- lambda=1+f*c, j=c*(1-f)/lambda; equivalently lambda*(1+j)=1+c.
theorem total_mass_balance (lambda c j : Rat)
    (h : lambda*(1+j)=1+c) (hl : 1 ≤ lambda) (hj : 0 ≤ j) :
    j ≤ c := by
  have hpos : 0 ≤ 1+j := by grind
  have he := Rat.mul_le_mul_of_nonneg_right hl hpos
  grind

-- Rational quadratic mesh: squared cell width is at most 9*i*N
-- in index units. This compensates for the 1/sqrt(beta) curvature bound.
theorem graded_mesh (i N : Nat) (hi : 1 ≤ i) (hN : i ≤ N) :
    (2*i+1)*(2*i+1) ≤ 9*i*N := by
  have h : 2*i+1 ≤ 3*i := by omega
  have h1 := Nat.mul_le_mul h h
  have h2 := Nat.mul_le_mul_left (9*i) hN
  calc
    (2*i+1)*(2*i+1) ≤ (3*i)*(3*i) := h1
    _ = 9*i*i := by grind
    _ ≤ 9*i*N := h2

#print axioms barycentric_mean
#print axioms barycentric_variance
#print axioms bernoulli_variance_bound
#print axioms interpolation_remainder
#print axioms total_mass_balance
#print axioms graded_mesh
end SparseSmoothPricing105
