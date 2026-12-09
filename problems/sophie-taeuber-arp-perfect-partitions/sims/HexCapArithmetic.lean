import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def capDiff (p q : Nat) : Nat := p * p - q * q

theorem capDiff_coprime (p q : Nat) (hcop : Nat.Coprime p q) :
    Nat.Coprime (capDiff p q) q := by
  unfold capDiff
  simpa [Nat.Coprime.sub_mul_right_left] using hcop.pow_left

theorem capDiff_dvd_six (k p q : Nat) (hcop : Nat.Coprime p q)
    (heq : k * capDiff p q = 6 * (q * q)) : capDiff p q ∣ 6 := by
  have hcopD : Nat.Coprime (capDiff p q) q := capDiff_coprime p q hcop
  have hcopD2 : Nat.Coprime (capDiff p q) (q * q) := hcopD.pow_right
  have hdiv : capDiff p q ∣ 6 * (q * q) := by
    refine ⟨k, ?_⟩
    calc
      6 * (q * q) = k * capDiff p q := heq.symm
      _ = capDiff p q * k := Nat.mul_comm _ _
  exact hcopD2.dvd_of_dvd_mul_right hdiv

/-- No reduced positive rational square can equal 1 + 6/k for k >= 3.
    The equation k*(p^2-q^2)=6q^2 is the cross-multiplied form. -/
theorem cap_no_rational_square (k p q : Nat)
    (hk : 3 <= k) (hq : 0 < q)
    (hcop : Nat.Coprime p q)
    (heq : k * capDiff p q = 6 * (q * q)) : False := by
  have hpLo : q < p := by
    by_contra h
    have hle : p <= q := by omega
    have hsq : p * p <= q * q := Nat.mul_le_mul hle hle
    have hd0 : capDiff p q = 0 := by
      unfold capDiff
      exact Nat.sub_eq_zero_of_le hsq
    rw [hd0] at heq
    have hpos : 0 < 6 * (q * q) := by positivity
    omega

  have hpHi : p < 2 * q := by
    by_contra h
    have hle : 2 * q <= p := by omega
    have hsq : 4 * (q * q) <= p * p := by
      calc
        4 * (q * q) = (2 * q) * (2 * q) := by norm_num [Nat.mul_assoc]
        _ <= p * p := Nat.mul_le_mul hle hle
    have hdge : 3 * (q * q) <= capDiff p q := by
      unfold capDiff
      omega
    have h3d : 3 * capDiff p q <= k * capDiff p q :=
      Nat.mul_le_mul_right _ hk
    have h9 : 9 * (q * q) <= 6 * (q * q) := by
      calc
        9 * (q * q) = 3 * (3 * (q * q)) := by norm_num [Nat.mul_assoc]
        _ <= 3 * capDiff p q := Nat.mul_le_mul_left 3 hdge
        _ <= k * capDiff p q := h3d
        _ = 6 * (q * q) := heq
    have hq2 : 0 < q * q := Nat.mul_pos hq hq
    omega

  have hdvd : capDiff p q ∣ 6 := capDiff_dvd_six k p q hcop heq
  have hdle : capDiff p q <= 6 := Nat.le_of_dvd (by decide) hdvd
  have hfactor : capDiff p q = (p - q) * (p + q) := by
    unfold capDiff
    have hp : p = q + (p - q) := by omega
    rw [hp]
    simp [Nat.add_mul, Nat.mul_add]
    omega
  have hu : 1 <= p - q := by omega
  have hv : 2 * q + 1 <= p + q := by omega
  have hprod : p + q <= (p - q) * (p + q) := by
    calc
      p + q = 1 * (p + q) := by simp
      _ <= (p - q) * (p + q) := Nat.mul_le_mul_right (p + q) hu
  have hq2bound : q <= 2 := by
    have h : 2 * q + 1 <= 6 := by
      calc
        2 * q + 1 <= p + q := hv
        _ <= (p - q) * (p + q) := hprod
        _ = capDiff p q := hfactor.symm
        _ <= 6 := hdle
    omega
  have hp3 : p <= 3 := by omega
  have hfinite : ¬ capDiff p q ∣ 6 := by
    unfold capDiff
    interval_cases q <;> interval_cases p <;> norm_num at *
  exact hfinite hdvd

#print axioms cap_no_rational_square
