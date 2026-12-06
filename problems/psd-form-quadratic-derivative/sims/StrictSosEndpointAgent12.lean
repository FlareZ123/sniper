import Std

namespace StrictSosEndpointAgent12

-- Pure scalar algebra of the strict 16-dimensional SOS endpoint proof.
-- The real-variable proof of positivity, Lagrange multipliers, differential
-- identities and invariant quadratic reduction is supplied in the manuscript.

-- Cleared-denominator identities for c=61/136.
theorem lap_p4_cleared :
    (30*16-18 : Int)*136 - 4*61*(17+7)*17 = -270*136 := by decide

theorem lap_p2_squared_cleared :
    (18 : Int)*136^2 - 24*61*16*136*17 + 6*61^2*(17+3)*17^2 =
      270*241*(136^2*17/272) := by decide

theorem simplex_ratio : ((16 : Int)^4+16)*272 = 241*(16^2+16)^2 := by decide

theorem two_value_reduction (k : Int)
    (h : 8*(289-51*k+3*k*k) = 61*k*(17-k)) :
    5*k*k-85*k+136 = 0 := by
  grind

theorem two_value_impossible (k : Int) : 5*k*k-85*k+136 ≠ 0 := by
  intro h
  have h' : 5*(k*k-17*k+27) = -1 := by grind
  omega

theorem three_value_weighted_square (k l h : Int) :
    k*(l-h)^2+l*(h-k)^2+h*(k-l)^2 =
      (k+l+h)*(k*l+k*h+l*h)-9*k*l*h := by
  grind

-- Bounded counts in three distinct roots. Written proof uses prime 17,
-- not a computational assumption. This exact finite arithmetic verifies
-- the modular impossibility for every allowed multiplicity independently.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem three_value_no_divisibility :
    ∀ k l h : Fin 18,
      0 < k.val → 0 < l.val → 0 < h.val → k.val+l.val+h.val=17 →
      (9*k.val*l.val*h.val) % 17 ≠ 0 := by decide

theorem ratio_denominator (k : Int) (h1 : 1 ≤ k) (h2 : k ≤ 16) :
    16 ≤ k*(17-k) := by
  have h := Int.mul_nonneg (show 0 ≤ k-1 by omega) (show 0 ≤ 16-k by omega)
  grind

theorem ratio_denominator_equality (k : Int)
    (he : k*(17-k)=16) : k=1 ∨ k=16 := by
  have h : (k-1)*(16-k)=0 := by grind
  rcases Int.mul_eq_zero.mp h with h | h <;> omega

theorem ratio_constants : (17 : Int)*17 - 3*16 = 241 ∧ 272 < 2*241 := by decide

-- Uniform denominator bound and explicit perturbation separation.
theorem rational_gap : (3000 : Nat)*136*17*16^2 < 10^10 := by decide

theorem perturbation_positive_elsewhere :
    (270 : Int)*105*10^61 > 120*17*272 := by decide

#print axioms lap_p4_cleared
#print axioms lap_p2_squared_cleared
#print axioms simplex_ratio
#print axioms two_value_reduction
#print axioms two_value_impossible
#print axioms three_value_weighted_square
#print axioms three_value_no_divisibility
#print axioms ratio_denominator
#print axioms ratio_denominator_equality
#print axioms ratio_constants
#print axioms rational_gap
#print axioms perturbation_positive_elsewhere

end StrictSosEndpointAgent12
