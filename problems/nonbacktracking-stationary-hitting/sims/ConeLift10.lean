import Lean

/-- The triangle gap numerator is strictly positive above the exact threshold. -/
theorem triangleGap (u : Nat) (hu : 11 ≤ u) :
    3111*u*u < 289*u*u*u + 147*u + 99 := by
  have h : 3111 < 289*u := by omega
  have hp : 0 < u := by omega
  have hm := Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_right h hp) hp
  omega

/-- The four coefficients of the private-pair obstruction after translating
    u by seven (negative terms moved to the opposite side). -/
theorem privatePairExpansion (a : Int) :
    240975*(a+7)^4 - 1712448*(a+7)^3 + 955800*(a+7)^2 - 166848*(a+7) + 8624 =
    240975*a^4 + 5034852*a^3 + 35841042*a^2 + 92102196*a + 36886199 := by
  grind

theorem privatePairPositive (a : Int) (ha : 0 ≤ a) :
    0 < 240975*a^4 + 5034852*a^3 + 35841042*a^2 + 92102196*a + 36886199 := by
  have h2 := Int.mul_nonneg ha ha
  have h3 := Int.mul_nonneg h2 ha
  have h4 := Int.mul_nonneg h3 ha
  simp [Int.pow_succ] at *
  omega

/-- The lifted quotient for the first unresolved order. -/
theorem lambda11Residue : (46877 : Nat) % (97^2) = (14553*8092) % (97^2) := by decide

#print axioms triangleGap
#print axioms privatePairExpansion
#print axioms privatePairPositive
#print axioms lambda11Residue
