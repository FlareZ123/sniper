import Std

namespace LahReview11

-- Exact scalar checks in the analytic tail estimate of A10's saddle proof.
-- These are rational bounds, not a formalization of complex analysis.
def a : Rat := 51/10
def b : Rat := 50
def c : Rat := 1000
def lam : Rat := 54/100
def u1 : Rat := 702/100
def u2 : Rat := 32832/1000
def u3 : Rat := 1990872/10000

theorem derivative_one : (u1*a+a+lam*a*a)/2 < 30 := by decide +kernel
theorem derivative_two :
    (u2*a*a+u1*b+2*a*a+lam*a*(a*a+b))/2 < 800 := by decide +kernel
theorem derivative_three :
    (u3*a^3+3*u2*a*b+u1*c+3*a*(a*a+b)+lam*a*(a^3+3*a*b+c))/2 < 35000 := by decide +kernel

theorem amplitude_two : a^2+b < 77 := by decide +kernel
theorem amplitude_three : a^3+3*a*b+c < 1900 := by decide +kernel

theorem leibniz_budget :
    (1900 : Rat)/121^3 + 54170/121^2 + 85770/121 + 27000 < 30000 := by decide +kernel

theorem geometry_at_half : (175:Rat)/1000*(1/2)^2 + (175:Rat)/1000*(1/2) - 4375/100000 >= (3:Rat)/10*(1/2)^2 := by decide +kernel
theorem geometry_at_one : (175:Rat)/1000+(175:Rat)/1000-4375/100000 >= (3:Rat)/10 := by decide +kernel

theorem far_at_four : (4:Rat)-322/100 >= 4/6 := by decide +kernel
theorem middle_drop : (3:Rat)/10*(86/100)^2 > 22/100 := by decide +kernel
theorem local_tail_slope : (6:Rat)/11 - (6:Rat)/10*11 <= -6 := by decide +kernel
theorem far_tail_slope : (6:Rat)/4 - (256/6-1) <= -40 := by decide +kernel
theorem middle_N_slope : (7:Rat)/(2*256) - 22/100 < 0 := by decide +kernel
theorem far_N_slope : (7:Rat)/(2*256) - 4/6 < 0 := by decide +kernel

-- Pi enclosure: Machin's identity plus alternating-series bracketing.
-- For t>0, successive summands of arctan(1/t) have alternating signs.
def atanSum (t : Nat) : Nat → Rat
  | 0 => 0
  | n+1 => atanSum t n + (if n % 2 = 0 then 1 else -1) / ((2*(n:Rat)+1)*(t:Rat)^(2*n+1))

theorem machin_lower :
    (3141592653589793:Rat)/1000000000000000 < 16*atanSum 5 12 - 4*atanSum 239 5 := by decide +kernel

theorem machin_upper :
    16*atanSum 5 13 - 4*atanSum 239 4 < (3141592653589794:Rat)/1000000000000000 := by decide +kernel

#print axioms derivative_one
#print axioms derivative_two
#print axioms derivative_three
#print axioms amplitude_two
#print axioms amplitude_three
#print axioms leibniz_budget
#print axioms geometry_at_half
#print axioms geometry_at_one
#print axioms far_at_four
#print axioms middle_drop
#print axioms local_tail_slope
#print axioms far_tail_slope
#print axioms middle_N_slope
#print axioms far_N_slope
#print axioms machin_lower
#print axioms machin_upper

end LahReview11
