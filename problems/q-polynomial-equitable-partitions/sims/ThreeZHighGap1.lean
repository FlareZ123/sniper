import Std

namespace ThreeZHighGap1

/-- The two other merger primes at the unique singleton are 3 and 5 or 7. -/
theorem otherZ {b c : Nat} (hb : 3 ≤ b) (hc : 3 ≤ c)
    (ob : b % 2 = 1) (oc : c % 2 = 1) (hbc : b < c)
    (hc9 : c ≠ 9) (hp : b*c ≤ 32) : b = 3 ∧ (c = 5 ∨ c = 7) := by
  have hb' : b ≤ 10 := by
    have hl := Nat.mul_le_mul_left b hc
    omega
  have hc' : c ≤ 10 := by
    have hl := Nat.mul_le_mul_right c hb
    omega
  have b3 : b = 3 := by
    by_cases hn : b = 3
    · exact hn
    · have b5 : 5 ≤ b := by omega
      have c7 : 7 ≤ c := by omega
      have h1 := Nat.mul_le_mul_left b c7
      have h2 := Nat.mul_le_mul_right 7 b5
      omega
  omega

/-- The coatom at the smallest of the two other Zs must be BB. -/
theorem smallZAlien {a c : Nat} (ha : 3 ≤ a) (oa : a % 2 = 1)
    (ha3 : a ≠ 3) (hac : a ≠ c) (hc : c = 5 ∨ c = 7) : 32 < a*c := by
  rcases hc with rfl | rfl
  · have h : 7 ≤ a := by omega
    have h' := Nat.mul_le_mul_right 5 h
    omega
  · have h : 5 ≤ a := by omega
    have h' := Nat.mul_le_mul_right 7 h
    omega

/-- A foreign odd prime cannot divide either nonzero shell multiplier. -/
theorem smallMultiplier {p n : Nat} (hp : 3 ≤ p) (op : p % 2 = 1)
    (hp3 : p ≠ 3) (hn : 0 < n) (hn4 : n ≤ 4) : ¬ p ∣ n := by
  intro h
  have hle := Nat.le_of_dvd hn h
  omega

/-- The terminal YY slab cannot vary: the alien product exceeds its bound. -/
theorem yyAlien {b c w : Nat} (hb : b = 3) (hc : c = 5 ∨ c = 7)
    (hw : 3 ≤ w) : 16 < b*c*w := by
  subst b
  rcases hc with rfl | rfl
  · have h := Nat.mul_le_mul_left 15 hw
    omega
  · have h := Nat.mul_le_mul_left 21 hw
    omega

#print axioms otherZ
#print axioms smallZAlien
#print axioms smallMultiplier
#print axioms yyAlien
end ThreeZHighGap1
