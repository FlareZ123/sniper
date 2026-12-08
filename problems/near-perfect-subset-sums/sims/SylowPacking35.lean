import Std

namespace SylowPacking35

/-- If two base-p carries occur, a large second digit sum makes the
carry-free deficit too large for an elementary order-p-squared Sylow. -/
theorem twoCarryLargeDigit (p a b : Nat) (hp : 2 ≤ p)
    (ha : p ≤ a) (hb : p+1 ≤ b) :
    2*(p-1) < (b-(p-1))*p + (a-(p-1)) := by
  have h₂ : 2 ≤ b-(p-1) := by omega
  have h₃ : 2*p ≤ (b-(p-1))*p := Nat.mul_le_mul_right p h₂
  omega

/-- Thus a noncyclic order-p-squared Sylow can only occur when the
middle digit of m is zero or one (after the second carry). -/
theorem smallRemainder (p a b : Nat) (hp : 2 ≤ p)
    (ha : p ≤ a) (ha' : a < 2*p) (hb : p ≤ b+1)
    (hJ : (b-(p-1))*p + (a-(p-1)) ≤ 2*(p-1)) :
    (b+1-p)*p + (a-p) < 2*p := by
  have hb' : b ≤ p := by
    by_cases h : b ≤ p
    · exact h
    · have H := twoCarryLargeDigit p a b hp ha (by omega)
      omega
  have h₁ : b+1-p ≤ 1 := by omega
  have h₂ := Nat.mul_le_mul_right p h₁
  omega

/-- For fixed k ≥ 1, the intervals [k*x^2,k*x^2+2*x) are disjoint. -/
theorem adjacentIntervals (k x : Nat) (hk : 1 ≤ k) :
    k*x*x + 2*x < k*(x+1)*(x+1) := by
  have h1 : x ≤ k*x := by simpa using Nat.mul_le_mul_right x hk
  have he : k*(x+1) = k*x+k := by simp [Nat.mul_add]
  rw [Nat.mul_add, Nat.mul_one, he, Nat.add_mul]
  omega

theorem disjointIntervals (k x y : Nat) (hk : 1 ≤ k) (hxy : x < y) :
    k*x*x + 2*x < k*y*y := by
  have h1 : x+1 ≤ y := by omega
  have h2 : k*(x+1) ≤ k*y := Nat.mul_le_mul_left k h1
  have h3 : k*(x+1)*(x+1) ≤ k*y*(x+1) := Nat.mul_le_mul_right (x+1) h2
  have h4 : k*y*(x+1) ≤ k*y*y := Nat.mul_le_mul_left (k*y) h1
  exact Nat.lt_of_lt_of_le (adjacentIntervals k x hk) (Nat.le_trans h3 h4)

theorem uniqueExceptionPerQuotient (k x y m : Nat) (hk : 1 ≤ k)
    (hx : k*x*x ≤ m ∧ m < k*x*x+2*x)
    (hy : k*y*y ≤ m ∧ m < k*y*y+2*y) : x = y := by
  rcases Nat.lt_trichotomy x y with h | h | h
  · have H := disjointIntervals k x y hk h
    omega
  · exact h
  · have H := disjointIntervals k y x hk h
    omega

#print axioms twoCarryLargeDigit
#print axioms smallRemainder
#print axioms uniqueExceptionPerQuotient
end SylowPacking35
