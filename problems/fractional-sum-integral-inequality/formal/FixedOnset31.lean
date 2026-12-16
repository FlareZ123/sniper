import Std

namespace FixedOnset31

-- Exact rational certificates for the analytic bounds in the independent
-- review and new fixed-coefficient shrinking-window theorem.
theorem review_derivatives :
    (1/6 : Rat)*(5/3+(51/100)*(2+(3/4)*(5/3))) = 3989/7200 ∧
    (1/6 : Rat)*(2*(2+(3/4)*(5/3))+(51/100)*(3+(3/2)*2+(9/16)*(5/3))) = 16061/9600 ∧
    (2 : Rat)*3989/7200+(51/100)*16061/9600+2000000/117649 < 20 ∧
    (6 : Rat)*(2/(49/100)^3+(11/2)/(49/100)^2+(185/16)/(49/100)) < 400 := by grind

theorem review_root_and_inverse :
    (85/9216 : Rat)+55/34992+5/31104+1/768 < 1/64 ∧
    (25/256 : Rat)+5/16+25/1296 < 1/2 ∧
    (91/72 : Rat)/(63/5) > 1/10 ∧
    (25/324 : Rat) < 2/25 := by grind

theorem alternate_corridor :
    (63/50 : Rat)*(1+1/1000+34/1000000)-1157/900+7/1000+1/10000 < 0 ∧
    (62/45 : Rat)*(1-34/810000)*(89/90)-4/3-7/900-1/10000 > 0 ∧
    (2/81 : Rat)+7/108+1/1200 < (1/32-1/81)*8 := by grind

theorem third_derivative_bounds :
    (6 : Rat)+(9/4)*3+(27/16)*2+(27/64)*(5/3) = 1077/64 ∧
    (3*(111/16 : Rat)+(51/100)*(1077/64))/6 = 62709/12800 ∧
    1/(499/1000 : Rat)^2+4/9+(51/100)*(5/3)/6+(501/1000)*(3989/7200) < 5 ∧
    (6 : Rat)/(499/1000)^4+6/(3/2)^4+3*16061/9600+(501/1000)*62709/12800 < 110 ∧
    (1 : Rat)/(49/100)^2+(3/4)/(49/100) < 23/4 ∧
    (2 : Rat)/(49/100)^3+(3/2)/(49/100)^2+(9/16)/(49/100) < 25 ∧
    (6 : Rat)/(49/100)^4+(9/2)/(49/100)^3+(27/16)/(49/100)^2+(27/64)/(49/100) < 151 := by grind

theorem logarithmic_bounds :
    (110 : Rat)/(5/4)+3*20*5/(5/4)^2+2*(5/(5/4))^3 = 408 ∧
    (408+151+3*25*(23/4)+2*(23/4)^3+16 : Rat)/6 < 232 ∧
    (20/(5/4)+(5/(5/4))^2+25+(23/4)^2+4 : Rat)/2 < 48 := by grind

theorem expansion_constants :
    (16+696/6 : Rat)/(1-2/1000) < 133 ∧
    (6+28/1000+133/1000000 : Rat) < 61/10 ∧
    (28+133/1000 : Rat) < 29 ∧
    (29 : Rat)*(61/10+6)/2 < 176 ∧
    (20/19 : Rat)*(61/10)^3/6 < 40 ∧
    ((133/36 : Rat)+176/6+40)/81 < 1 := by grind

theorem log_expansion_identity (t p q r d : Rat) :
    2*(t+p*d+q*d^2+r*d^3) =
      (1-2*d)*(2*t+(4*t+2*p)*d+(8*t+4*p+2*q)*d^2) +
      (16*t+8*p+4*q+2*r)*d^3 := by grind

theorem moment_derivative_constants :
    (51/100 : Rat)/6*(2+2+2/3) < 2/5 ∧
    1/((49/100 : Rat)*(149/100))+1/2 < 15/8 ∧
    (3+(51/100)*(15/2+9/4) : Rat)/3 < 3 ∧
    1/(49/100 : Rat)^2+(15/2+9/4)/6 < 6 ∧
    (202/100 : Rat)*(2/5)+(51/100)*(151/100)*3+
      (102/100)*(15/8)+(51/100)^2*6+
      2*(202/100)/(4-(51/100)^2)+4*(51/100)^2*(151/100)/(4-(51/100)^2)^2 < 8 := by grind

theorem window_constants :
    (5/4 : Rat)*(499/1000) > 3/5 ∧
    (8 : Rat)/(3/5)+(4/5)*4/(3/5)^2 < 23 ∧
    (63/5 : Rat)*(1+1/1000+34/1000000) < 13 ∧
    (5/4 : Rat)/13 > 1/11 ∧
    (4/3 : Rat)+275/1000+1 < 3 ∧
    (7/5 : Rat)*(1/2)*(3/2)/(1-3/8000) < 2 ∧
    (12 : Rat)/(1-3/8000) < 13 ∧
    (3/5 : Rat)*25 > 14 ∧
    (275+23 : Rat) < (27/4)^3 := by grind

theorem logarithm_cutoffs :
    (11 : Nat)^27 < 1000^4*4^27 ∧ 27^7 > (1000 : Nat)*10^7 ∧
    3^8 < (10000 : Nat) ∧ 8^5 > (100 : Nat)*3^5 := by decide

#print axioms review_derivatives
#print axioms review_root_and_inverse
#print axioms alternate_corridor
#print axioms third_derivative_bounds
#print axioms logarithmic_bounds
#print axioms expansion_constants
#print axioms log_expansion_identity
#print axioms moment_derivative_constants
#print axioms window_constants
#print axioms logarithm_cutoffs

end FixedOnset31
