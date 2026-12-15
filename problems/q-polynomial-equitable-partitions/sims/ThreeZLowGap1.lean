import Std

namespace ThreeZLowGap1

/-- The non-singleton Z in the two-singleton three-Z branch is 3. -/
theorem missingZ {a b c : Nat} (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c)
    (oa : a % 2 = 1) (ob : b % 2 = 1) (oc : c % 2 = 1)
    (hab : a ≠ b) (hac : a < c) (hbc : b ≠ c)
    (hc9 : c ≠ 9)
    (pab : a*b ≤ 32) (pcb : c*b ≤ 32) : b = 3 ∧ a = 5 ∧ c = 7 := by
  have b3 : b = 3 := by
    by_cases h : b = 3
    · exact h
    · have b5 : 5 ≤ b := by omega
      have c5 : 5 ≤ c := by omega
      by_cases h5 : c = 5
      · subst c
        have b7 : 7 ≤ b := by omega
        have h1 := Nat.mul_le_mul_left 5 b7
        omega
      · have c7 : 7 ≤ c := by omega
        have h1 := Nat.mul_le_mul_right b c7
        have h2 := Nat.mul_le_mul_left 7 b5
        omega
  subst b
  omega

#print axioms missingZ
end ThreeZLowGap1
