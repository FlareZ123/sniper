import Lean

def A7 : Rat := 317829 / 333976
def rho7 : Rat := 13127871 / 95851112
def lambda7 : Rat := 13806045 / 95851112

theorem d7_tail_threshold : 19 / 5 <= A7 + 23 / 8 := by decide
theorem d7_rho_ge_eighth : (1 : Rat) / 8 <= rho7 := by decide
theorem d7_lambda_ge_rho : rho7 <= lambda7 := by decide
