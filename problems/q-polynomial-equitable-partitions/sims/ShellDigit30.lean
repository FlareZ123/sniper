import Std

set_option warningAsError true

/-- Integer multiples of a positive modulus cannot lie in its open centered interval,
    unless they are zero.  This is the scalar gate for every adjacent Ramanujan shell. -/
theorem shell_multiple_zero (m z k : Int) (hm : 0 < m)
    (hz : z = m * k) (hl : -m < z) (hu : z < m) : z = 0 := by
  rcases Int.lt_trichotomy k 0 with hk | hk | hk
  · have hk' : k ≤ -1 := by omega
    have h := Int.mul_le_mul_of_nonneg_left hk' (Int.le_of_lt hm)
    rw [Int.mul_neg, Int.mul_one] at h
    omega
  · simp [hk] at hz
    exact hz
  · have hk' : 1 ≤ k := by omega
    have h := Int.mul_le_mul_of_nonneg_left hk' (Int.le_of_lt hm)
    rw [Int.mul_one] at h
    omega

/-- Adjacent Ramanujan rows have precisely one p-power multiple of a digit difference. -/
theorem adjacent_shell_identity (q a b c : Int) :
    (c + (q - 1) * a - q * b) - (c - a) = q * (a - b) := by
  simp [Int.sub_mul, Int.mul_sub]
  omega

/-- If two integer outputs have digit width at most 2, a nonzero step
    of magnitude at least 3 is impossible. -/
theorem narrow_scaled_shell (m a b k : Int) (hm : 3 ≤ m)
    (h : a - b = m * k) (hl : -2 ≤ a - b) (hu : a - b ≤ 2) : a = b := by
  have hz := shell_multiple_zero m (a - b) k (by omega) h (by omega) (by omega)
  omega

#print axioms shell_multiple_zero
#print axioms adjacent_shell_identity
#print axioms narrow_scaled_shell
