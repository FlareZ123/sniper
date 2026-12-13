import Std

theorem rootAboveTwoImpossible (L S Sk q H U W : Int)
    (hL : 2 ≤ L) (hq : q ≤ -1) (hH : 0 ≤ H) (hU : H ≤ U)
    (hS : S ≤ H + 2) (hSk : Sk ≤ S) (hW : 0 ≤ W)
    (hidentity : W ≤ Sk + q - 1 - L + q * U) : False := by
  have hn : 0 ≤ U := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hq hn
  simp at hm
  omega
#print axioms rootAboveTwoImpossible

theorem positiveStateStep (L S W b : Int)
    (hL : 0 ≤ L) (hW : S ≤ W) (hstep : b = W + L + 1 - S) : 1 ≤ b := by
  omega
#print axioms positiveStateStep

theorem rootBelowTwoImpossible (L S q T U W : Int)
    (hL : 1 ≤ L) (hq : 1 ≤ q) (hS : 1 ≤ S) (hT : 0 ≤ T)
    (hTS : T < S) (hU : L * S * S ≤ U)
    (hlo : q * U ≤ W) (hhi : W ≤ L * T * (S + q - 1)) : False := by
  have hq0 : 0 ≤ q := by omega
  have hL0 : 0 ≤ L := by omega
  have hS0 : 0 ≤ S := by omega
  have hqS : S + q - 1 ≤ q * S := by
    have h := Int.mul_nonneg (a := q - 1) (b := S - 1) (by omega) (by omega)
    grind
  have hLT : 0 ≤ L * T := Int.mul_nonneg hL0 hT
  have h1 := Int.mul_le_mul_of_nonneg_left hqS hLT
  have h2 := Int.mul_le_mul_of_nonneg_left hU hq0
  have h3 : L * T < L * S := Int.mul_lt_mul_of_pos_left hTS (by omega)
  have h4 : L * T * (q * S) < (L * S) * (q * S) := by
    apply Int.mul_lt_mul_of_pos_right h3
    exact Int.mul_pos (by omega) (by omega)
  grind
#print axioms rootBelowTwoImpossible
