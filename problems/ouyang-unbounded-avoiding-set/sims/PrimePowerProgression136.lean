import Lean

/-! Core arithmetic for the p^e progression-length estimate in the
prime-power exponent extension. -/

theorem power_scale_bound {p L t e : Nat} (he : 0 < e)
    (ht : t ≤ p * L) : t ≤ p^e * L := by
  calc
    t ≤ p * L := ht
    _ ≤ p^e * L := Nat.mul_le_mul_right L (Nat.le_pow he)

theorem progression_length_bound {p L t e : Nat} (he : 0 < e)
    (ht0 : 0 < t) (ht : t ≤ p * L) :
    (8 * p^e * L + t - 1) / t ≤ 9 * p^e * L / t := by
  let B := p^e * L
  have hB : t ≤ B := power_scale_bound he ht
  have hnum : 8 * B + t - 1 ≤ 9 * B := by omega
  have hdiv := Nat.div_le_div_right (c := t) hnum
  simpa [B, Nat.mul_assoc] using hdiv
