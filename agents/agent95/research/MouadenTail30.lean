import Lean

/-! Rational subcertificates for a uniform cutoff-30 tail theorem.
    Real integrals, analytic expansions and the derivative-sign argument
    are in the accompanying manuscript, not asserted as Lean theorems. -/
namespace MouadenTail30

def T : Rat := 30
def elo : Rat := 271/100
def z3partial : Rat := (List.range 10).foldl (fun s (j : Nat) => s + 1/((j : Rat)+1)^3) 0
def z3lo : Rat := z3partial+1/(2*11^2)
def z3hi : Rat := z3partial+1/(2*10^2)
def z5hi : Rat := 1+1/2^5+1/3^5+1/4^5+1/(4*4^4)

theorem e_lower_partial_sum : (1:Rat)+1+1/2+1/6+1/24+1/120 > elo := by decide +kernel
theorem M_lower : (314/100:Rat)^2/3-37/12 > 1/5 := by decide +kernel
theorem M_upper : (22/7:Rat)^2/3-37/12 < 1/4 := by decide +kernel
theorem z3_lower : z3lo > 6/5 := by decide +kernel
theorem z3_upper : z3hi < 1203/1000 := by decide +kernel
theorem M1_upper : 4*(1203/1000:Rat)-25/6 < (13/4)*(1/5) := by decide +kernel
theorem M2_upper : 2*(6*(22/7:Rat)^4/90+((22/7:Rat)^2/6)^2-2*(6/5)-21/4) < 16*(1/5) := by decide +kernel
theorem M3_upper : 6*(8*z5hi+4*((22/7:Rat)^2/6)*z3hi-6*(314/100:Rat)^4/90-19/3) < 105*(1/5) := by decide +kernel

-- The cubic majorants, obtained also by positive Taylor coefficients at u=1/2.
theorem V_identity (u : Rat) :
  (1+2*u+3*u^2+10*u^3)*(1-u)^2-1 = u^3*(1-2*u)*(6-5*u) := by grind
theorem C1_identity (u : Rat) :
  (1+4*u+9*u^2+54*u^3)*(1-u)^3-(1+u) = u^3*(1-2*u)*(27*u^2-63*u+38) := by grind
theorem C2_identity (u : Rat) :
  (2+12*u+36*u^2+376*u^3)*(1-u)^4-(2+4*u) =
  2*u^3*(1-2*u)*(148-371*u+320*u^2-94*u^3) := by grind

def V (u : Rat) := 1/(1-u)^2
def C1 (u : Rat) := (1+u)/(1-u)^3
def C2 (u : Rat) := (2+4*u)/(1-u)^4

theorem weights_cut : V (9/10)=100 ∧ C1 (9/10)=1900 ∧ C2 (9/10)=56000 := by decide +kernel

-- Derivative-envelope bounds at 15 (A) and 27 (all required derivatives).
def hb (s m b2 b3 : Rat) : Rat :=
  1/6+1/s+7/s^2+19/s^3+m*(1/2+2/s+7/s^2)/s+b2*(1+2/s)/s^2+b3/s^3

theorem A_envelope : hb 15 2 1 0 / (1-4/elo^15) < 2/5 := by decide +kernel
theorem tail_envelope : hb 27 6 15 20 / (1-64/elo^27) < 2/5 := by decide +kernel

def eHalf : Rat := 1+1/2+1/8+1/48+1/384
def mass (s eLow : Rat) := (2/5)*(s^3+3*s^2+6*s+6)/eLow/(1/5)
def I15 : Rat := mass 15 (elo^15)
def I18 : Rat := mass 18 (elo^18)
def I21 : Rat := mass 21 (elo^21)
def I24 : Rat := mass 24 (elo^24)
def I255 : Rat := mass (51/2) (elo^25*eHalf)
def middle (W : Rat → Rat) : Rat :=
  W (3/5)*I15+W (7/10)*I18+W (4/5)*I21+W (17/20)*I24+W (9/10)*I255

theorem half_mass : I15 < 27/10000 := by decide +kernel
theorem middle_V : middle V < 2/100 := by decide +kernel
theorem middle_C1 : middle C1 < 86/1000 := by decide +kernel
theorem middle_C2 : middle C2 < 68/100 := by decide +kernel

