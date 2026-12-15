import Std

/- Exact rational endpoints from alternating Taylor bounds for sin(1), sin(2). -/
def sin1Upper : Rat := 1 - 1/6 + 1/120 - 1/5040 + 1/362880
def sin2Lower : Rat := 2 - 8/6 + 32/120 - 128/5040 + 512/362880 - 2048/39916800
def bLower : Rat := 3 * (1 - 1/6 + 1/120 - 1/5040)
def bUpper : Rat := 3 * sin1Upper
def cLower : Rat := (3/2) * sin2Lower
def cUpper : Rat := (3/2) * (sin2Lower + 8192/6227020800)
def det (b c : Rat) : Rat := 27 - 6*b*b + 2*b*b*c - 3*c*c

theorem b_interval_lower : (25242 : Rat)/10000 < bLower := by native_decide
theorem b_interval_upper : bUpper < (25248 : Rat)/10000 := by native_decide
theorem c_interval_lower : (13638 : Rat)/10000 < cLower := by native_decide
theorem c_interval_upper : cUpper < (13641 : Rat)/10000 := by native_decide

theorem determinant_lower : (11 : Rat)/20 < det bUpper cLower := by native_decide
theorem minimum_eigenvalue_lower : (11 : Rat)/1620 < det bUpper cLower / 81 := by native_decide

theorem derivative_b_negative : 4*bLower*(cUpper - 3) < 0 := by native_decide
theorem derivative_c_positive : 0 < 2*bLower*bLower - 6*cUpper := by native_decide

theorem spectral_mass : (3 : Rat)/2 * 2 = 3 := by native_decide
theorem derivative_variance : (3 : Rat)/2 * (2/3 : Rat) = 1 := by native_decide
