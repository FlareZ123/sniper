import Lean

def A7 : Rat := 317829 / 333976
def rho7 : Rat := 13127871 / 95851112
def lambda7 : Rat := 13806045 / 95851112

theorem d7_lambda_ge_eighth : (1 : Rat) / 8 <= lambda7 := by decide
theorem d7_hub_cap_slope_anchor : rho7 + 5 * lambda7 >= A7 - 1 / 8 := by decide
theorem d7_rho_le_lambda : rho7 <= lambda7 := by decide
