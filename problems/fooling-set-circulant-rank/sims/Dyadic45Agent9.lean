import Std

/-- Rational cyclotomic weight phi(p^j), with phi(1)=1. -/
def primePowerTotient (p j : Nat) : Nat :=
  if j = 0 then 1 else (p - 1) * p^(j - 1)

/-- Sum of the conductor weights through level n-1. -/
def primePowerTotientSum (p n : Nat) : Nat :=
  match n with
  | 0 => 0
  | n + 1 => primePowerTotientSum p n + primePowerTotient p n

/-- The lower conductor weights telescope to p^u. -/
theorem primePowerTotient_sum (p u : Nat) (hp0 : 1 ≤ p) :
    primePowerTotientSum p (u + 1) = p^u := by
  induction u with
  | zero => simp [primePowerTotientSum, primePowerTotient]
  | succ u ih =>
      change primePowerTotientSum p (u + 1) + primePowerTotient p (u + 1) = p^(u + 1)
      rw [ih]
      simp only [primePowerTotient, Nat.succ_ne_zero, ↓reduceIte]
      have hsub : (p - 1) + 1 = p := Nat.sub_add_cancel hp0
      calc
        p^u + (p - 1) * p^u = 1 * p^u + (p - 1) * p^u := by simp
        _ = (1 + (p - 1)) * p^u := by rw [Nat.add_mul]
        _ = p * p^u := by rw [Nat.add_comm 1 (p - 1), hsub]
        _ = p^u * p := Nat.mul_comm _ _
        _ = p^(u + 1) := by rw [Nat.pow_succ]

/-- Every conductor strictly above u+1 has p^(u+1) in its weight. -/
theorem primePowerTotient_tail_dvd (p u j : Nat) (h : u + 2 ≤ j) :
    p^(u + 1) ∣ primePowerTotient p j := by
  have hj : j ≠ 0 := by omega
  simp [primePowerTotient, hj]
  have he : u + 1 ≤ j - 1 := by omega
  have hp : p^(u + 1) ∣ p^(j - 1) := Nat.pow_dvd_pow p he
  obtain ⟨k, hk⟩ := hp
  refine ⟨(p - 1) * k, ?_⟩
  rw [hk]
  simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

/-- The first sign change contributes either 1 or p-1 after division by p^u;
    all later conductor weights are multiples of p^(u+1). -/
theorem prime_not_dividing_flip_residue (p c k : Nat) (hp : 2 ≤ p)
    (hc : c = 1 ∨ c = p - 1) : ¬ p ∣ c + p*k := by
  intro h
  have hm : p ∣ p*k := ⟨k, rfl⟩
  have hd : p ∣ c := (Nat.dvd_add_iff_left hm).2 h
  rcases hc with h1 | h2
  · subst c
    have hle : p ≤ 1 := Nat.le_of_dvd (by omega) hd
    omega
  · subst c
    have hle : p ≤ p - 1 := Nat.le_of_dvd (by omega) hd
    omega

/-- Abstract p-adic valuation lemma used for the mixed-sign multiplier:
    p^u divides N but p^(u+1) does not. -/
theorem first_sign_change_exact_p_valuation (p u c k : Nat)
    (hp : 2 ≤ p) (hc : c = 1 ∨ c = p - 1) :
    p^u ∣ p^u * (c + p*k) ∧ ¬ p^(u + 1) ∣ p^u * (c + p*k) := by
  constructor
  · exact ⟨c + p*k, rfl⟩
  · intro hdiv
    obtain ⟨m, hm⟩ := hdiv
    have hpow : p^(u+1) = p^u * p := by rw [Nat.pow_succ]
    have hp0 : 0 < p^u := Nat.pow_pos (by omega)
    have hmul : p^u * (c+p*k) = p^u * (p*m) := by
      calc
        p^u * (c+p*k) = p^(u+1) * m := hm
        _ = p^u * (p*m) := by rw [hpow]; simp [Nat.mul_assoc]
    have hv : c+p*k = p*m := Nat.mul_left_cancel hp0 hmul
    have hpd : p ∣ c+p*k := ⟨m, hv⟩
    exact prime_not_dividing_flip_residue p c k hp hc hpd

#print axioms primePowerTotient_sum
#print axioms primePowerTotient_tail_dvd
#print axioms first_sign_change_exact_p_valuation
