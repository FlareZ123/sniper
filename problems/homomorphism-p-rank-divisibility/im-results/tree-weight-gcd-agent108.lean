import Lean

/-- The gcd of the target modulus and six tree weights is exactly ell
    whenever ell divides the modulus and every weight, while the fourth
    weight is exactly ell. No primality assumption is needed. -/
def treeGcd (m w1 w2 w3 w4 w5 w6 : Nat) : Nat :=
  Nat.gcd m (Nat.gcd w1 (Nat.gcd w2 (Nat.gcd w3 (Nat.gcd w4 (Nat.gcd w5 w6)))))

theorem treeGcd_eq_prime_divisor
    (m ell w1 w2 w3 w4 w5 w6 : Nat)
    (hm : ell ∣ m)
    (h1 : ell ∣ w1) (h2 : ell ∣ w2) (h3 : ell ∣ w3)
    (h4 : w4 = ell) (h5 : ell ∣ w5) (h6 : ell ∣ w6) :
    treeGcd m w1 w2 w3 w4 w5 w6 = ell := by
  apply Nat.dvd_antisymm
  · have h : treeGcd m w1 w2 w3 w4 w5 w6 ∣ w4 := by
      dsimp [treeGcd]
      exact Nat.dvd_trans (Nat.gcd_dvd_right _ _)
        (Nat.dvd_trans (Nat.gcd_dvd_right _ _)
          (Nat.dvd_trans (Nat.gcd_dvd_right _ _)
            (Nat.dvd_trans (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_left _ _))))
    simpa [h4] using h
  · dsimp [treeGcd]
    apply Nat.dvd_gcd
    · exact hm
    · apply Nat.dvd_gcd
      · exact h1
      · apply Nat.dvd_gcd
        · exact h2
        · apply Nat.dvd_gcd
          · exact h3
          · apply Nat.dvd_gcd
            · simpa [h4] using (Nat.dvd_refl ell)
            · exact Nat.dvd_gcd h5 h6

#print axioms treeGcd_eq_prime_divisor
