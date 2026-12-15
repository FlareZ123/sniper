import Std

/-- The divisor characterization of primality, with `ell > 11` supplied
separately. This avoids Mathlib-only `Nat.Prime` and `norm_num`. -/
theorem primitive_prime_not_dvd_K_std
    (ell t h : Nat)
    (ht : 11 <= t)
    (hgt : t < ell)
    (hp : ∀ d : Nat, d ∣ ell → d = 1 ∨ d = ell)
    (hh : h ∣ 1089)
    (hK : ell ∣ h * t) : False := by
  have small (n : Nat) (hn : 0 < n) (hlt : n < ell) : Nat.Coprime ell n := by
    apply Nat.coprime_iff_gcd_eq_one.mpr
    rcases hp _ (Nat.gcd_dvd_left ell n) with heq | heq
    · exact heq
    · have hd := Nat.gcd_dvd_right ell n
      rw [heq] at hd
      have hle := Nat.le_of_dvd hn hd
      omega
  have h3 := small 3 (by decide) (by omega)
  have h11 := small 11 (by decide) (by omega)
  have h1089 : Nat.Coprime ell 1089 := by
    change Nat.Coprime ell ((3 * 3) * (11 * 11))
    exact Nat.coprime_mul_iff_right.mpr
      ⟨Nat.coprime_mul_iff_right.mpr ⟨h3, h3⟩,
       Nat.coprime_mul_iff_right.mpr ⟨h11, h11⟩⟩
  have hc : Nat.Coprime ell (h * t) := Nat.coprime_mul_iff_right.mpr
    ⟨Nat.Coprime.coprime_dvd_right hh h1089, small t (by omega) hgt⟩
  have h1 := Nat.coprime_iff_gcd_eq_one.mp hc
  have h2 := Nat.gcd_eq_left hK
  omega

#print axioms primitive_prime_not_dvd_K_std
