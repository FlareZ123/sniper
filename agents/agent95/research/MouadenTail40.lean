import Lean

/-! Exact rational certificates for the cutoff-40 tail theorem.
    These check polynomial inequalities and all numerical constants. The
    harmonic bounds, integration and calculus arguments are in the manuscript. -/
namespace MouadenTail40

def T : Rat := 40
def elo : Rat := 271/100

theorem e_lower_partial_sum : (1:Rat)+1+1/2+1/6+1/24+1/120 > elo := by decide +kernel
theorem M_lower : (314/100:Rat)^2/3-37/12 > 1/5 := by decide +kernel
theorem M_upper : (22/7:Rat)^2/3-37/12 < 1/4 := by decide +kernel
theorem M1_upper : 4*(1+1/8+1/27+1/18:Rat)-25/6 < 4/5 := by decide +kernel
theorem M2_upper : 2*(6*(22/7:Rat)^4/90+((22/7:Rat)^2/6)^2-2*(1+1/8+1/27)-21/4) < 4 := by decide +kernel

-- At p=2, multiply the three weight inequalities by (1-u)^k.
theorem weightV_identity (u : Rat) :
  (1+2*u+8*u^2)*(1-u)^2-1 = u^2*(1-2*u)*(5-4*u) := by grind
theorem weightC1_identity (u : Rat) :
  (1+4*u+36*u^2)*(1-u)^3 - ((1-u)+2*u) =
    u^2*(1-2*u)*(18*u^2-43*u+27) := by grind
theorem weightC2_identity (u : Rat) :
  (2+12*u+224*u^2)*(1-u)^4 - (2*(1-u)^2+8*u*(1-u)+6*u^2) =
    2*u^2*(1-2*u)*(94-228*u+193*u^2-56*u^3) := by grind
theorem cubic_positive_expansion (u : Rat) :
  94-228*u+193*u^2-56*u^3 =
    56*(1/2-u)^3+109*(1/2-u)^2+77*(1/2-u)+85/4 := by grind
theorem weight_at_cut :
    (1-(3/4:Rat))^2*16=1 ∧
    (1-(3/4:Rat))^3*112=(1-3/4)+2*(3/4:Rat) ∧
    (1-(3/4:Rat))^4*1280=2*(1-3/4)^2+8*(3/4)*(1-3/4)+6*(3/4:Rat)^2 := by decide +kernel

-- |(d/dt-n)^m P_n| <= n^m t^3/2 for t>=20 and 2<=m<=6.
theorem harmonic_coeff_bound :
  (1/6+1/20+7/400+19/8000:Rat)+6*(1/2+2/20+7/400)/20+
  15*(1+2/20)/400+20/8000 < 1/2 := by decide +kernel
theorem harmonic_geometric : 64/elo^20 < 1/2 := by decide +kernel

def H0 : Rat := (T/2)^3 / elo^20
def H1 : Rat := (3*T/4)^3 / elo^30

theorem tail_mass_factor : 1+6/T+24/T^2+48/T^3 < 6/5 := by decide +kernel
theorem tail_mass_small : (6/5)*H0/(1/5) < 1/8000 := by decide +kernel
theorem terminal_error_small : (T^2+5*T+20)*H1*T^3/(2*(1/5)) < 5/6 := by decide +kernel

theorem B0_lower : 1-1/8000-(5/6)/T^2 > 99/100 := by decide +kernel
theorem B0_upper : 1+2*4/T+8*20/T^2+16/8000+(5/6)/T^2 < 135/100 := by decide +kernel
theorem B1_lower : 1-1/8000-(5/6)/T > 95/100 := by decide +kernel
theorem B1_upper : 1+4*4/T+36*20/T^2+112/8000+(5/6)/T < 2 := by decide +kernel
theorem B2_upper : 2+12*4/T+224*20/T^2+1280/8000+5/6 < 72/10 := by decide +kernel

