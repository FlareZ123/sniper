import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def capDiff (p q : Nat) : Nat := p * p - 4 * (q * q)

/-- No reduced positive rational square can equal 4 + 24/k for k >= 5.
    The equation k*(p^2-4q^2)=24q^2 is the cross-multiplied form. -/
theorem cap_no_rational_square (k p q : Nat)
    (hk : 5 <= k) (hq : 0 < q)
    (hcop : Nat.Coprime p q)
    (heq : k * capDiff p q = 24 * (q * q)) : False := by
  have hpLo : 2 * q < p := by
    by_contra h
    have hle : p <= 2 * q := by omega
    have hsq : p * p <= 4 * (q * q) := by
      calc
        p * p <= (2 * q) * (2 * q) := Nat.mul_le_mul hle hle
        _ = 4 * (q * q) := by norm_num [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    have hd0 : capDiff p q = 0 := by
      unfold capDiff
      exact Nat.sub_eq_zero_of_le hsq
    rw [hd0] at heq
    have hpos : 0 < 24 * (q * q) := by positivity
    omega

  have hpHi : p < 3 * q := by
    by_contra h
    have hle : 3 * q <= p := by omega
    have hsq : 9 * (q * q) <= p * p := by
      calc
        9 * (q * q) = (3 * q) * (3 * q) := by norm_num [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
        _ <= p * p := Nat.mul_le_mul hle hle
    have hdge : 5 * (q * q) <= capDiff p q := by
      unfold capDiff
      omega
    have hkd : 5 * capDiff p q <= k * capDiff p q :=
      Nat.mul_le_mul_right (capDiff p q) hk
    have h25 : 25 * (q * q) <= 24 * (q * q) := by
      calc
        25 * (q * q) = 5 * (5 * (q * q)) := by norm_num [Nat.mul_assoc]
        _ <= 5 * capDiff p q := Nat.mul_le_mul_left 5 hdge
        _ <= k * capDiff p q := hkd
        _ = 24 * (q * q) := heq
    have hq2 : 0 < q * q := Nat.mul_pos hq hq
    omega

  have hdpos : 0 < capDiff p q := by
    have hmul1 : (2 * q) * (2 * q) < p * (2 * q) :=
      Nat.mul_lt_mul_of_pos_right hpLo (by omega)
    have hmul2 : p * (2 * q) < p * p :=
      Nat.mul_lt_mul_of_pos_left hpLo (by omega)
    have hsq : 4 * (q * q) < p * p := by
      calc
        4 * (q * q) = (2 * q) * (2 * q) := by norm_num [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
        _ < p * (2 * q) := hmul1
        _ < p * p := hmul2
    unfold capDiff
    exact Nat.sub_pos_of_lt hsq

  have hcopD : Nat.Coprime (capDiff p q) q := by
    unfold capDiff
    simpa [Nat.Coprime.sub_mul_right_left, Nat.mul_assoc] using hcop.pow_left
  have hcopD2 : Nat.Coprime (capDiff p q) (q * q) := hcopD.pow_right
  have hdvd : capDiff p q ∣ 24 * (q * q) := by
    refine ⟨k, ?_⟩
    calc
      24 * (q * q) = k * capDiff p q := heq.symm
      _ = capDiff p q * k := Nat.mul_comm _ _
  have hd24 : capDiff p q ∣ 24 := hcopD2.dvd_of_dvd_mul_right hdvd
  have hdle : capDiff p q <= 24 := Nat.le_of_dvd (by decide) hd24

  have hfactor : capDiff p q = (p - 2 * q) * (p + 2 * q) := by
    unfold capDiff
    have hp : p = 2 * q + (p - 2 * q) := by omega
    rw [hp]
    simp [Nat.add_mul, Nat.mul_add]
    omega
  have hu : 1 <= p - 2 * q := by omega
  have hv : 4 * q + 1 <= p + 2 * q := by omega
  have hprod : p + 2 * q <= (p - 2 * q) * (p + 2 * q) := by
    calc
      p + 2 * q = 1 * (p + 2 * q) := by simp
      _ <= (p - 2 * q) * (p + 2 * q) := Nat.mul_le_mul_right (p + 2 * q) hu
  have hq5 : q <= 5 := by
    have : 4 * q + 1 <= 24 := by
      calc
        4 * q + 1 <= p + 2 * q := hv
        _ <= (p - 2 * q) * (p + 2 * q) := hprod
        _ = capDiff p q := hfactor.symm
        _ <= 24 := hdle
    omega
  have hp14 : p <= 14 := by omega
  have hfinite : ¬ capDiff p q ∣ 24 := by
    unfold capDiff
    interval_cases q <;> interval_cases p <;> norm_num at *
  exact hfinite hd24

#print axioms cap_no_rational_square
