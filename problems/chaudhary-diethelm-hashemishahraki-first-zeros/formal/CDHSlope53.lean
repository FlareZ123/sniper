import Std

/-! Exact rational algebra for the elementary CDH endpoint-slope proof.
The analytic pole-cut identity, moment integrals and Jensen step are
proved in the companion manuscript. This file does not formalize
Lebesgue integration, pi, Gamma, or Mittag-Leffler functions. -/
namespace CDH53

-- The supporting-line inequality for x -> 1/(1+x), in cleared form.
theorem tangent_square (x a : Rat) :
    (1+a)*(1+a) - (1+x)*(1+2*a-x) = (x-a)*(x-a) := by grind

theorem tangent_nonnegative (x a : Rat) :
    (1+x)*(1+2*a-x) ≤ (1+a)*(1+a) := by
  have h : 0 ≤ (x-a)*(x-a) := by
    by_cases h : 0 ≤ x-a
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(x-a) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have he := tangent_square x a
  grind

-- The elementary integration-by-parts identity for the density.
-- Derivative of u/(1+u^2) is (1-u^2)/(1+u^2)^2.
theorem integrand_numerator (u : Rat) :
    (1+u*u)+(1-u*u)=2 := by grind

-- Clear denominators in the Jensen bound: if J>=p/(p^2+4),
-- equivalently J*(p^2+4)>=p, then p/4+J>1 uniformly on
-- the classical rational pi enclosure 157/50 <= pi <= 22/7.
theorem slope_strict (p J : Rat)
    (hpL : (157/50 : Rat) ≤ p) (hpU : p ≤ 22/7)
    (hJ0 : 0 ≤ J) (hJ : p ≤ J*(p*p+4)) : 1 < p/4+J := by
  have h0 : 0 ≤ p := by grind
  have h1 : 0 ≤ p*p := Rat.mul_nonneg h0 h0
  have h2 : p*p ≤ (22/7 : Rat)*(22/7) := by
    apply Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hpU h0)
    exact Rat.mul_le_mul_of_nonneg_left hpU (by decide +kernel)
  have h3 : p*p+4 ≤ (680/49 : Rat) := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 hJ0
  have h5 : (157/50 : Rat) ≤ J*(680/49) := Rat.le_trans hpL (Rat.le_trans hJ h4)
  grind

end CDH53
#print axioms CDH53.tangent_square
#print axioms CDH53.tangent_nonnegative
#print axioms CDH53.integrand_numerator
#print axioms CDH53.slope_strict
