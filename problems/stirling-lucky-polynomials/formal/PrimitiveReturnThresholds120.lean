import Std

/-!
# Scalar core of the improved primitive-return thresholds

These are exact arithmetic supplements to Agent 120's primitive-return
review.  They establish the grouped-construction fitting inequalities at the
new sufficient thresholds 54236 and 187233, the rational drift and endpoint
margins, and conversion of cumulative growth into coefficient growth.

The parking model, primitive-return probability bounds, moment/entropy
estimates, logarithm estimates and their monotonicity remain analytic in the
manuscript.  No universal unimodality or complete parking theorem is claimed
by this file.  `decide +kernel` checks the finite rational calculations by
trusted kernel reduction, unfolding the irreducible rational operations.
-/

namespace PrimitiveReturnThresholds120

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Clears denominators from n ≥ 512+(111/8)(k-1). -/
theorem construction_fit_row1 (n k : Nat) (hk : 1 ≤ k)
    (hn : 54236 ≤ n) (hrange : 14 * (k + 1) ≤ n) :
    4096 + 111 * (k - 1) ≤ 8 * n := by
  omega

/-- Clears denominators from n ≥ 2048+(55/4)(k-1). -/
theorem construction_fit_row2 (n k : Nat) (hk : 1 ≤ k)
    (hn : 187233 ≤ n) (hrange : 139 * (k + 1) ≤ 10 * n) :
    8192 + 55 * (k - 1) ≤ 4 * n := by
  omega

theorem fit_endpoint_row1 :
    14 * (3873 + 1) = 54236 ∧
    4096 + 111 * (3873 - 1) = 8 * 54236 := by
  decide

theorem fit_endpoint_row2 :
    139 * (13469 + 1) = 10 * 187233 ∧
    8192 + 55 * (13469 - 1) = 4 * 187233 := by
  decide

def drift1 : Rat := 27 / 125 - (2 * (41 / 20) + 412 / 125 - 219 / 50) / 14

def drift2 : Rat := 27 / 125 - (2 * (41 / 20) + 412 / 125 - 881 / 200) / (139 / 10)

def constant1 : Rat := 2 * (219 / 50) + 2 - 412 / 125

def constant2 : Rat := 2 * (881 / 200) + 2 - 412 / 125

def endpointMargin1 : Rat := drift1 * 54236 - constant1 - 8 * (347 / 500)

def endpointMargin2 : Rat := drift2 * 187233 - constant2 - 9 * (347 / 500)

theorem drift_row1 : drift1 = 1 / 1750 ∧ 0 < drift1 := by
  decide +kernel

theorem drift_row2 : drift2 = 57 / 69500 ∧ 0 < drift2 := by
  decide +kernel

theorem constants_at_least_half : (1 / 2 : Rat) ≤ constant1 ∧
    (1 / 2 : Rat) ≤ constant2 := by
  decide +kernel

theorem endpoints_below_powers : 54236 < 2 ^ 16 ∧ 187233 < 2 ^ 18 := by
  decide

theorem endpoint_margin_row1 : endpointMargin1 = 2247 / 125 ∧ 0 < endpointMargin1 := by
  decide +kernel

theorem endpoint_margin_row2 : endpointMargin2 = 69899 / 500 ∧ 0 < endpointMargin2 := by
  decide +kernel

/-- Exact conversion for nonnegative integer cumulative coefficients. -/
theorem coefficient_difference_growth (F Fnext a : Nat)
    (hgrowth : 2 * F < Fnext) (hprevious : a ≤ F) : a < Fnext - F := by
  omega

/-- Equivalent form using the actual coefficient-to-cumulative identity. -/
theorem coefficient_growth (F Fnext a anext : Nat)
    (hgrowth : 2 * F < Fnext) (hprevious : a ≤ F)
    (hcumulative : Fnext = F + anext) : a < anext := by
  omega

#print axioms construction_fit_row1
#print axioms construction_fit_row2
#print axioms fit_endpoint_row1
#print axioms fit_endpoint_row2
#print axioms drift_row1
#print axioms drift_row2
#print axioms constants_at_least_half
#print axioms endpoints_below_powers
#print axioms endpoint_margin_row1
#print axioms endpoint_margin_row2
#print axioms coefficient_difference_growth
#print axioms coefficient_growth

end PrimitiveReturnThresholds120
