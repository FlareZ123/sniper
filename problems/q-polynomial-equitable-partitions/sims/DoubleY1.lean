import Std

/-- The nonzero jumps in the binary Y-coatom occur at precisely the gap valuation. -/
theorem exactJump {q h i k : Nat} (hq : 7 ≤ q) (hq15 : ¬ q ∣ 15)
    (hk : k ≤ 32) (heq : q^i*k = 15*q^h) : i = h := by
  have qp : 0 < q := by omega
  by_cases hlt : i < h
  · have hh : q^h = q^i*q^(h-i) := by
      calc
        q^h = q^(i+(h-i)) := by congr 1; omega
        _ = _ := Nat.pow_add ..
    rw [hh] at heq
    have heq' : q^i*k = q^i*(15*q^(h-i)) := by
      simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using heq
    have hc := Nat.eq_of_mul_eq_mul_left (Nat.pow_pos qp) heq'
    have hp : q ≤ q^(h-i) := Nat.le_pow (by omega)
    have hm := Nat.mul_le_mul_left 15 hp
    omega
  · by_cases hgt : h < i
    · have hh : q^i = q^h*q^(i-h) := by
        calc
          q^i = q^(h+(i-h)) := by congr 1; omega
          _ = _ := Nat.pow_add ..
      rw [hh] at heq
      have heq' : q^h*(q^(i-h)*k) = q^h*15 := by
        simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using heq
      have hc := Nat.eq_of_mul_eq_mul_left (Nat.pow_pos qp) heq'
      apply False.elim
      apply hq15
      refine ⟨q^(i-h-1)*k, ?_⟩
      calc
        15 = q^(i-h)*k := hc.symm
        _ = q^((i-h-1)+1)*k := by congr 2; omega
        _ = q*(q^(i-h-1)*k) := by rw [Nat.pow_succ]; ac_rfl
    · omega

/-- Two non-singleton gap primes, each requiring three private coordinates,
    cannot occur in a six-primary cover with another nonempty private set. -/
theorem impossiblePacking {a b c : Nat} (ha : 3 ≤ a) (hb : 3 ≤ b)
    (hc : 1 ≤ c) (hs : a+b+c ≤ 6) : False := by omega

/-- The nonsingleton foreign X accompanying the 3-coatom violates the
    four-anchor trace digit bound in the singly-private J=1 case. -/
theorem foreignXTooLarge {x : Nat} (hx : 7 ≤ x) (h : 5*x ≤ 16) : False := by omega

#print axioms exactJump
#print axioms impossiblePacking
#print axioms foreignXTooLarge
