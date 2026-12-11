import Std
open Std
namespace BallotLinear74
abbrev Q := Rat

theorem tail_drift (a r : Q) (hr : 0 ≤ r) (ha : 128*r ≤ a) :
    4/9*(a-r)-16*r ≥ a/4 := by grind

theorem rare_event_constants :
    (1-(1/128:Q)*4)⁻¹ < 9/8 ∧
    (1+2*(1/128:Q)) < 9/8 ∧
    (2:Q)*(9/8)^2 < 3 ∧
    (5:Q)*(1/128)^2 < 1/13 ∧
    (1:Q)-14/128 ≥ 7/8 ∧
    (11/10:Q)^2 ≥ 8/7 ∧
    (16:Q)^2 ≥ 4*60 ∧
    (8:Q)^2 ≥ 60 ∧
    (3/4:Q)^2 ≥ 1/2 := by decide +kernel

theorem correction_constants :
    (12+12*(1/128:Q))*(5/4)^2 ≤ (35/8)^2 ∧
    (60+40*(1/128:Q))*(11/8)^2 ≤ 11^2 ∧
    (11:Q)^2 ≤ 128 ∧
    35/8+1+(102/128:Q) ≤ 25/4 ∧
    (25/4:Q)^2*(1/128)*(8/7) < (3/5)^2 ∧
    (9:Q)*(3/4)*(8/7)*(1/128) ≤ 1/16 := by decide +kernel

theorem tail_series (t : Q) (ht : 0 ≤ t) (h : t ≤ 1/5) :
    4-3*t ≤ 6*(1-t)^2 := by
  have h1 : 0 ≤ t*t := Rat.mul_nonneg ht ht
  grind

theorem high_block_constants :
    (24/128:Q)+1 = 19/16 ∧
    (768/128:Q) = 6 ∧
    (2-3/128:Q)*(16/19)-1-1/128 ≥ 5/8 ∧
    (32/5:Q)/128 = 1/20 := by decide +kernel

theorem linear_margin (r : Q) (hr : 8 ≤ r) :
    r-1-3*r/5-r/16-11/10 ≥ 3*r/40 ∧
    (11/10)*(r+1)+3*r/5 ≤ 2*r := by grind

#print axioms tail_drift
#print axioms rare_event_constants
#print axioms correction_constants
#print axioms tail_series
#print axioms high_block_constants
#print axioms linear_margin
end BallotLinear74
