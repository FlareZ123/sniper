import Std
namespace MutualPair82

/-- An odd product has odd factors; used for the even-e, equal-minus-sign case. -/
theorem odd_factor_of_odd_product (a b : Nat)
    (ha : a % 2 = 1) (hab : (a*b) % 2 = 1) : b % 2 = 1 := by
  rw [Nat.mul_mod, ha] at hab
  omega

/-- For equal signs and odd e, the mod-four quotient equation forces r odd. -/
theorem odd_r_from_odd_e_equal_sign (e r : Int)
    (he : e % 2 = 1) (h : (2*e*r) % 4 = 2) : r % 2 = 1 := by
  let z : Int := e*r
  have hz : z % 2 = r % 2 := by
    dsimp [z]
    rw [Int.mul_emod, he]
    omega
  have hh : (2*z) % 4 = 2 := by
    dsimp [z]
    simpa [Int.mul_assoc] using h
  omega

/-- For opposite signs, the mod-four quotient equation forces r odd. -/
theorem odd_r_from_mixed_sign (e r sigma : Int)
    (he : e % 2 = 1)
    (hs : sigma = 1 \/ sigma = -1)
    (h : (2*e*r + 2*sigma) % 4 = 0) : r % 2 = 1 := by
  let z : Int := e*r
  have hz : z % 2 = r % 2 := by
    dsimp [z]
    rw [Int.mul_emod, he]
    omega
  have hh : (2*z + 2*sigma) % 4 = 0 := by
    dsimp [z]
    simpa [Int.mul_assoc] using h
  omega

/-- If two coprime positive factors have the same product with two cofactors,
    the cofactors are the same. -/
theorem common_product_factorization (p q m n : Nat)
    (hp : 0 < p) (hq : 0 < q) (hcop : Nat.Coprime p q)
    (h : m*p = n*q) : ∃ r, m=q*r ∧ n=p*r := by
  have hqmp : q ∣ m*p := by
    rw [h]
    exact ⟨n, by ac_rfl⟩
  have hpnq : p ∣ n*q := by
    have hpm : p ∣ m*p := ⟨m, by ac_rfl⟩
    rw [h] at hpm
    simpa [Nat.mul_comm] using hpm
  have hqdiv : q ∣ m := Nat.Coprime.dvd_of_dvd_mul_left hcop.symm (by simpa [Nat.mul_comm] using hqmp)
  have hpdiv : p ∣ n := Nat.Coprime.dvd_of_dvd_mul_right hcop hpnq
  obtain ⟨rm, hrm⟩ := hqdiv
  obtain ⟨rn, hrn⟩ := hpdiv
  have hmul : p*q*rm = p*q*rn := by
    calc
      p*q*rm = (q*rm)*p := by ac_rfl
      _ = (p*rn)*q := by rw [← hrm, ← hrn]; exact h
      _ = p*q*rn := by ac_rfl
  have heq : rm = rn := Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hp hq) hmul
  refine ⟨rm, ?_, ?_⟩
  · exact hrm
  · simpa [heq] using hrn

/-- The even-e, equal-minus-sign case: mp=nq and q-p=2e imply the
    cofactor r in m-n=2er is the odd common quotient. -/
theorem odd_r_from_even_order_factorization (p q m n e r : Nat)
    (hp : 0 < p) (hq : 0 < q) (he : 0 < e) (hcop : Nat.Coprime p q)
    (hqgap : q = p + 2*e) (hprod : m*p = n*q)
    (hmOdd : m % 2 = 1) (hqOdd : q % 2 = 1)
    (hgap : m = n + 2*e*r) : r % 2 = 1 := by
  obtain ⟨r', hmr, hnr⟩ := common_product_factorization p q m n hp hq hcop hprod
  have hgap' : (p+2*e)*r' = p*r' + 2*e*r := by
    simpa [hmr, hnr, hqgap] using hgap
  have hcmp : 2*e*r' = 2*e*r := by
    have hh := hgap'
    rw [Nat.add_mul] at hh
    omega
  have hr : r' = r := Nat.mul_left_cancel (by omega) hcmp
  rw [← hr]
  exact odd_factor_of_odd_product q r' hqOdd (by simpa [hmr] using hmOdd)

end MutualPair82
#print axioms MutualPair82.odd_factor_of_odd_product
#print axioms MutualPair82.odd_r_from_odd_e_equal_sign
#print axioms MutualPair82.odd_r_from_mixed_sign
#print axioms MutualPair82.common_product_factorization
#print axioms MutualPair82.odd_r_from_even_order_factorization
