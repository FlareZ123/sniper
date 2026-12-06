import Std

namespace DingCutoffCorrection8

-- Denominator-cleared exact content expansion.  The quadratic
-- coefficient of log r is obtained by subtracting 2*j*j.
theorem exact_ratio_numerator (n j c : Rat) :
    (n-j)*(n-j-1) + 2*c - 2*j =
      n*(n-1) - 2*j*(n-1) + (j*(j-3)+2*c) := by
  grind

theorem log_quadratic_coefficient (j c : Rat) :
    j*(j-3)+2*c-2*j*j = 2*c-j*(j+3) := by
  grind

theorem log_coefficient_bounds (j c : Rat) (hj : 1 <= j)
    (hl : -(j*(j-1)) <= 2*c) (hu : 2*c <= j*(j-1)) :
    -(4*j*j) <= 2*c-j*(j+3) ∧ 2*c-j*(j+3) <= -(4*j) := by
  have h : 0 <= j*(j-1) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Two first-order terms in the scaled falling factorial / Charlier
-- coefficient: collisions contribute choose(j,2); the exponential
-- factor contributes j.
theorem initial_coefficient (j : Rat) :
    j+j*(j-1)/2 = j*(j+1)/2 := by grind

-- Degree operators on the generating function: j(j+1)/2 is the
-- first-order initial correction; j(j+3) the diagonal log correction.
theorem degree_polynomials (j : Rat) :
    j*(j+1)/2 = j+j*(j-1)/2 ∧
    j*(j+3) = j*(j-1)+4*j := by grind

-- Derivative formulas for L=e^-a*(1+a)^z after clearing denominators.
theorem first_derivative_numerator (a z : Rat) :
    z-(1+a) = z-1-a := by grind

theorem second_derivative_numerator (a z : Rat) :
    (z-(1+a))*(z-(1+a))-z = z*(z-1)-2*z*(1+a)+(1+a)*(1+a) := by grind

-- Mean-zero Charlier degree-two times the exact content projection.
theorem content_projection_scalars (j y : Rat) :
    (j*(j-1)/2)*(2*y-1) = j*(j-1)*(y-1/2) := by grind

-- Finite-time cross terms are controlled by the squared small parameters.
theorem cross_term (d tau : Rat) :
    2*d*tau <= d*d + tau*tau := by
  by_cases hle : d <= tau
  · have hh := Rat.mul_nonneg (show 0 <= tau-d by grind) (show 0 <= tau-d by grind)
    grind
  · have hh := Rat.mul_nonneg (show 0 <= d-tau by grind) (show 0 <= d-tau by grind)
    grind

-- The remainder from replacing the absolute value by its linear term
-- is zero if x and x+y are positive or both negative.  At a sign
-- crossing its magnitude is bounded by 2*y^2/g, expressed without
-- division.  This scalar lemma is independent of the probability model.
theorem positive_crossing (x y g : Rat) (hg : 0 < g) (hx : g <= x)
    (hc : x+y <= 0) : g*(-2*(x+y)) <= 2*y*y := by
  have hy : 0 <= -y := by grind
  have hxy : g <= -y := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hxy hy
  have hnon := Rat.mul_nonneg (show 0 <= g by grind) (show 0 <= x by grind)
  grind

theorem negative_crossing (x y g : Rat) (hg : 0 < g) (hx : x <= -g)
    (hc : 0 <= x+y) : g*(2*(x+y)) <= 2*y*y := by
  have hy : 0 <= y := by grind
  have hxy : g <= y := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hxy hy
  have hnon := Rat.mul_nonneg (show 0 <= g by grind) (show 0 <= -x by grind)
  grind

end DingCutoffCorrection8
#print axioms DingCutoffCorrection8.exact_ratio_numerator
#print axioms DingCutoffCorrection8.log_quadratic_coefficient
#print axioms DingCutoffCorrection8.log_coefficient_bounds
#print axioms DingCutoffCorrection8.initial_coefficient
#print axioms DingCutoffCorrection8.degree_polynomials
#print axioms DingCutoffCorrection8.first_derivative_numerator
#print axioms DingCutoffCorrection8.second_derivative_numerator
#print axioms DingCutoffCorrection8.content_projection_scalars
#print axioms DingCutoffCorrection8.cross_term
#print axioms DingCutoffCorrection8.positive_crossing
#print axioms DingCutoffCorrection8.negative_crossing
