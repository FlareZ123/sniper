import Std

namespace SphericalGridCritic

-- The coefficient of a rounded operator after adding the strict-margin repair.
-- The unrounded coefficient is nonnegative, the rounding loss is at most
-- (eps*margin), and the repair coefficient is at least margin.
theorem repair_nonneg (a b e m : Rat)
    (he : 0 ≤ e) (he1 : e ≤ 1) (hm : 0 ≤ m)
    (ha : -(e*m) ≤ a) (hb : m ≤ b) :
    0 ≤ (1-e)*a + e*b := by
  have h1 : 0 ≤ 1-e := by grind
  have h2 : 0 ≤ a + e*m := by grind
  have h3 : 0 ≤ b-m := by grind
  have h4 := Rat.mul_nonneg h1 h2
  have h5 := Rat.mul_nonneg he h3
  have h6 := Rat.mul_nonneg (Rat.mul_nonneg he he) hm
  grind

-- Four-node repair weights; a is the total interior mass, p is the odd
-- endpoint imbalance.  The bounds encode the analytic polynomial estimates.
def plusWeight (a p : Rat) : Rat := (1-a+p)/2
def minusWeight (a p : Rat) : Rat := (1-a-p)/2

theorem repair_weights (a p : Rat) (ha : 0 ≤ a)
    (hp1 : p ≤ 1-a) (hp2 : -(1-a) ≤ p) :
    0 ≤ plusWeight a p ∧ 0 ≤ minusWeight a p ∧
      0 ≤ a/2 ∧ plusWeight a p + minusWeight a p + a/2 + a/2 = 1 := by
  unfold plusWeight minusWeight
  grind

-- Literal endpoint and parity values of the repair weights.
theorem repair_endpoint_plus : plusWeight 0 1 = 1 ∧ minusWeight 0 1 = 0 := by unfold plusWeight minusWeight; grind
theorem repair_endpoint_minus : plusWeight 0 (-1) = 0 ∧ minusWeight 0 (-1) = 1 := by unfold plusWeight minusWeight; grind
theorem repair_parity (a p : Rat) : plusWeight a (-p) = minusWeight a p := by
  unfold plusWeight minusWeight
  grind

-- The even-basis output has constant coefficient at least 1-2*c.
theorem even_constant (c q h : Rat) (hc : 0 ≤ c) (hc1 : c ≤ 1/2)
    (hq : -1 ≤ q) (hq1 : q ≤ 1) (hh : 0 ≤ h) :
    0 ≤ 1-c*(1-q) + c*(1-q)*h := by
  have h1 : 0 ≤ c*(1-q) := Rat.mul_nonneg hc (by grind)
  have h2 : 0 ≤ c*(1+q) := Rat.mul_nonneg hc (by grind)
  have h3 := Rat.mul_nonneg h1 hh
  grind

-- Nonconstant coefficients of an even-basis output.
theorem even_margin (c q z gap : Rat) (hc : 0 ≤ c)
    (hz : 0 ≤ z) (_hg : 0 ≤ gap) (hq : q ≤ 1-gap) :
    c*gap*z ≤ c*(1-q)*z := by
  have h1 : 0 ≤ 1-q-gap := by grind
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg hc h1) hz
  grind

#print axioms repair_nonneg
#print axioms repair_weights
#print axioms repair_endpoint_plus
#print axioms repair_endpoint_minus
#print axioms repair_parity
#print axioms even_constant
#print axioms even_margin
end SphericalGridCritic
