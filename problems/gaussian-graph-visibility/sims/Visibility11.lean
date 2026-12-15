import Std

namespace Visibility11

-- Exact margins of the source-faithful harmonic counterexample.
theorem high_derivative_margin :
    (-1/10 : Rat) + (19/10)*(7/8) - 1 = 9/16 := by grind

theorem crossing_margin : (1/10 : Rat) - 3 < -3/10 := by grind

theorem arc_bound : (16 : Rat)*(1+(11/5)^2) < 100 := by grind

theorem gaussian_exponent_bound : ((1/10 : Rat)^2+(21/10)^2)/2 < 3 := by grind

theorem high_loss : (1/100 : Rat)*(1/25)*(1/(8*27)) = 1/540000 := by grind

theorem low_derivative_margin : (2*10000*4 : Rat)/(10^14) < 1/(10^8) := by grind

theorem low_loss : (2 : Rat)/(10000^2) + 2/(10^8) = 4/(10^8) := by grind

theorem strict_separation : 1 - (1/540000 : Rat) < 1 - 4/(10^8) := by grind

-- Probability decomposition: conservative loss on a positive event.
-- q is a bound on the visible fraction on the event; p is its mass.
theorem weighted_deficit (p q bad good : Rat)
    (hbad : bad <= p*q) (hgood : good <= 1-p) :
    bad + good <= 1-p*(1-q) := by grind

-- Algebraic core of the h -> -h symmetrization bound, no assumptions
-- on the increments other than the two interval endpoint differences.
theorem paired_range (d c x y : Rat)
    (hx : c-d <= x) (hy : c+d <= y) :
    2*c <= x+y := by grind

-- In the frequency-limit proof, let J be one-period length, V the
-- one-period visible length, n the number of full periods, r and v the
-- remaining total/visible lengths, e the terminal correction. Work in
-- units of J so that the denominator is n+r and limiting fraction q.
-- This is the cross-multiplied uniform error bound.
theorem period_error (n r q v e : Rat)
    (hr0 : 0 <= r) (hr1 : r <= 1)
    (hq0 : 0 <= q) (hq1 : q <= 1)
    (hv0 : 0 <= v) (hv1 : v <= r)
    (he0 : 0 <= e) (he1 : e <= 1) :
    And (-1 <= (n*q+v+e)-q*(n+r)) ((n*q+v+e)-q*(n+r) <= 2) := by
  have hqr0 : 0 <= q*r := by exact Rat.mul_nonneg hq0 hr0
  have hqr1 : q*r <= r := by
    simpa only [Rat.one_mul] using Rat.mul_le_mul_of_nonneg_right hq1 hr0
  grind

#print axioms high_derivative_margin
#print axioms crossing_margin
#print axioms arc_bound
#print axioms gaussian_exponent_bound
#print axioms high_loss
#print axioms low_derivative_margin
#print axioms low_loss
#print axioms strict_separation
#print axioms weighted_deficit
#print axioms paired_range
#print axioms period_error

end Visibility11
