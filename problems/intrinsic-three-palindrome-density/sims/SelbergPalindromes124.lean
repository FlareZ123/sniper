import Std

namespace SelbergPalindromes124

/-- The two divisor conditions combine into exactly one progression. -/
theorem pair_divisor_iff (d e n : Nat) :
    Nat.lcm d e ∣ n ↔ d ∣ n ∧ e ∣ n := by
  constructor
  · intro h
    exact ⟨Nat.dvd_trans (Nat.dvd_lcm_left d e) h,
      Nat.dvd_trans (Nat.dvd_lcm_right d e) h⟩
  · intro h
    exact Nat.lcm_dvd h.1 h.2

/-- All Selberg-square progression moduli lie below the twist ceiling. -/
theorem lcm_ceiling {d e z R : Nat} (hd : 0 < d) (he : 0 < e)
    (hdz : d ≤ z) (hez : e ≤ z) (hz : z*z ≤ R) :
    Nat.lcm d e ≤ R := by
  exact Nat.le_trans (Nat.lcm_le_mul hd he)
    (Nat.le_trans (Nat.mul_le_mul hdz hez) hz)

/-- Cross-multiplied identity underlying the Selberg quadratic form. -/
theorem diagonal_kernel (d e : Nat) :
    Nat.gcd d e * Nat.lcm d e = d*e := Nat.gcd_mul_lcm d e

/-- Explicit algebraic square for the mixed Fourier expansion. -/
theorem square_pairing (a b c d : Int) :
    (a+b)*(c+d)=a*c+a*d+b*c+b*d := by grind

/-- Square-root sieve limit also bounds the crude l1-square error multiplier. -/
theorem fourth_power_ceiling {z R : Nat} (h : z*z ≤ R) :
    z*z*z*z ≤ R*R := by
  have h2 := Nat.mul_le_mul h h
  grind

#print axioms pair_divisor_iff
#print axioms lcm_ceiling
#print axioms diagonal_kernel
#print axioms square_pairing
#print axioms fourth_power_ceiling
end SelbergPalindromes124
