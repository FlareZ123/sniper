import Std

/-! Rational arithmetic obligations for the exact smooth scalar inequality.
The measure identity, calculus, deletion drift and stochastic stopping are
proved in the companion manuscript, not formalized here. -/
namespace RationalGreedy6
set_option maxHeartbeats 3000000

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · exact Rat.pow_nonneg h
  · have hh : 0 <= (-x)*(-x) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem one_positive_strong (p m : Rat) :
    (p^2+m^2)/36 + (p-m)^2/8 <= (p-2*m)^2+m^2/2 := by
  have h1 := sq_nonneg (p-2*m)
  have h2 := sq_nonneg (p-3*m)
  have h3 := sq_nonneg m
  grind

theorem two_positive_small (p m : Rat) (hp : 0 <= p) (hP : p <= 2) :
    (p-m)^2+m^2 <= -p^2+2*p+(15/8)*(p-m)^2+m^2 := by
  have h1 : 0 <= p*(2-p) := Rat.mul_nonneg hp (by grind)
  have h2 := sq_nonneg (p-m)
  grind

theorem two_positive_large (p m : Rat) (hp : 2 <= p) (hM : m <= 1) :
    (7/32)*p^2+m^2 <= -p^2+2*p+(15/8)*(p-m)^2+m^2 := by
  have h1 : 0 <= (1-m)*(2*p-m-1) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 <= (p-2)*(3*p-2) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem cdf_polynomial (z : Rat) (hz : 0 <= z) (hZ : z <= 1) :
    (1+z)^3 <= 2*(z+3) := by
  have h1 : 0 <= (1-z)*(1+z) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 <= (1-z)*(1+z+z^2) := Rat.mul_nonneg (by grind) (by have := sq_nonneg z; grind)
  grind

theorem imbalance_low (p m : Rat) (hp : 0 <= p) (hM : m <= p/4) :
    p^2 <= (15/8)*(p-m)^2 := by
  have h1 : 0 <= (p/4-m)*(7*p/4-m) := Rat.mul_nonneg (by grind) (by grind)
  have h2 := sq_nonneg p
  grind

theorem imbalance_high (p m : Rat) (hp : 0 <= p) (hm : 2*p <= m) :
    p^2 <= (15/8)*(p-m)^2 := by
  have h1 : 0 <= (m-2*p)*m := Rat.mul_nonneg (by grind) (by grind)
  have h2 := sq_nonneg p
  grind

theorem two_positive_strong (p m : Rat) :
    (p^2+m^2)/3 <= (p-m)^2+m^2 := by
  have h1 := sq_nonneg (p-2*m)
  have h2 := sq_nonneg (p-m)
  grind

theorem large_mass_smoothing_budget :
    76800*(1/10000000000000000 : Rat)+432000*(1/100000000 : Rat) < 1 := by grind

theorem small_mass_smoothing_budget :
    (1 : Rat) + 1/(1/10000000000000000) <= 1/(1152*(1/10000000000000000)^2) := by grind

theorem exact_linear_cancel (u : Rat) : (1-u)*(1+u)<=1 := by
  have h := sq_nonneg u
  grind

#print axioms one_positive_strong
#print axioms two_positive_small
#print axioms two_positive_large
#print axioms cdf_polynomial
#print axioms imbalance_low
#print axioms imbalance_high
#print axioms two_positive_strong
#print axioms large_mass_smoothing_budget
#print axioms small_mass_smoothing_budget
#print axioms exact_linear_cancel
end RationalGreedy6
