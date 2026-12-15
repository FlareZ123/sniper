import Std

namespace TwoZLowGap1

/-- Ordered product classification for two distinct odd primes. -/
theorem pair32 {x y : Nat} (hx : 3 ≤ x) (hy : 3 ≤ y)
    (ox : x % 2 = 1) (oy : y % 2 = 1) (hlt : x < y)
    (hy9 : y ≠ 9) (hp : x*y ≤ 32) : x = 3 ∧ (y = 5 ∨ y = 7) := by
  have hy' : y ≤ 10 := by
    have hl := Nat.mul_le_mul_right y hx
    omega
  have x3 : x = 3 := by
    by_cases h : x = 3
    · exact h
    · have x5 : 5 ≤ x := by omega
      have y7 : 7 ≤ y := by omega
      have h1 := Nat.mul_le_mul_left x y7
      have h2 := Nat.mul_le_mul_right 7 x5
      omega
  omega

/-- A foreign X cannot fit the shared-pair digit bound after the W constraint. -/
theorem foreignX {a b w x : Nat}
    (ha : 3 ≤ a) (hb : 3 ≤ b) (hw : 3 ≤ w) (hx : 3 ≤ x)
    (oa : a % 2 = 1) (ob : b % 2 = 1) (ow : w % 2 = 1) (ox : x % 2 = 1)
    (hab : a ≠ b) (haw : a ≠ w) (hbw : b ≠ w)
    (hax : a ≠ x) (hbx : b ≠ x) (hwx : w ≠ x)
    (ha9 : a ≠ 9) (hw9 : w ≠ 9) (hx9 : x ≠ 9)
    (haw32 : a*w ≤ 32) (hb8 : b ≤ 8) : 16 < a*x := by
  have hpair : (a = 3 ∧ (w = 5 ∨ w = 7)) ∨ (w = 3 ∧ (a = 5 ∨ a = 7)) := by
    by_cases h : a < w
    · exact Or.inl (pair32 ha hw oa ow h hw9 haw32)
    · have h' : w < a := by omega
      have hp : w*a ≤ 32 := by rw [Nat.mul_comm]; exact haw32
      exact Or.inr (pair32 hw ha ow oa h' ha9 hp)
  have hx11 : 11 ≤ x := by omega
  have hlow := Nat.mul_le_mul_right x ha
  omega

#print axioms pair32
#print axioms foreignX
end TwoZLowGap1
