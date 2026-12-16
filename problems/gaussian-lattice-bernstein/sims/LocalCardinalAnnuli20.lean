import Std

namespace LocalCardinalAnnuli20

/-- The uniform cutoff exponent is the product of the global and local bounds. -/
theorem cutoff_balance (L M K T : Nat) (hm : 0 < M)
    (hg : L^4 ≤ M^3 * T^2) (hl : L^2 * M ≤ K^2 * T^2) :
    L^10 ≤ K^6 * T^8 := by
  have h := Nat.mul_le_mul hg (Nat.pow_le_pow_left hl 3)
  simp only [Nat.mul_pow, ← Nat.pow_mul] at h
  have hleft : L^4 * (L^6 * M^3) = L^10 * M^3 := by
    rw [← Nat.mul_assoc, ← Nat.pow_add]
  have hright : M^3 * T^2 * (K^6 * T^6) = (K^6 * T^8) * M^3 := by
    calc
      _ = K^6 * (T^2 * T^6) * M^3 := by ac_rfl
      _ = _ := by rw [← Nat.pow_add]
  have he : L^10 * M^3 ≤ (K^6 * T^8) * M^3 := by
    simpa only [hleft, hright] using h
  exact Nat.le_of_mul_le_mul_right he (Nat.pow_pos hm)

/-- The fourth-power spatial term after the dense-annular normalization. -/
theorem volume_balance (L M K T : Nat) (hm : 0 < M)
    (hg : L^4 ≤ M^3 * T^2) (hl : L^2 * M ≤ K^2 * T^2) :
    L^20 ≤ K^4 * M^10 * T^12 := by
  have h := Nat.mul_le_mul (Nat.pow_le_pow_left hg 4) (Nat.pow_le_pow_left hl 2)
  simp only [Nat.mul_pow, ← Nat.pow_mul] at h
  have hleft : L^16 * (L^4 * M^2) = L^20 * M^2 := by
    rw [← Nat.mul_assoc, ← Nat.pow_add]
  have hright : M^12 * T^8 * (K^4 * T^4) = (K^4 * M^10 * T^12) * M^2 := by
    calc
      _ = K^4 * M^12 * (T^8 * T^4) := by ac_rfl
      _ = K^4 * (M^10 * M^2) * T^12 := by rw [← Nat.pow_add, ← Nat.pow_add]
      _ = _ := by ac_rfl
  have he : L^20 * M^2 ≤ (K^4 * M^10 * T^12) * M^2 := by
    simpa only [hleft, hright] using h
  exact Nat.le_of_mul_le_mul_right he (Nat.pow_pos hm)

/-- The cubic spatial term at the same optimized exponent, without fractional powers. -/
theorem cubic_volume_balance (L M K T : Nat) (hm : 0 < M)
    (hg : L^4 ≤ M^3 * T^2) (hl : L^2 * M ≤ K^2 * T^2) :
    L^30 ≤ K^18 * T^24 := by
  have h := Nat.pow_le_pow_left (cutoff_balance L M K T hm hg hl) 3
  simpa only [Nat.mul_pow, ← Nat.pow_mul] using h

#print axioms cutoff_balance
#print axioms volume_balance
#print axioms cubic_volume_balance

end LocalCardinalAnnuli20
