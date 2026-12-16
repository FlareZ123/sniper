import Std

/-!
Independent formalization of the arithmetic core of the coprime-image-addition
spectrum proof. The finite-group construction and Boolean support convolution
are not formalized here. This file isolates the unit-slope injectivity step.
-/
namespace CoprimeImageAddition4

/-- For a <= b, K(b)-K(a) is an integer multiple of b-a. -/
def HasNatDifferenceQuotient (K : Nat → Nat) : Prop :=
  ∀ a b, a ≤ b → ∃ z, K b = K a + (b - a) * z

/-- Falling factorial n(n-1)...(n-j+1), zero when j>n. -/
def fallingFactorial (n : Nat) : Nat → Nat
  | 0 => 1
  | j + 1 => fallingFactorial n j * (n - j)

theorem falling_zero_of_lt {n j : Nat} (h : n < j) :
    fallingFactorial n j = 0 := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases hnj : n < j
    · simp [fallingFactorial, ih hnj]
    · have hEq : n = j := by omega
      simp [fallingFactorial, hEq]

theorem falling_mono {a b : Nat} (hab : a ≤ b) (j : Nat) :
    fallingFactorial a j ≤ fallingFactorial b j := by
  induction j with
  | zero => simp [fallingFactorial]
  | succ j ih =>
    exact Nat.mul_le_mul ih (Nat.sub_le_sub_right hab j)

theorem falling_difference_quotient {a b : Nat} (hab : a ≤ b) (j : Nat) :
    ∃ z, fallingFactorial b j =
      fallingFactorial a j + (b - a) * z := by
  induction j with
  | zero => exact ⟨0, by simp [fallingFactorial]⟩
  | succ j ih =>
    obtain ⟨z, hz⟩ := ih
    by_cases hja : j ≤ a
    · have hbj : b - j = (a - j) + (b - a) := by omega
      refine ⟨fallingFactorial a j + z * (b - j), ?_⟩
      simp only [fallingFactorial, hz, hbj]
      simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm,
        Nat.mul_left_comm, Nat.add_assoc]
    · have haj : a < j := by omega
      have hzero : fallingFactorial a j = 0 := falling_zero_of_lt haj
      refine ⟨z * (b - j), ?_⟩
      simp only [fallingFactorial, hz, hzero]
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

/-- A finite nonnegative linear combination of falling factorials. -/
def weightedFalling : List (Nat × Nat) → Nat → Nat
  | [], _ => 0
  | (c, j) :: ts, n => c * fallingFactorial n j + weightedFalling ts n

theorem weighted_falling_difference_quotient
    (terms : List (Nat × Nat)) {a b : Nat} (hab : a ≤ b) :
    ∃ z, weightedFalling terms b =
      weightedFalling terms a + (b - a) * z := by
  induction terms with
  | nil => exact ⟨0, by simp [weightedFalling]⟩
  | cons t ts ih =>
    cases t with
    | mk c j =>
      obtain ⟨z1, hz1⟩ := falling_difference_quotient hab j
      obtain ⟨z2, hz2⟩ := ih
      refine ⟨c * z1 + z2, ?_⟩
      simp only [weightedFalling, hz1, hz2]
      calc
        c * (fallingFactorial a j + (b - a) * z1) +
            (weightedFalling ts a + (b - a) * z2) =
          c * fallingFactorial a j + c * ((b - a) * z1) +
            (weightedFalling ts a + (b - a) * z2) := by rw [Nat.mul_add]
        _ = (c * fallingFactorial a j + weightedFalling ts a) +
            (c * ((b - a) * z1) + (b - a) * z2) := by omega
        _ = (c * fallingFactorial a j + weightedFalling ts a) +
            ((b - a) * (c * z1 + z2)) := by
              congr 1
              calc
                c * ((b - a) * z1) + (b - a) * z2 =
                    (b - a) * (c * z1) + (b - a) * z2 := by
                      rw [← Nat.mul_assoc, Nat.mul_comm c (b - a), Nat.mul_assoc]
                _ = (b - a) * (c * z1 + z2) := by rw [← Nat.mul_add]

