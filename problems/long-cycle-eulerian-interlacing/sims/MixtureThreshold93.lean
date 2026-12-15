import Std

namespace MixtureThreshold93

-- Exact rational scalar gates, not a formalization of the analytic proof.
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def a : Rat := (3/4 : Rat)^11
def b : Rat := (1/2 : Rat)^11
def c : Rat := (5/8 : Rat)^11
def u : Rat := 11/10
def alpha : Rat := 8/27
def delta : Rat := 3 * (27/64 + alpha * (4096/19683)) - 1

theorem scale_gate : a < 1/20 ∧ c < 1/100 := by decide +kernel
theorem first_root_left : b/a/(1-1/100) < 1 := by decide +kernel
theorem first_root_right : -2 + u*u + (b/a)*u^3/(1-u/100) < 0 := by decide +kernel
theorem positive_main : 2/5 < delta := by decide +kernel
theorem tail_gate : 4*(1+alpha)*u^3/(1-(5/4)*u/100) + u^3/(1-u/100) < 9 := by decide +kernel
theorem error_gate : ((2/5 : Rat)*11+10)*(2/3)^11 < 2/5 := by decide +kernel
theorem decreasing_error : ((2/5 : Rat)*12+10)*(2/3) < (2/5)*11+10 := by decide +kernel

def a10 : Rat := (3/4)^10
def c10 : Rat := (16/27)^10

theorem split_euler : (2/3)*a10+2*a10/(1-(9/4)*c10) < 1 := by decide +kernel
theorem split_three : 3*a10/(1-3*c10) < 3/16 := by decide +kernel
theorem split_two : a10/3+3*a10/(1-3*c10) < 4/9 := by decide +kernel

theorem critical_constant : (1/9 : Rat)/(3/8) = 8/27 := by decide +kernel
theorem next_correction : (217/576 : Rat)/(3/8) + (1/9)*(4096/6561-3/8)/(3/8)^2 = 5108651/4251528 := by decide +kernel

#print axioms scale_gate
#print axioms first_root_left
#print axioms first_root_right
#print axioms positive_main
#print axioms tail_gate
#print axioms error_gate
#print axioms decreasing_error
#print axioms split_euler
#print axioms split_three
#print axioms split_two
#print axioms critical_constant
#print axioms next_correction
end MixtureThreshold93
