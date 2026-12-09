import Std

namespace PeriodF63

/-- The characteristic-zero multiplicity of an odd cyclotomic factor. -/
def mult (D J : Nat) : Nat := J / D + if D ≤ 2 * (J % D) + 1 then 2 else 0

/-- The factor 2 in a first (or repeated) creation is essential for avoiding erasure. -/
theorem mult_before_multiple (D j : Nat) (hD : 0 < D) (hj : 0 < j) (hd : D ∣ j) :
    2 ≤ mult D (j - 1) := by
  obtain ⟨k, hk⟩ := hd
  have hkpos : 0 < k := by
    by_cases hz : k = 0
    · simp [hz] at hk
      omega
    · omega
  have heq : j - 1 = D * (k - 1) + (D - 1) := by
    have : D * k = D * (k - 1) + D := by
      calc
        D*k = D*((k-1)+1) := congrArg (D*·) (by omega)
        _ = D*(k-1)+D := by rw [Nat.mul_add, Nat.mul_one]
    omega
  have hr : (j - 1) % D = D - 1 := by
    rw [heq, Nat.mul_add_mod]
    exact Nat.mod_eq_of_lt (by omega)
  unfold mult
  rw [hr, show (if D ≤ 2 * (D - 1) + 1 then 2 else 0) = 2 by simp [show D ≤ 2 * (D - 1) + 1 by omega]]
  exact Nat.le_add_left 2 _

/-- The strict prime-power multiplicity inequality for all odd primes. -/
theorem twice_phi_gt (p a : Nat) (hp : 3 ≤ p) (ha : 0 < a) :
    p ^ a < 2 * ((p - 1) * p ^ (a - 1)) := by
  have hpow : 0 < p ^ (a - 1) := Nat.pow_pos (by omega)
  have he : p ^ a = p ^ (a - 1) * p := by
    calc
      p^a = p^((a-1)+1) := congrArg (p^·) (by omega)
      _ = p^(a-1)*p := Nat.pow_succ ..
  rw [he, Nat.mul_comm (p ^ (a - 1)) p, ← Nat.mul_assoc]
  exact Nat.mul_lt_mul_of_pos_right (by omega) hpow

/-- Simple arithmetic version of the exponent comparison under odd multiplication. -/
theorem mult_compare_digits (D c a r A R : Nat)
    (_hD : 0 < D) (hc : 3 ≤ c) (_hr : r < D)
    (hA : a = c * A + a % c) (hR : R = D * (a % c) + r) :
    A + (if c * D ≤ 2 * R + 1 then 2 else 0) ≤
      a + (if D ≤ 2 * r + 1 then 2 else 0) := by
  have hca : 3 * A ≤ c * A := Nat.mul_le_mul_right A hc
  have hAle : A ≤ a := by omega
  by_cases hbig : A + 2 ≤ a
  · split <;> split <;> omega
  · have hsmall : A ≤ 1 := by omega
    have hcases : (a = 0 ∧ A = 0) ∨ (a = 1 ∧ A = 0) := by omega
    rcases hcases with ⟨ha, hzero⟩ | ⟨ha, hzero⟩
    · have hR' : R = r := by simpa [ha] using hR
      have hcD : D ≤ c * D := by
        have := Nat.mul_le_mul_right D (show 1 ≤ c by omega)
        simpa using this
      split <;> split <;> omega
    · have hmod : 1 % c = 1 := Nat.mod_eq_of_lt (by omega)
      have hR' : R = D + r := by simpa [ha, hmod] using hR
      have hcD : 3 * D ≤ c * D := Nat.mul_le_mul_right D hc
      split <;> split <;> omega

