import Lean

-- Positivity of every nonlinear coefficient in the hyperbolic series.
theorem hyperbolic_coefficient (k : Nat) (hk : k >= 1) : 4^k >= 4*k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k = 0
    · subst k; decide
    · have hpos : k >= 1 := by omega
      have hh := ih hpos
      rw [Nat.pow_succ]
      omega

-- The exact identity behind 4F's lower bound after multiplying by 300.
theorem compensation_polynomial (v : Int) :
  300 - 600*v + 800*v^3 + 160*v^5 +
    (2-4*v)*(150*v^2+60*v^4) -
    (75*v^4+60*v^6+12*v^8) =
  300*(1-v)^2 + 200*v^3+45*v^4-80*v^5-60*v^6-12*v^8 := by
  grind

theorem compensation_reserve : (200:Int)-80-60-12 = 48 := by decide
theorem square_completion_slack : (7:Int)*2 < 48 := by decide
theorem triple_counterexample_margin : (9:Int)*109 - 4*70 - 650 > 0 := by decide
theorem log_three_lower : (1200:Int)+100+15 > 12*109 := by decide
theorem singleton_score_identity (n p : Int) :
  n*p*p + (1-2*p) - (1-n*p)^2 = (n-1)*p*(2-n*p) := by grind

#print axioms hyperbolic_coefficient
#print axioms compensation_polynomial
#print axioms compensation_reserve
#print axioms square_completion_slack
#print axioms triple_counterexample_margin
#print axioms log_three_lower
#print axioms singleton_score_identity