theorem weighted_falling_has_difference_quotient
    (terms : List (Nat × Nat)) :
    HasNatDifferenceQuotient (weightedFalling terms) := by
  intro a b hab
  exact weighted_falling_difference_quotient terms hab

/-- Adding a multiple of p cannot destroy coprimality with p. -/
theorem coprime_add_multiple (p c z : Nat) (hpc : Nat.Coprime p c) :
    Nat.Coprime p (c + p * z) := by
  apply Nat.coprime_iff_gcd_eq_one.mpr
  apply Nat.dvd_one.mp
  let d := Nat.gcd p (c + p * z)
  have hdp : d ∣ p := Nat.gcd_dvd_left p (c + p * z)
  have hds : d ∣ c + p * z := Nat.gcd_dvd_right p (c + p * z)
  have hpm : p ∣ p * z := Nat.dvd_mul_right p z
  have hdm : d ∣ p * z := Nat.dvd_trans hdp hpm
  have hdc : d ∣ c := by
    have hsub : d ∣ (c + p * z) - (p * z) := Nat.dvd_sub hds hdm
    simpa [Nat.add_sub_cancel_right] using hsub
  have hgd : d ∣ Nat.gcd p c := Nat.dvd_gcd hdp hdc
  have hg : Nat.gcd p c = 1 := Nat.coprime_iff_gcd_eq_one.mp hpc
  simp [hg]

/-- F(n)=c*n+p*K(n), with K having integral finite differences. -/
def unitSlope (p c : Nat) (K : Nat → Nat) (n : Nat) : Nat :=
  c * n + p * K n

theorem unit_slope_congruent_injective
    (p m c : Nat) (K : Nat → Nat)
    (hpc : Nat.Coprime p c)
    (hK : HasNatDifferenceQuotient K)
    {a b : Nat} (hab : a ≤ b)
    (hmod : p ^ m ∣ unitSlope p c K b - unitSlope p c K a) :
    p ^ m ∣ b - a := by
  obtain ⟨z, hz⟩ := hK a b hab
  have hb : b = a + (b - a) := by omega
  have hsum : unitSlope p c K b =
      unitSlope p c K a + (b - a) * (c + p * z) := by
    unfold unitSlope
    rw [hz, hb]
    simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm,
      Nat.add_assoc, Nat.add_comm, Nat.add_left_comm, Nat.add_sub_cancel_left]
  have hdiff : unitSlope p c K b - unitSlope p c K a =
      (b - a) * (c + p * z) := by
    rw [hsum]
    exact Nat.add_sub_cancel_left _ _
  have hprod : p ^ m ∣ (b - a) * (c + p * z) := by
    rw [← hdiff]
    exact hmod
  have hunit : Nat.Coprime (p ^ m) (c + p * z) :=
    Nat.Coprime.pow_left m (coprime_add_multiple p c z hpc)
  exact Nat.Coprime.dvd_of_dvd_mul_right hunit hprod

theorem weighted_falling_unit_slope_injective
    (p m c : Nat) (terms : List (Nat × Nat))
    (hpc : Nat.Coprime p c)
    {a b : Nat} (hab : a ≤ b)
    (hmod :
      p ^ m ∣ unitSlope p c (weightedFalling terms) b -
        unitSlope p c (weightedFalling terms) a) :
    p ^ m ∣ b - a := by
  exact unit_slope_congruent_injective p m c (weightedFalling terms) hpc
    (weighted_falling_has_difference_quotient terms) hab hmod

#print axioms falling_zero_of_lt
#print axioms falling_mono
#print axioms falling_difference_quotient
#print axioms weighted_falling_difference_quotient
#print axioms coprime_add_multiple
#print axioms unit_slope_congruent_injective
#print axioms weighted_falling_unit_slope_injective

end CoprimeImageAddition4