/-- Actual quotient/remainder comparison, without independently supplied digits. -/
theorem mult_under_multiple (D c J : Nat) (hD : 0 < D) (hc : 3 ≤ c) :
    mult (c*D) J ≤ mult D J := by
  let a := J / D
  let r := J % D
  let A := a / c
  let R := D * (a % c) + r
  have ha : J = D*a+r := (Nat.div_add_mod J D).symm
  have hA : a = c*A+a%c := (Nat.div_add_mod a c).symm
  have hr : r < D := Nat.mod_lt J hD
  have hrem : a % c < c := Nat.mod_lt a (by omega)
  have hlt : R < c*D := by
    have h : D*(a%c+1) ≤ D*c := Nat.mul_le_mul_left D (by omega)
    rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm D c] at h
    dsimp [R]
    omega
  have heq : J = (c*D)*A+R := by
    dsimp [R]
    calc
      J = D*a+r := ha
      _ = D*(c*A+a%c)+r := congrArg (fun z => D*z+r) hA
      _ = (c*D)*A+(D*(a%c)+r) := by
        rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm D c, Nat.add_assoc]
  have hdc : 0 < c*D := Nat.mul_pos (by omega) hD
  have hquot : J/(c*D)=A := by
    rw [heq, Nat.mul_add_div hdc, Nat.div_eq_of_lt hlt, Nat.add_zero]
  have hmod : J%(c*D)=R := by
    rw [heq, Nat.mul_add_mod, Nat.mod_eq_of_lt hlt]
  unfold mult
  rw [hquot,hmod]
  exact mult_compare_digits D c a r A R hD hc hr hA rfl

/-- Every odd order up to the largest denominator exponent is present. -/
theorem mult_positive (D J : Nat) (hD : 0 < D) (hwindow : D ≤ 2*J+1) : 0 < mult D J := by
  unfold mult
  by_cases h : J < D
  · rw [Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]
    simp [hwindow]
  · have hq : 1 ≤ J/D := by
      apply (Nat.le_div_iff_mul_le hD).mpr
      simp; omega
    split <;> omega

/-- If the top p-power cyclotomic factor is present in the upper half,
    twice its root multiplicity already exceeds that power. -/
theorem upper_half_forces_higher (p b J : Nat) (hp : 3 ≤ p) (hb : 0 < b)
    (hupper : J < p^b) (hwindow : p^b ≤ 2*J+1) :
    p^b < ((p-1)*p^(b-1))*mult (p^b) J := by
  have hq : J / p^b = 0 := Nat.div_eq_of_lt hupper
  have hr : J % p^b = J := Nat.mod_eq_of_lt hupper
  have hm : mult (p^b) J = 2 := by simp [mult, hq, hr, hwindow]
  rw [hm, Nat.mul_comm]
  exact twice_phi_gt p b hp hb

/-- In a prime-power lift, the lowest p-linear binomial monomial has degree
    p^(a-1). The corrections from every lower cyclotomic factor start later. -/
theorem lift_degree_gap (p a i : Nat) (hp : 3 ≤ p) (ha : 0 < a)
    (hi : 0 < i) (hia : i < a) :
    p^(a-1) < p^a - ((p-1)*p^(i-1)) := by
  have hpow : 0 < p^(a-1) := Nat.pow_pos (by omega)
  have hmono : p^(i-1) ≤ p^(a-1) := Nat.pow_le_pow_right (by omega) (by omega)
  have hmono' : p^(i-1) * p ≤ p^(a-1) := by
    rw [← Nat.pow_succ]
    exact Nat.pow_le_pow_right (by omega) (by omega)
  have hphi : (p-1)*p^(i-1) ≤ p^(a-1) := by
    apply Nat.le_trans _ hmono'
    rw [Nat.mul_comm (p-1)]
    exact Nat.mul_le_mul_left _ (by omega)
  have he : p^a = p^(a-1)*p := by
    calc
      p^a = p^((a-1)+1) := congrArg (p^·) (by omega)
      _ = p^(a-1)*p := Nat.pow_succ ..
  have hthree : 3 * p^(a-1) ≤ p^a := by
    rw [he, Nat.mul_comm 3]
    exact Nat.mul_le_mul_left _ hp
  omega

#print axioms mult_before_multiple
#print axioms twice_phi_gt
#print axioms mult_compare_digits
#print axioms mult_under_multiple
#print axioms mult_positive
#print axioms upper_half_forces_higher
#print axioms lift_degree_gap

end PeriodF63
