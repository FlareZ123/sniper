import Lean

namespace EqualitySpectrumReview25

theorem coprime_t_sub_one_two_t_sub_one (t : Nat) (ht : 2 ≤ t) :
    Nat.Coprime (t - 1) (2 * t - 1) := by
  rw [Nat.coprime_iff_gcd_eq_one]
  have hdecomp : 2 * t - 1 = (t - 1) + t := by omega
  rw [hdecomp, Nat.gcd_self_add_right]
  have htEq : t = (t - 1) + 1 := by omega
  have hsub : t - 1 + 1 - 1 = t - 1 := by omega
  rw [htEq, hsub, Nat.gcd_self_add_right, Nat.gcd_one_right]

theorem coprime_t_two_t_sub_one (t : Nat) (ht : 2 ≤ t) :
    Nat.Coprime t (2 * t - 1) := by
  rw [Nat.coprime_iff_gcd_eq_one]
  have hdecomp : 2 * t - 1 = t + (t - 1) := by omega
  rw [hdecomp, Nat.gcd_self_add_right]
  have htEq : t = (t - 1) + 1 := by omega
  have hsub : t - 1 + 1 - 1 = t - 1 := by omega
  rw [htEq, hsub, Nat.gcd_self_add_left, Nat.gcd_one_left]

theorem positive_multiplicity_numerator_divisibility_iff
    (t mu q : Nat) (ht : 2 ≤ t) (hqmu : q ≤ mu) :
    (2 * t - 1) ∣ ((t - 1) * mu + t * q) ↔
      (2 * t - 1) ∣ (mu - q) := by
  let m := 2 * t - 1
  have hmu : mu = (mu - q) + q := by omega
  have hmEq : m = (t - 1) + t := by dsimp [m]; omega
  have hsplit : (t - 1) * mu + t * q =
      (t - 1) * (mu - q) + m * q := by
    rw [hmu, hmEq]
    rw [Nat.mul_add, Nat.add_mul]
    simp [Nat.add_assoc]
  have hcop : Nat.Coprime m (t - 1) := by
    dsimp [m]
    exact (coprime_t_sub_one_two_t_sub_one t ht).symm
  have hdivAdd : m ∣ (t - 1) * (mu - q) ↔
      m ∣ (t - 1) * (mu - q) + m * q :=
    Nat.dvd_add_iff_left (Nat.dvd_mul_right m q)
  rw [hsplit]
  constructor
  · intro h
    have hA : m ∣ (t - 1) * (mu - q) := hdivAdd.mpr h
    have hA' : m ∣ (mu - q) * (t - 1) := by
      simpa [Nat.mul_comm] using hA
    exact hcop.dvd_of_dvd_mul_right hA'
  · intro h
    have hA : m ∣ (t - 1) * (mu - q) := by
      rcases h with ⟨z, hz⟩
      refine ⟨z * (t - 1), ?_⟩
      rw [hz]
      dsimp [m]
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    exact hdivAdd.mp hA

theorem negative_multiplicity_numerator_divisibility_iff
    (t mu q : Nat) (ht : 2 ≤ t) (hqmu : q ≤ mu) :
    (2 * t - 1) ∣ (t * mu + (t - 1) * q) ↔
      (2 * t - 1) ∣ (mu - q) := by
  let m := 2 * t - 1
  have hmu : mu = (mu - q) + q := by omega
  have hmEq : m = t + (t - 1) := by dsimp [m]; omega
  have hsplit : t * mu + (t - 1) * q =
      t * (mu - q) + m * q := by
    rw [hmu, hmEq]
    rw [Nat.mul_add, Nat.add_mul]
    simp [Nat.add_assoc]
  have hcop : Nat.Coprime m t := by
    dsimp [m]
    exact (coprime_t_two_t_sub_one t ht).symm
  have hdivAdd : m ∣ t * (mu - q) ↔
      m ∣ t * (mu - q) + m * q :=
    Nat.dvd_add_iff_left (Nat.dvd_mul_right m q)
  rw [hsplit]
  constructor
  · intro h
    have hA : m ∣ t * (mu - q) := hdivAdd.mpr h
    have hA' : m ∣ (mu - q) * t := by
      simpa [Nat.mul_comm] using hA
    exact hcop.dvd_of_dvd_mul_right hA'
  · intro h
    have hA : m ∣ t * (mu - q) := by
      rcases h with ⟨z, hz⟩
      refine ⟨z * t, ?_⟩
      rw [hz]
      dsimp [m]
      simp [Nat.mul_assoc, Nat.mul_comm]
    exact hdivAdd.mp hA

theorem both_multiplicity_numerators_divisibility_iff
    (t mu q : Nat) (ht : 2 ≤ t) :
    (2 * t - 1) ∣ ((t - 1) * mu + t * q) ∧
    (2 * t - 1) ∣ (t * mu + (t - 1) * q) ↔
    (2 * t - 1) ∣ (if q ≤ mu then mu - q else q - mu) := by
  by_cases h : q ≤ mu
  · have hpos := positive_multiplicity_numerator_divisibility_iff t mu q ht h
    have hneg := negative_multiplicity_numerator_divisibility_iff t mu q ht h
    rw [ite_eq_left h]
    constructor
    · intro hh
      exact hpos.mp hh.1
    · intro hh
      exact ⟨hpos.mpr hh, hneg.mpr hh⟩
  · have hle : mu ≤ q := by omega
    have hpos := negative_multiplicity_numerator_divisibility_iff t q mu ht hle
    have hneg := positive_multiplicity_numerator_divisibility_iff t q mu ht hle
    rw [ite_eq_right h]
    constructor
    · intro hh
      exact hpos.mp (by simpa [Nat.add_comm, Nat.mul_comm] using hh.1)
    · intro hh
      constructor
      · simpa [Nat.add_comm, Nat.mul_comm] using hpos.mpr hh
      · simpa [Nat.add_comm, Nat.mul_comm] using hneg.mpr hh

#print axioms both_multiplicity_numerators_divisibility_iff

end EqualitySpectrumReview25