def H : Rat := (2/5)*27^3/elo^27
theorem terminal_error_small : ((T^2+4*T+2)/5+23)*H*T^3/(1/5) < 1/2 := by decide +kernel

theorem B0_lower : 1-27/10000-(1/2)/T^2 > 99/100 := by decide +kernel
theorem B0_upper : 1+2*(13/4)/T+3*16/T^2+10*105/T^3+2/100+(1/2)/T^2 < 134/100 := by decide +kernel
theorem B1_lower : 1-27/10000-(1/2)/T > 97/100 := by decide +kernel
theorem B1_upper : 1+4*(13/4)/T+9*16/T^2+54*105/T^3+86/1000+(1/2)/T < 192/100 := by decide +kernel
theorem B2_upper : 2+12*(13/4)/T+36*16/T^2+376*105/T^3+68/100+1/2 < 66/10 := by decide +kernel

theorem g0_small : (1+T/2)/elo^15 < 1/100 := by decide +kernel
theorem g0_t_small : 10*T*(1+T/2)/elo^15 < 1/2 := by decide +kernel
theorem g1_small : ((T/2)^2+T+2)/elo^15 < 1/10000 := by decide +kernel
theorem denom_upper : 4+1/2+(1/8)/T^2 < 5 := by decide +kernel
theorem denom_prime_upper : 8+100/10000+(1/8)/T < 9 := by decide +kernel
theorem denom_second_upper : (32+2000/10000+1/8:Rat) < 33 := by decide +kernel

theorem quotient_positive_upper : (134/100:Rat)*(1/4)/(99/100) < 1 := by decide +kernel
theorem quotient_prime_lower : ((97/100)-(134/100)*10/T)/(1+5/T) > 44/100 := by decide +kernel
theorem quotient_prime_upper : (192/100+(134/100)*10/T)/(99/100) < 5/2 := by decide +kernel
theorem quotient_second_upper : ((66/10)+2*(192/100)*10/T+(134/100)*34/T+2*(134/100)*100/T^2)/(99/100) < 98/10 := by decide +kernel
theorem quotient_log_slope : (98/10:Rat)/(44/100) < 23 := by decide +kernel

theorem remainder_small : 512*T^2/elo^30 < 1/100 := by decide +kernel
theorem r0_lower : T^2/12-(5/2)*T+13-26/T-1/100 > 0 := by decide +kernel
theorem r0_lower_increasing : T/6-5/2 > 0 := by decide +kernel
theorem r0_upper : (13+1/4+1/100:Rat) < (5/2)*T := by decide +kernel
theorem r0_prime_lower : 1/3-(5/2+1/100)/T > 249/1000 := by decide +kernel
theorem r0_prime_upper : 26/T^2+1/100 < 5/2 := by decide +kernel
theorem r0_second_lower : 1/3-52/T^3-1/100 > 3/10 := by decide +kernel
theorem r0_second_upper : (1/3+1/100:Rat) < 7/20 := by decide +kernel
theorem fprime_lower : 1-1/T-(1/3)/(1/12)/T > 83/100 := by decide +kernel
theorem A_ratio_upper : 2*(1+3/T+6/T^2+6/T^3) < 9/4 := by decide +kernel

theorem U_ratio_lower : ((83/100)-20/T^2-(9/4)*34/T^3)/(1+(9/4)*10/T^2) > 78/100 := by decide +kernel
theorem high_log_difference : 23/T < 78/100 := by decide +kernel
theorem p_lower : 1-2/T-10/T^2 > 92/100 := by decide +kernel
theorem pprime_positive : 2-34/T-100/T^2 > 0 := by decide +kernel
theorem Xprime_lower : (1:Rat)-(7/20)/(6*(249/1000)^2) > 5/100 := by decide +kernel
theorem log_z_upper : (23+(7/20)/(249/1000))/T < 92/100 := by decide +kernel
theorem zprime_upper : (98/10:Rat)/(249/1000)+(5/2)*(7/20)/(249/1000)^2 < 54 := by decide +kernel
theorem low_Sprime_negative : -(92/100)*(5/100)+54*(1/4)/T^4 < 0 := by decide +kernel

#print axioms M3_upper
#print axioms C2_identity
#print axioms middle_C2
#print axioms terminal_error_small
#print axioms quotient_second_upper
#print axioms U_ratio_lower
#print axioms low_Sprime_negative
end MouadenTail30
