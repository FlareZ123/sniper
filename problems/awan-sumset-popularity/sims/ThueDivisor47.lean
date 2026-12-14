import Std

/-!
# Arithmetic core of the homogeneous-form-plus-linear Thue reduction

The uniform primitive Thue bound is external and is not formalized here.
-/
namespace ThueDivisor47

/-- From g^n | c*v, cancel the common gcd to obtain g^n/gcd(g^n,c) | v. -/
theorem quotient_dvd_of_pow_dvd_mul {g c v n : Nat}
    (hg : 0 < g) (hdiv : g^n ∣ c * v) :
    g^n / Nat.gcd (g^n) c ∣ v := by
  let a := g^n
  let d := Nat.gcd a c
  have ha_pos : 0 < a := by dsimp [a]; exact Nat.pow_pos hg
  have hdpos : 0 < d := Nat.gcd_pos_of_pos_left c ha_pos
  have hda : d ∣ a := Nat.gcd_dvd_left a c
  have hdc : d ∣ c := Nat.gcd_dvd_right a c
  have hcop : Nat.Coprime (a / d) (c / d) :=
    Nat.coprime_div_gcd_div_gcd hdpos
  have hdiv' : d * (a / d) ∣ d * ((c / d) * v) := by
    rw [Nat.mul_div_cancel' hda, ← Nat.mul_assoc, Nat.mul_div_cancel' hdc]
    exact hdiv
  have hscaled : a / d ∣ (c / d) * v :=
    (Nat.mul_dvd_mul_iff_left hdpos).mp hdiv'
  have hresult : a / d ∣ v := hcop.dvd_of_dvd_mul_left hscaled
  simpa [a, d] using hresult

/-- If d | c and t | A*d, then (c/d)*t | A*c. -/
theorem quotient_rhs_dvd {a c d t : Nat}
    (hd : d ∣ c) (ht : t ∣ a * d) :
    (c / d) * t ∣ a * c := by
  have h := Nat.mul_dvd_mul_right ht (c / d)
  have hdc : d * (c / d) = c := Nat.mul_div_cancel' hd
  calc
    (c / d) * t ∣ (a * d) * (c / d) := by
      simpa [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using h
    _ = a * c := by rw [Nat.mul_assoc, hdc]

#print axioms quotient_dvd_of_pow_dvd_mul
#print axioms quotient_rhs_dvd
end ThueDivisor47
