import Lean

/-- Divisors of consecutive natural numbers are coprime. -/
theorem divisors_of_consecutive_have_gcd_one (a b u v : Nat)
    (hb : b = a + 1) (hu : u ∣ a) (hv : v ∣ b) :
    Nat.gcd u v = 1 := by
  apply Nat.dvd_one.mp
  have hgu : Nat.gcd u v ∣ u := Nat.gcd_dvd_left u v
  have hgv : Nat.gcd u v ∣ v := Nat.gcd_dvd_right u v
  have h1 : Nat.gcd u v ∣ a := dvd_trans hgu hu
  have h2 : Nat.gcd u v ∣ b := dvd_trans hgv hv
  have h3 : Nat.gcd u v ∣ b - a := Nat.dvd_sub h2 h1 (by omega)
  simpa [hb] using h3
