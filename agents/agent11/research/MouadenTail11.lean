import Lean

/-! Rational constants for the analytic uniform tail-unimodality proof.
    Real differentiation and integral estimates are in the accompanying manuscript. -/
namespace MouadenTail11

theorem e_base : (271/100 : Rat) < 1+1+1/2+1/6+1/24+1/120 := by grind
theorem exp40 : (271/100 : Rat)^40 > 200000000000000000 := by grind
theorem p0 : (1/6+1/40+7/40^2+19/40^3 : Rat) < 1/5 := by grind
theorem p1 : (1/2+2/40+7/40^2 : Rat) < 3/5 := by grind
theorem p2 : (1+2/40 : Rat) < 11/10 := by grind
theorem harmonic_bound : (1/5+6*(3/5)/40+15*(11/10)/40^2+20/40^3 : Rat) < 1/3 := by grind
theorem geometric_bound : (64*(100/271)^40 : Rat) < 1/2 := by grind
theorem tail_integral : (1+3/40+6/40^2+6/40^3 : Rat) < 2 := by grind
theorem tail_error : (2*(21/20)^2*80^8/4*(100/271)^40 : Rat) < (1/5)/20 := by grind
theorem regular_g_mass : (1-41*(100/271)^40 : Rat) > 99/100 := by grind
theorem ratio_remainder : (512*80^2*(100/271)^80 : Rat) < 1/100 := by grind
theorem ratio_lower : (1/6-(5/2)/80-26/80^3-(1/100)/80^2 : Rat) > 1/8 := by grind
theorem ratio_upper : ((53/4+1/100)/80 : Rat) < 5/2 := by grind
theorem ratio_derivative_lower : (1/3-(5/2+1/100)/80 : Rat) > 3/10 := by grind
theorem ratio_derivative_upper : (26/80^2+1/100 : Rat) < 5/2 := by grind
theorem ratio_second_lower : (1/3-52/80^3-1/100 : Rat) > 3/10 := by grind
theorem ratio_second_upper : (1/3+1/100 : Rat) < 7/20 := by grind
theorem A_over_f : ((4/3)*(1+3/80+6/80^2+6/80^3) : Rat) < 2 := by grind
theorem fprime_over_f : (1-(1+8/3)/80 : Rat) > 4/5 := by grind

-- B0 bounds: M1/M < 5 and t >= 80, combined normalized error < M/(20 t^3).
theorem B_lower : (1-1/(20*80^2) : Rat) > 9/10 := by grind
theorem B_upper : (1+6*5/80+1/(20*80^2) : Rat) < 3/2 := by grind
theorem Bprime_lower : (1-1/(20*80) : Rat) > 9/10 := by grind
theorem Bprime_upper : (1+22*5/80+1/(20*80) : Rat) < 5/2 := by grind
theorem Bsecond_upper : (2+124*5/80+1/20 : Rat) < 11 := by grind

theorem ratio_Gprime : (9/(99/100) : Rat) < 10 := by grind
theorem ratio_Gsecond : (33/(99/100) : Rat) < 34 := by grind
theorem rprime_lower : ((9/10-(3/2)*10/80)/(1+5/80) : Rat) > 13/20 := by grind
theorem rprime_upper : ((5/2+(3/2)*10/80)/(99/100) : Rat) < 3 := by grind
theorem rsecond_upper : ((11+2*(5/2)*10/80+(3/2)*34/80+2*(3/2)*100/80^2)/(99/100) : Rat) < 13 := by grind
theorem r_upper : ((3/2)*(1/4)/(99/100) : Rat) < 1 := by grind

theorem Uprime_positive : (1-20/80^2 : Rat) > 0 := by grind
theorem U_log_derivative : ((4/5-20/80^2-68/80^3)/(1+20/80^2) : Rat) > 3/4 := by grind
theorem V_log_derivative : (13/(13/20)/80 : Rat) < 3/4 := by grind

theorem p_lower : (1-2/80-10/80^2 : Rat) > 97/100 := by grind
theorem pprime_positive : (2-34/80-100/80^2 : Rat) > 0 := by grind
theorem Xprime_lower : (1-(7/20)/(6*(3/10)^2) : Rat) > 1/3 := by grind
theorem zprime_upper : (13/(3/10)+3*(7/20)/(3/10)^2 : Rat) = 55 := by grind
theorem z_lower : ((13/20)/(1/3) : Rat) = 39/20 := by grind
theorem zplus_positive : (55/(39/20)/80 : Rat) < 97/100 := by grind
theorem S_decreasing : (-(97/100)/3+14/80^4 : Rat) < 0 := by grind

-- Quotient-rule numerator after replacing w' by -p*w.
theorem derivative_numerator (r r0 dr dr0 w p : Rat) :
  (dr-p*w*r0+w*dr0)*(1+w)+(r+w*r0)*p*w =
  (1+w)*dr+w*(1+w)*dr0-p*w*(r0-r) := by grind

-- The tail bulk coefficients arise from differentiating t^-1 (1-s/t)^-p.
-- Clearing denominator factors, with u=s/t, C1 and C2 as in the manuscript.
theorem bulk_first_poly (p u : Rat) :
    (1-u)+p*u = 1+(p-1)*u := by grind
theorem bulk_second_poly (p u : Rat) :
    2*(1-u)^2+4*p*u*(1-u)+p*(p+1)*u^2 =
    2+4*(p-1)*u+(p-1)*(p-2)*u^2 := by grind

#print axioms exp40
#print axioms harmonic_bound
#print axioms tail_error
#print axioms ratio_remainder
#print axioms Bsecond_upper
#print axioms rsecond_upper
#print axioms U_log_derivative
#print axioms Xprime_lower
#print axioms zplus_positive
#print axioms S_decreasing
#print axioms derivative_numerator
#print axioms bulk_second_poly
end MouadenTail11