-- Exact g-tail moment bounds, uniform after multiplying by the
-- indicated positive powers of t and checking monotonicity in t>=40.
theorem g0_small : (1+T/2)/elo^20 < 1/100 := by decide +kernel
theorem g0_t_small : 4*T*(1+T/2)/elo^20 < 1/2 := by decide +kernel
theorem g1_small : ((T/2)^2+T+2)/elo^20 < 1/100000 := by decide +kernel
theorem denom_upper : 4+1/2+(5/24)/T^2 < 5 := by decide +kernel
theorem denom_prime_upper : 8+16/100000+(5/24)/T < 9 := by decide +kernel
theorem denom_second_upper : (32+128/100000+5/24:Rat) < 33 := by decide +kernel

theorem quotient_positive_upper : (135/100:Rat)*(1/4)/(99/100) < 1 := by decide +kernel
theorem quotient_prime_lower : ((95/100)-(135/100)*10/T)/(1+5/T) > 27/50 := by decide +kernel
theorem quotient_prime_upper : (2+(135/100)*10/T)/(99/100) < 5/2 := by decide +kernel
theorem quotient_second_upper : ((72/10)+2*2*10/T+(135/100)*34/T+2*(135/100)*100/T^2)/(99/100) < 97/10 := by decide +kernel
theorem quotient_log_slope : (97/10:Rat)/(27/50) < 18 := by decide +kernel

-- r0=-f/g bounds from the first exponential harmonic.
theorem remainder_small : 512*T^2/elo^40 < 1/100 := by decide +kernel
theorem r0_lower : 1/6-(5/2)/T-26/T^3-(1/100)/T^2 > 1/10 := by decide +kernel
theorem r0_upper : (13+1/4+1/100:Rat) < (5/2)*T := by decide +kernel
theorem r0_prime_lower : 1/3-(5/2+1/100)/T > 27/100 := by decide +kernel
theorem r0_prime_upper : 26/T^2+1/100 < 5/2 := by decide +kernel
theorem r0_second_lower : 1/3-52/T^3-1/100 > 3/10 := by decide +kernel
theorem r0_second_upper : (1/3+1/100:Rat) < 7/20 := by decide +kernel
theorem fprime_lower : 1-1/T-(1/3)/(1/10)/T > 89/100 := by decide +kernel
theorem A_ratio_upper : (5/3)*(1+3/T+6/T^2+6/T^3) < 2 := by decide +kernel

theorem U_ratio_lower : ((89/100)-20/T^2-68/T^3)/(1+20/T^2) > 85/100 := by decide +kernel
theorem high_log_difference : 18/T < 85/100 := by decide +kernel
theorem p_lower : 1-2/T-10/T^2 > 94/100 := by decide +kernel
theorem pprime_positive : 2-34/T-100/T^2 > 0 := by decide +kernel
theorem Xprime_lower : (1:Rat)-(7/20)/(6*(27/100)^2) > 19/100 := by decide +kernel
theorem log_z_upper : (18+(7/20)/(27/100))/T < 94/100 := by decide +kernel
theorem zprime_upper : (97/10:Rat)/(27/100)+(5/2)*(7/20)/(27/100)^2 < 48 := by decide +kernel
theorem low_Sprime_negative : -(94/100)*(19/100)+12/T^4 < 0 := by decide +kernel

-- Symbolic cross-multiplied derivative identity for the low-order case.
theorem low_derivative_factor (r r0 rp r0p w p X z Y : Rat)
    (hX : r0p*X = r0-r) (hz : r0p*z = -rp) (hY : w*Y = (w+1)*z) :
    (1+w)*rp+w*(1+w)*r0p-p*w*(r0-r) =
      w*r0p*(1+w-p*X-Y) := by
  calc
    (1+w)*rp+w*(1+w)*r0p-p*w*(r0-r) =
      -(1+w)*(r0p*z)+w*(1+w)*r0p-p*w*(r0p*X) := by rw [hX, hz]; grind
    _ = w*(1+w)*r0p-p*w*r0p*X-r0p*((w+1)*z) := by grind
    _ = w*r0p*(1+w-p*X-Y) := by rw [← hY]; grind

#print axioms weightV_identity
#print axioms weightC1_identity
#print axioms weightC2_identity
#print axioms cubic_positive_expansion
#print axioms tail_mass_small
#print axioms terminal_error_small
#print axioms B2_upper
#print axioms quotient_second_upper
#print axioms U_ratio_lower
#print axioms low_Sprime_negative
#print axioms low_derivative_factor
end MouadenTail40
