import Std
namespace ConnectivityOffset29
-- log 2 = 2 atanh(1/3). The first 3 terms are lower and adding
-- a geometric majorant of the tail is upper.
def logLower : Rat := 2*(1/3+1/(3*3^3)+1/(5*3^5))
def logUpper : Rat := logLower + (2/(7*3^7))/(1-1/9)
-- Alternating Taylor bounds for exp(-x) on [0,1].
def expLower (x : Rat) : Rat := 1-x+x^2/2-x^3/6+x^4/24-x^5/120
def expUpper (x : Rat) : Rat := expLower x+x^6/720
set_option maxHeartbeats 0 in
theorem connectivity35 :
  logUpper-(1/2:Rat)+7/40-(99/100)*(1+expLower (7/10))/4 < 0 := by decide +kernel
set_option maxHeartbeats 0 in
theorem connectivity36 :
  logLower-(1/2:Rat)+9/50-(1+expUpper (18/25))/4 > 0 := by decide +kernel
#print axioms connectivity35
#print axioms connectivity36
end ConnectivityOffset29
