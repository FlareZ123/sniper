import Lean

def c6 : Rat := (8333 : Rat) / 96390
def M0 : Rat := 0
def M1 : Rat := -(19931 : Rat) / 96390
def M2 : Rat := -(19931 : Rat) / 48195

def h2 : Rat := (1 : Rat) / 6 + c6 - M2
def h4 : Rat := (1 : Rat) / 6 + c6 - M1
def h6 : Rat := (1 : Rat) / 6 + c6

def R2 : Rat := h2 - M1
def R4 : Rat := h4 - M2
def Rmax : Rat := max R2 R4

def A0 : Rat := (17 : Rat) / 14
def sigma : Rat := (57 : Rat) / 224
def C4 : Rat := (17 : Rat) / 14
def C6 : Rat := (13 : Rat) / 14
def s4 : Rat := 3 * h4 - C4
def s6 : Rat := 3 * h6 - C6
def K0 : Rat := 3 - A0 - 3 * Rmax
def K1 : Rat := K0 + (1 : Rat) / 3 + sigma

theorem c6_positive : 0 < c6 := by decide
theorem M1_exact : M1 = -(19931 : Rat) / 96390 := by decide
theorem M2_exact : M2 = -(19931 : Rat) / 48195 := by decide
theorem h2_exact : h2 = (2 : Rat) / 3 := by decide
theorem h4_exact : h4 = (44329 : Rat) / 96390 := by decide
theorem h6_exact : h6 = (12199 : Rat) / 48195 := by decide
theorem root_debit_equal : R2 = R4 := by decide
theorem Rmax_exact : Rmax = (84191 : Rat) / 96390 := by decide
theorem s4_exact : s4 = (2657 : Rat) / 16065 := by decide
theorem s4_positive : 0 < s4 := by decide
theorem s6_exact : s6 = -(5437 : Rat) / 32130 := by decide
theorem s6_negative : s6 < 0 := by decide
theorem K0_exact : K0 = -(13408 : Rat) / 16065 := by decide
theorem K0_negative : K0 < 0 := by decide
theorem K1_exact : K1 = -(126881 : Rat) / 514080 := by decide
theorem K1_negative : K1 < 0 := by decide
