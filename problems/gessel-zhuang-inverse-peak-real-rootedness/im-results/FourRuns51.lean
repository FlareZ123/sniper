import Std

/-! Rational constants for the four-run pole estimates. The complex analytic
proof and finite root isolator are separate; these are scalar certificates. -/

theorem four_runs_small_gap :
    (7/5 : Rat) * (1 - 1/48 - 1/1280) > 34/25 ∧
    (16/25 : Rat)^3 > 1/4 ∧
    (34/25 : Rat) - 16/25 = 18/25 := by decide +kernel

theorem four_runs_derivative_constants :
    (36/35 : Rat)^3 * (2*(1+1/720)^2 + 1/14400 + 1/360 + 1/(36*14400)) < 5/2 ∧
    (6/5 : Rat) * (72/35+1/100) < 5/2 := by decide +kernel

theorem four_runs_amplitude_constants :
    (20 : Rat)^2 * (1+1/256) < 21^2 ∧
    (5 : Rat)^2 * (1+1/256) < (51/10)^2 ∧
    (88/9 : Rat)*(10/7) < 14 ∧
    (12/5 : Rat)*(3/2)*(8/5) < 6 ∧
    (8/5 : Rat)^3 > 4 ∧
    (4 : Rat)/(5/3)+1 < 18/5 := by decide +kernel

theorem four_runs_exp_constants :
    (1+1+1/2+1/6+1/24+1/120 : Rat) > 27/10 ∧
    (27/10 : Rat)^3 > 19 ∧
    (19 : Rat)*(1+21/50+(21/50)^2/2) > 28 ∧
    (19 : Rat)^2*(1+23/50) > 500 := by decide +kernel

theorem four_runs_p_maxima :
    (27 : Rat)/(19*(18/25)^3) < 4 ∧
    (27 : Rat)/(19*(34/25)^3) < 3/5 ∧
    (27 : Rat)/(19*(7/10)^3) < 9/2 := by decide +kernel

theorem four_runs_p_margin :
    (21 : Rat)*4/120 + (8/120+16/120^2)*(3/5) < 1 ∧
    (14 : Rat)/19^2 + (8/120+16/120^2)*(9/2) < 1 := by decide +kernel

theorem four_runs_l_phase_bounds :
    ((9*(157/50)/4-1/16)/(245/168) : Rat) > 19/4 ∧
    (5*(22/7)/(4*(7/5)) : Rat) < 3 ∧
    ((157/50)/(65/42) : Rat) > 2 ∧
    (7/4+1/120 : Rat) < 2*(157/50)/3 ∧
    (7/4 : Rat) < 2-1/120 ∧
    (2*(34/25)+(34/25)^3*4/3 : Rat) > 4 := by decide +kernel

theorem four_runs_l_margin :
    ((51/10)*(19/4)/28+8*(19/4)/500 : Rat) < 99/100 ∧
    (6/19^2+240/2^21 : Rat) < 99/100 ∧
    (2 : Nat)^12 > 100 ∧ (2 : Nat)^42 > 100 := by decide +kernel

#print axioms four_runs_small_gap
#print axioms four_runs_derivative_constants
#print axioms four_runs_amplitude_constants
#print axioms four_runs_exp_constants
#print axioms four_runs_p_maxima
#print axioms four_runs_p_margin
#print axioms four_runs_l_phase_bounds
#print axioms four_runs_l_margin
