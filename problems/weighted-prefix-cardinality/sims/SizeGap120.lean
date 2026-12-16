import Std

namespace SizeGap120

/-- Low-rank mass: every coin at rank at most t has weight at most 2^t. -/
theorem lowWeight (j t : Nat) (h : j ≤ t) : 2^j ≤ (2:Nat)^t := by
  exact Nat.pow_le_pow_right (by decide) h

/-- The synchronized rank only needs the corresponding low binary digit. -/
theorem lowDigit (a b m d : Nat) (_hm : 0 < m) (_hd : 0 < d)
    (hdiv : m % (2*d) = 0) (h : a % m = b % m) :
    a % (2*d) / d = b % (2*d) / d := by
  have hh : 2*d ∣ m := Nat.dvd_of_mod_eq_zero hdiv
  have ha := Nat.mod_mod_of_dvd a hh
  have hb := Nat.mod_mod_of_dvd b hh
  rw [← ha, ← hb, h]

/-- Greedy removes exactly the bit if the remainder is below twice the coin
    value and there is at least one coin of that value. -/
theorem greedyBit (r d count : Nat) (hd : 0 < d) (hr : r < 2*d)
    (hc : 0 < count) : min count (r/d) = r/d := by
  have h : r/d < 2 := (Nat.div_lt_iff_lt_mul hd).2 (by simpa [Nat.mul_comm] using hr)
  exact Nat.min_eq_right (by omega)

/-- The aa/ab/ba block doubles the maximum single-word weight. -/
theorem overflowWeight (c u d : Nat) (hu : 2*d ≤ u) :
    (2:Nat)^c * 8^d * 2^(u-2*d) = 2^(c+u+d) := by
  have hd : (8:Nat)^d = 2^(3*d) := by rw [Nat.pow_mul]
  rw [hd, ← Nat.pow_add, ← Nat.pow_add]
  congr 1
  omega

/-- 4/9 ≤ 1/2 is the convenient rational comparison for selecting L. -/
theorem twoStep : (2:Nat)^2 * 2 ≤ 3^2 := by decide

end SizeGap120
#print axioms SizeGap120.lowWeight
#print axioms SizeGap120.lowDigit
#print axioms SizeGap120.greedyBit
#print axioms SizeGap120.overflowWeight
#print axioms SizeGap120.twoStep
