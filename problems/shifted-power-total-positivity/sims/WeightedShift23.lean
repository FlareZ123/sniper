import Std

namespace WeightedShift23

-- Literal weighted Newton transform for degree two, at a=1/100,
-- c=1/25. Sample(k) = (25*k-1)^2/625. The common positive
-- denominator of all coefficients is 2*10000*625.
def sampleNumerator (k : Int) : Int := (25*k-1)^2

def scaledB (p q : Int) : Int :=
  20000 * sampleNumerator 0 * q^2 -
  200 * (sampleNumerator 1 - sampleNumerator 0) * p*q +
  101 * (sampleNumerator 2 - 2*sampleNumerator 1 + sampleNumerator 0) * p^2

theorem weight_pos : (0 : Int) < 1 ∧ (0 : Int) < 100 := by decide

theorem violates_two_a : (2 : Int)*25 < 100 := by decide

theorem weighted_grid :
  0 < scaledB 0 1 ∧ scaledB 1 2 < 0 ∧ 0 < scaledB 1 1 := by decide

theorem endpoint_coefficients :
  scaledB 0 1 = 20000 ∧ scaledB 1 2 = -23750 ∧ scaledB 1 1 = 31250 := by decide

-- Scalar certificate for the uniform cutoff n >= 20. The analytic
-- argument uses R(A)=A(3A+2)/(2A+1)^2, and splits at A=3.
theorem low_base20 : 200 * 100 * 20^3 * 33^20 < 297 * 199 * 49^20 := by decide

theorem low_step : 21^3 * 33 < 20^3 * 49 := by decide

theorem high_base20 : 200 * 81 * 20 * 3^20 < 297 * 32 * 4^20 := by decide

theorem high_step : 21 * 3 < 20 * 4 := by decide

theorem denominator_base20 : 100*(20+2) < (2:Nat)^20 := by decide

theorem inverse_base20 : 1000 < (2:Nat)^20 := by decide

-- Induction certificates for every degree n >= 20, not a finite scan.
theorem low_ratio (n : Nat) (h : 20 ≤ n) :
    (n+1)^3*33 < n^3*49 := by
  have h0 : 20*(n+1) ≤ 21*n := by omega
  have h1 := Nat.pow_le_pow_left h0 3
  rw [Nat.mul_pow, Nat.mul_pow] at h1
  have h2 := Nat.mul_le_mul_right 33 h1
  have h3 := Nat.mul_lt_mul_of_pos_right low_step (Nat.pow_pos (by omega : 0<n) : 0<n^3)
  apply Nat.lt_of_mul_lt_mul_left (a := 20^3)
  calc
    20^3 * ((n+1)^3*33) ≤ 21^3*n^3*33 := by
      simpa [Nat.mul_assoc] using h2
    _ = (21^3*33)*n^3 := by ac_rfl
    _ < (20^3*49)*n^3 := h3
    _ = 20^3*(n^3*49) := by ac_rfl

theorem low_all_from20 (k : Nat) :
    200 * 100 * (20+k)^3 * 33^(20+k) < 297 * 199 * 49^(20+k) := by
  induction k with
  | zero => exact low_base20
  | succ k ih =>
    let n := 20+k
    have hn : 20 ≤ n := by omega
    change 200*100*(n+1)^3*33^(n+1) < 297*199*49^(n+1)
    calc
      200*100*(n+1)^3*33^(n+1) = 200*100*33^n*((n+1)^3*33) := by
        rw [Nat.pow_succ 33 n]; ac_rfl
      _ < 200*100*33^n*(n^3*49) :=
        Nat.mul_lt_mul_of_pos_left (low_ratio n hn) (Nat.mul_pos (by decide) (Nat.pow_pos (by decide)))
      _ = (200*100*n^3*33^n)*49 := by ac_rfl
      _ < (297*199*49^n)*49 := Nat.mul_lt_mul_of_pos_right ih (by decide)
      _ = 297*199*49^(n+1) := by rw [Nat.pow_succ]; ac_rfl

theorem low_all (n : Nat) (h : 20 ≤ n) :
    200 * 100 * n^3 * 33^n < 297 * 199 * 49^n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  exact low_all_from20 k

theorem high_all_from20 (k : Nat) :
    200 * 81 * (20+k) * 3^(20+k) < 297 * 32 * 4^(20+k) := by
  induction k with
  | zero => exact high_base20
  | succ k ih =>
    let n := 20+k
    have h : (n+1)*3 < n*4 := by omega
    change 200*81*(n+1)*3^(n+1) < 297*32*4^(n+1)
    calc
      200*81*(n+1)*3^(n+1) = 200*81*3^n*((n+1)*3) := by
        rw [Nat.pow_succ]; ac_rfl
      _ < 200*81*3^n*(n*4) :=
        Nat.mul_lt_mul_of_pos_left h (Nat.mul_pos (by decide) (Nat.pow_pos (by decide)))
      _ = (200*81*n*3^n)*4 := by ac_rfl
      _ < (297*32*4^n)*4 := Nat.mul_lt_mul_of_pos_right ih (by decide)
      _ = 297*32*4^(n+1) := by rw [Nat.pow_succ]; ac_rfl

theorem high_all (n : Nat) (h : 20 ≤ n) :
    200 * 81 * n * 3^n < 297 * 32 * 4^n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  exact high_all_from20 k

theorem denominator_all_from20 (k : Nat) : 100*(20+k+2) < (2:Nat)^(20+k) := by
  induction k with
  | zero => exact denominator_base20
  | succ k ih =>
    let n := 20+k
    change 100*(n+1+2) < (2:Nat)^(n+1)
    rw [Nat.pow_succ]
    change 100*(n+2) < (2:Nat)^n at ih
    omega

theorem denominator_all (n : Nat) (h : 20 ≤ n) : 100*(n+2) < (2:Nat)^n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  exact denominator_all_from20 k

theorem inverse_all (n : Nat) (h : 20 ≤ n) : 1000 < (2:Nat)^n := by
  have h1 := denominator_all n h
  omega

#print axioms low_all
#print axioms high_all
#print axioms denominator_all
#print axioms inverse_all

#print axioms weight_pos
#print axioms violates_two_a
#print axioms weighted_grid
#print axioms endpoint_coefficients
#print axioms low_base20
#print axioms low_step
#print axioms high_base20
#print axioms high_step
#print axioms denominator_base20
#print axioms inverse_base20

end WeightedShift23
