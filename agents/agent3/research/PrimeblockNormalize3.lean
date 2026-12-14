import Init
set_option autoImplicit false

/-! Any odd-prime divisibility row has an even (r-1).
    The proper normalized order modulus is d/gcd(d,2);
    this is exact even for d=0. -/

private theorem odd_coprime_two (d : Nat)
    (hd : ∃ k, d = 2*k+1) : Nat.Coprime d 2 := by
  rcases hd with ⟨k, rfl⟩
  simp [Nat.Coprime]

theorem normalize_order (d u : Nat) :
    (d ∣ 2*u) ↔ (d / Nat.gcd d 2 ∣ u) := by
  by_cases he : 2 ∣ d
  · obtain ⟨k, rfl⟩ := he
    have hg : Nat.gcd (2*k) 2 = 2 :=
      (Nat.gcd_eq_right_iff_dvd).mpr ⟨k, rfl⟩
    rw [hg]
    have hdiv : (2*k)/2 = k := by omega
    rw [hdiv]
    exact Nat.mul_dvd_mul_iff_left (by decide : 0 < 2)
  · have hd : ∃ k, d=2*k+1 := by
      rw [Nat.dvd_iff_mod_eq_zero] at he
      have bound : d % 2 < 2 := Nat.mod_lt d (by decide)
      have eqn : d % 2 + 2 * (d / 2) = d := Nat.mod_add_div d 2
      exact ⟨d / 2, by omega⟩
    have hc : Nat.Coprime d 2 := odd_coprime_two d hd
    have hg : Nat.gcd d 2=1 := hc
    simp only [hg, Nat.div_one]
    constructor
    · intro h
      exact hc.dvd_of_dvd_mul_left h
    · intro h
      rcases h with ⟨k,rfl⟩
      exact ⟨2*k, by simp [Nat.mul_assoc, Nat.mul_comm]⟩

theorem normalize_prime_row (r d : Nat) (hr : ∃ u, r=2*u+1) :
    (d ∣ r-1) ↔ (d / Nat.gcd d 2 ∣ (r-1)/2) := by
  rcases hr with ⟨u, rfl⟩
  have he : (2*u+1)-1=2*u := by omega
  rw [he]
  have hdiv : (2*u)/2=u := by omega
  rw [hdiv]
  exact normalize_order d u

#print axioms normalize_order
#print axioms normalize_prime_row
