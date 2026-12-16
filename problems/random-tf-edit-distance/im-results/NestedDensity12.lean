import Std

/-! Rational algebra for the nested Bernoulli martingale.  This file checks
conditional means and bracket-rate factors.  The stochastic process and
martingale functional CLT are proved analytically in the accompanying note. -/
namespace NestedDensity12

/-- The expected value of the unscaled future martingale at q, conditional
on a missing edge at p. The conditional probability of adding it is (q-p)/(1-p). -/
theorem future_regression (p q : Rat) (hp : 1-p ≠ 0) (hq : 1-q ≠ 0) :
    (q-p)/(1-p) + (1-(q-p)/(1-p)) * (-q/(1-q)) = -p/(1-p) := by
  have hp' := Rat.mul_inv_cancel (1-p) hp
  have hq' := Rat.mul_inv_cancel (1-q) hq
  simp only [Rat.div_def]
  grind

/-- Reverse-time conditional mean given an edge present at p. -/
theorem past_regression (p q : Rat) (hp : p ≠ 0) (hq : q ≠ 0) :
    (q/p)*((1-q)/q) + (1-q/p)*(-1) = (1-p)/p := by
  have hp' := Rat.mul_inv_cancel p hp
  have hq' := Rat.mul_inv_cancel q hq
  simp only [Rat.div_def]
  grind

/-- Future bracket rate at the base density: missing-edge probability,
conditional jump hazard, and squared jump of standardized martingale. -/
theorem future_bracket_rate (p : Rat) (hp : p ≠ 0) (hc : 1-p ≠ 0) :
    (1-p) * (1/(1-p)) * ((1-p)/p) * (1/(1-p)) * (1/(1-p)) = 1/(p*(1-p)) := by
  simp only [Rat.div_def, Rat.inv_mul_rev]
  have hp' := Rat.mul_inv_cancel p hp
  have hc' := Rat.mul_inv_cancel (1-p) hc
  grind

/-- Reverse-time bracket rate at the base density. -/
theorem past_bracket_rate (p : Rat) (hp : p ≠ 0) (hc : 1-p ≠ 0) :
    p * (1/p) * (p/(1-p)) * (1/p) * (1/p) = 1/(p*(1-p)) := by
  simp only [Rat.div_def, Rat.inv_mul_rev]
  have hp' := Rat.mul_inv_cancel p hp
  have hc' := Rat.mul_inv_cancel (1-p) hc
  grind

/-- The exact multiplicative product gap telescopes.  This algebra underlies
conversion of the bit correlation rate to the feature rate by its support size. -/
theorem power_gap (r : Rat) (m : Nat) :
    1-r^m = (1-r) * ((List.range m).map (fun i => r^i)).sum := by
  induction m with
  | zero => simp; grind
  | succ m ih =>
    rw [List.range_succ, List.map_append, List.sum_append, List.map_singleton,
      List.sum_cons, List.sum_nil, Rat.add_zero, Rat.mul_add, ← ih, Rat.pow_succ]
    grind

#print axioms future_regression
#print axioms past_regression
#print axioms future_bracket_rate
#print axioms past_bracket_rate
#print axioms power_gap
end NestedDensity12
