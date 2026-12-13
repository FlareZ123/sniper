import Std

namespace Agent62

/-- The arithmetic at the end of the residue-multiplicity argument.
The zero at u=0, the possible pole at infinity, and the chosen
residue root give the three divisibilities in the hypotheses. -/
theorem residueDegreeDivisibility (E s a m k : Nat)
    (hs : E ∣ s * k) (ha : E ∣ a * k) (hm : E ∣ m * k) :
    E ∣ Nat.gcd (Nat.gcd s a) m * k := by
  have hsa := Nat.dvd_gcd hs ha
  rw [Nat.gcd_mul_right] at hsa
  have h := Nat.dvd_gcd hsa hm
  rw [Nat.gcd_mul_right] at h
  exact h

/-- Include the full degree in the gcd, without any coprimality shortcuts. -/
theorem residueDegreeDivisibilityFull (E s a m k : Nat)
    (hs : E ∣ s * k) (ha : E ∣ a * k) (hm : E ∣ m * k) :
    E ∣ Nat.gcd (Nat.gcd (Nat.gcd E s) a) m * k := by
  have he : E ∣ E * k := Nat.dvd_mul_right E k
  have h := Nat.dvd_gcd he hs
  rw [Nat.gcd_mul_right] at h
  exact residueDegreeDivisibility E (Nat.gcd E s) a m k h ha hm

theorem residueDegreePrimitive (E s a m k : Nat)
    (hs : E ∣ s * k) (ha : E ∣ a * k) (hm : E ∣ m * k)
    (h : Nat.gcd (Nat.gcd (Nat.gcd E s) a) m = 1) : E ∣ k := by
  have hd := residueDegreeDivisibilityFull E s a m k hs ha hm
  simpa [h] using hd

/-- Exact arithmetic of the new p=2 mixed-order example. -/
theorem exampleTwoPrimary :
    5 * 3 * (30 + 2) = 30 * 2 * (5 + 3) ∧
    Nat.gcd (5 + 3) (30 + 2) = 8 ∧
    2 * 1 + 3 * 4 = 14 ∧
    2 * 5 + 3 * 30 = 100 ∧
    105 - 1 = 2^3 * 13 ∧
    Nat.gcd (Nat.gcd 14 105) (100 - 105) = 7 ∧
    Nat.gcd 7 (2^3 + 1) = 1 ∧
    14 ∣ 105 * 2 ∧ 14 ∣ 105 * 12 := by decide

/-- Exact arithmetic of the p=3 mixed-order example. -/
theorem exampleThreePrimary :
    30 * 25 * (150 + 15) = 150 * 15 * (30 + 25) ∧
    Nat.gcd (30 + 25) (150 + 15) = 55 ∧
    12 * 1 + 6 * 3 = 30 ∧
    12 * 30 + 6 * 150 = 1260 ∧
    1015 - 1 = 3 * 338 ∧
    Nat.gcd (Nat.gcd 30 1015) (1260 - 1015) = 5 ∧
    Nat.gcd 5 (3 + 1) = 1 ∧
    30 ∣ 1015 * 12 ∧ 30 ∣ 1015 * 18 ∧
    30 ∣ (1260 - 1015) * 12 ∧ 30 ∣ (1260 - 1015) * 18 := by decide

#print axioms residueDegreeDivisibility
#print axioms residueDegreeDivisibilityFull
#print axioms residueDegreePrimitive
#print axioms exampleTwoPrimary
#print axioms exampleThreePrimary
end Agent62
