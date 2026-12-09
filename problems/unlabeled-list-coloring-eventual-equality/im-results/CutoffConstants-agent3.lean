import Std
def expUpper (x : Rat) : Rat := 1 + x + x^2/2 + x^3/6 + x^4/24 + (x^5/120)/(1-x/6)
def f (x : Rat) : Rat := 2*x - 3*x^2/2 + x^3/2
def fp (x : Rat) : Rat := 2 - 3*x + 3*x^2/2
theorem c1 : expUpper (1/2) < 33/20 := by native_decide
theorem c2 : expUpper (2/3) < 39/20 := by native_decide
theorem c3 : (1/3:Rat) - (1/2)*(13/20) = 1/120 := by native_decide
theorem c4 : (11/8:Rat) - 4/3 = 1/24 := by native_decide
theorem c5 : (2/3:Rat) + 2*(1/2) - 33/20 = 1/60 := by native_decide
theorem c6 : (2/3:Rat) + 2*(2/3) - 39/20 = 1/20 := by native_decide
theorem c7 : (11/13:Rat) - 33/40 = 11/520 := by native_decide
theorem c8 : (11/520:Rat) > 1/54 := by native_decide
theorem c9 : (11/8:Rat) - (39/20)*(2/3) = 3/40 := by native_decide
theorem c10 : -(11/8:Rat)*11 + (39/20)*8 = 19/40 := by native_decide
theorem c11 : ((39/20:Rat) - 1 - (2/3)/10)*(10/9) = 53/54 := by native_decide
theorem c12 : fp ((9/10)*(37/48)) < 2/3 := by native_decide
theorem c13 : f (9/10) - 53/60 = 397/6000 := by native_decide
theorem c14 : (397/6000:Rat) > 3/80 ∧ (3/80:Rat) > 1/54 := by native_decide
#print axioms c1
#print axioms c2
#print axioms c14
