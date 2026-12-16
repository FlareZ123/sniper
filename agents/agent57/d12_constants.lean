import Lean

open Lean

def alphaP : Rat := (2 : Rat) / (12 * 13 * (12 * 12 - 2))
def cPrime : Rat :=
  (3 : Rat) / (4 * (12 * 12 - 3 * 12 + 1)) +
  ((12 - 4) * (12 - 2) : Rat) / (4 * 12 * (12 + 2) * (12 * 12 + 12 - 3))
def capConstant : Rat :=
  ((12 : Rat) / (12 + 2)) *
    ((2 : Rat) / 3 - (1 : Rat) / 12 + 3 * alphaP + (12 - 2) * cPrime)
def c12 : Rat := capConstant / 12
def A0 : Rat := (35 : Rat) / 26
def C12 : Rat := (A0 - (3 : Rat) / 2) * 6 + (3 : Rat) - A0
def s12 : Rat := 3 * ((1 : Rat) / 12 + c12) - C12
def beta12 : Rat := (1 : Rat) / 2 - (2 : Rat) / 12

theorem d12_candidate_positive : 0 < c12 := by decide
theorem d12_candidate_below_threshold : c12 < (23 : Rat) / 468 := by decide
theorem d12_rootless_degree12_defect : s12 + beta12 < 0 := by decide

#eval capConstant
#eval c12
#eval s12 + beta12
