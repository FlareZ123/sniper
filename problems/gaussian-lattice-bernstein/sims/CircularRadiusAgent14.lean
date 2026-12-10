import Std

namespace CircularRadiusAgent14

def rising (k : Nat) : Nat → Nat
  | 0 => 1
  | h+1 => rising k h * (k+h+1)

def factorial : Nat → Nat
  | 0 => 1
  | k+1 => factorial k * (k+1)

theorem rising_lower (k h : Nat) : (k+1)^h ≤ rising k h := by
  induction h with
  | zero => simp [rising]
  | succ h ih =>
    rw [Nat.pow_succ, rising]
    exact Nat.mul_le_mul ih (by omega)

theorem rising_monotone {k l : Nat} (hkl : k ≤ l) (h : Nat) :
    rising k h ≤ rising l h := by
  induction h with
  | zero => simp [rising]
  | succ h ih =>
    rw [rising, rising]
    exact Nat.mul_le_mul ih (by omega)

theorem factorial_split (k h : Nat) : factorial (k+h) = factorial k * rising k h := by
  induction h with
  | zero => simp [rising]
  | succ h ih =>
    rw [Nat.add_succ, factorial, rising, ih, Nat.mul_assoc]

theorem factorial_lower_ratio (k h : Nat) :
    factorial k * (k+1)^h ≤ factorial (k+h) := by
  rw [factorial_split]
  exact Nat.mul_le_mul_left _ (rising_lower k h)

theorem shifted_alias_floor (m k h : Int) (hm : 0 ≤ m) (hk : k ≤ 2*m)
    (_hh : 0 ≤ h) (_hhk : h ≤ k) (l t r : Int)
    (hl : -h ≤ l ∧ l ≤ h) (hr : r = k+l+t*(4*m+1)) :
    k-h ≤ r ∨ r ≤ -(k-h) := by
  by_cases ht : 0 ≤ t
  · left
    have hmul : 0 ≤ t*(4*m+1) := Int.mul_nonneg ht (by omega)
    omega
  · right
    have ht' : t ≤ -1 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right ht' (show 0 ≤ 4*m+1 by omega)
    simp at hmul
    omega

theorem other_alias_floor (m k : Int) (hm : 0 ≤ m) (hk0 : 0 ≤ k)
    (hk : k ≤ 2*m) (t r : Int) (ht : t ≠ 0)
    (hr : r = k+t*(4*m+1)) : k+1 ≤ r ∨ r ≤ -(k+1) := by
  by_cases ht' : 0 ≤ t
  · left
    have ht1 : 1 ≤ t := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right ht1 (show 0 ≤ 4*m+1 by omega)
    simp at hmul
    omega
  · right
    have ht1 : t ≤ -1 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right ht1 (show 0 ≤ 4*m+1 by omega)
    simp at hmul
    omega

def triangularSum : Nat → Nat
  | 0 => 0
  | b+1 => triangularSum b + (b+1)

theorem triangular_identity (b : Nat) : 2*triangularSum b = b*(b+1) := by
  induction b with
  | zero => simp [triangularSum]
  | succ b ih =>
    rw [triangularSum, Nat.mul_add, ih]
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

#print axioms rising_lower
#print axioms rising_monotone
#print axioms factorial_split
#print axioms factorial_lower_ratio
#print axioms shifted_alias_floor
#print axioms other_alias_floor
#print axioms triangular_identity
end CircularRadiusAgent14
