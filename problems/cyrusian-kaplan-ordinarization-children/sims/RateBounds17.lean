import Lean

def pLoNum : Nat := 6180339887498948482
def pDen : Nat := 10000000000000000000

theorem p_lower_root_bracket :
    pLoNum * pLoNum + pLoNum * pDen < pDen * pDen := by decide

theorem p_upper_root_bracket :
    (pLoNum + 1) * (pLoNum + 1) + (pLoNum + 1) * pDen > pDen * pDen := by decide

theorem two_block_integral_numerator :
    171 * 240 + 27 * 127 * 3 + 2 * 97 * 40 = 59087 := by decide

#print axioms p_lower_root_bracket
#print axioms p_upper_root_bracket
#print axioms two_block_integral_numerator
