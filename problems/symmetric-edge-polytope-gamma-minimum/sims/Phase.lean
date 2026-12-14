import Std
theorem gapNumeratorPos (b : Int) (hb : 3 <= b) : 0 < b*b - 2*b - 2 := by
  have h : 0 <= b - 3 := by omega
  have hsq : 0 <= (b-3)*(b-3) := Int.mul_nonneg h h
  have hprod : 0 <= 4*(b-3) := Int.mul_nonneg (by decide) h
  have heq : b*b - 2*b - 2 = (b-3)*(b-3) + 4*(b-3) + 1 := by
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_comm]
    omega
  omega
theorem baseGap : (210 : Int) - 2*99 = 12 := by decide
theorem smallShellDominance :
  (0 < (31 : Int)) ∧ 29 < (31 : Int) ∧ 5 < (31 : Int) ∧
  0 < (259 : Int) ∧ 189 < (259 : Int) ∧ 77 < (259 : Int) ∧ 3 < (259 : Int) := by decide
#print axioms gapNumeratorPos
#print axioms baseGap
#print axioms smallShellDominance
