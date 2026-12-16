import Std

/-!
Scalar consequences of Agent 61's quadratic-equality manuscript.

These are arithmetic statements.  In particular the existence of a square
root in the equality case is an EXPLICIT INPUT to the degree-739 theorem;
this source does not prove the spectral or rank-three graph argument.
Natural-number equations use addition rather than truncated subtraction
wherever a signed defect is intended.
-/

namespace PrimeEquality61

theorem square_linear_expansion (q : Nat) :
    (9 * q + 2) * (9 * q + 2) = 81 * (q * q) + 36 * q + 4 := by
  have hprod : (9 * q) * (9 * q) = 81 * (q * q) := by
    calc
      (9 * q) * (9 * q) = 9 * (q * (9 * q)) := Nat.mul_assoc 9 q (9 * q)
      _ = 9 * ((q * 9) * q) :=
        congrArg (fun n : Nat => 9 * n) (Nat.mul_assoc q 9 q).symm
      _ = 9 * ((9 * q) * q) := by rw [Nat.mul_comm q 9]
      _ = 9 * (9 * (q * q)) :=
        congrArg (fun n : Nat => 9 * n) (Nat.mul_assoc 9 q q)
      _ = 81 * (q * q) := (Nat.mul_assoc 9 9 (q * q)).symm
  simp only [Nat.add_mul, Nat.mul_add]
  rw [hprod]
  omega

theorem parameter_polynomial_expansion (w a c d : Nat)
    (hc : c = 9 * w ^ 2 + 2)
    (ha : 2 * a = c * c - c + 2) (hd : d + c = 3 * a) :
    2 * a = 81 * w ^ 4 + 27 * w ^ 2 + 4 ∧
    2 * d = 243 * w ^ 4 + 63 * w ^ 2 + 8 := by
  have hpow : w ^ 2 * w ^ 2 = w ^ 4 := (Nat.pow_add w 2 2).symm
  have hcc : c * c = 81 * w ^ 4 + 36 * w ^ 2 + 4 := by
    calc
      c * c = (9 * w ^ 2 + 2) * (9 * w ^ 2 + 2) :=
        congrArg (fun n : Nat => n * n) hc
      _ = 81 * (w ^ 2 * w ^ 2) + 36 * w ^ 2 + 4 :=
        square_linear_expansion (w ^ 2)
      _ = 81 * w ^ 4 + 36 * w ^ 2 + 4 :=
        congrArg (fun n : Nat => 81 * n + 36 * w ^ 2 + 4) hpow
  have hc₁ : 1 ≤ c := by omega
  have hmul := Nat.mul_le_mul_right c hc₁
  simp only [Nat.one_mul] at hmul
  constructor <;> omega

def defectOf (w : Nat) : Nat := 9 * w ^ 2 + 2
def atomSizeOf (w : Nat) : Nat := (81 * w ^ 4 + 27 * w ^ 2 + 4) / 2
def degreeOf (w : Nat) : Nat := (243 * w ^ 4 + 63 * w ^ 2 + 8) / 2

theorem parameters_equal_closed_form (w a c d : Nat)
    (hc : c = 9 * w ^ 2 + 2)
    (ha : 2 * a = c * c - c + 2) (hd : d + c = 3 * a) :
    c = defectOf w ∧ a = atomSizeOf w ∧ d = degreeOf w := by
  obtain ⟨ha', hd'⟩ := parameter_polynomial_expansion w a c d hc ha hd
  dsimp [defectOf, atomSizeOf, degreeOf]
  constructor
  · exact hc
  · constructor <;> omega

theorem square_monotone (x y : Nat) (h : x ≤ y) : x * x ≤ y * y := by
  exact Nat.le_trans (Nat.mul_le_mul_right x h) (Nat.mul_le_mul_left y h)

theorem small_odd_parameter (w : Nat)
    (hw : 1 ≤ w) (hodd : w % 2 = 1) (hsmall : degreeOf w < 293269) :
    w = 1 ∨ w = 3 ∨ w = 5 := by
  have hw₇ : w < 7 := by
    by_cases h : 7 ≤ w
    · have h₂ : 49 ≤ w ^ 2 := by
        have hs := square_monotone 7 w h
        simpa only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.mul_one] using hs
      have h₄ : 2401 ≤ w ^ 4 := by
        have hs := square_monotone 49 (w ^ 2) h₂
        have hpow : w ^ 2 * w ^ 2 = w ^ 4 := (Nat.pow_add w 2 2).symm
        rw [hpow] at hs
        exact hs
      dsimp [degreeOf] at hsmall
      omega
    · omega
  omega

theorem first_four_parameter_values :
    (defectOf 1 = 11 ∧ atomSizeOf 1 = 56 ∧ degreeOf 1 = 157) ∧
    (defectOf 3 = 83 ∧ atomSizeOf 3 = 3404 ∧ degreeOf 3 = 10129) ∧
    (defectOf 5 = 227 ∧ atomSizeOf 5 = 25652 ∧ degreeOf 5 = 76729) ∧
    (defectOf 7 = 443 ∧ atomSizeOf 7 = 97904 ∧ degreeOf 7 = 293269) ∧
    (7 * 1447 : Nat) = 10129 ∧ 277 * 277 = 76729 := by
  decide +kernel

/-- Bounded trial-division certificates for the first and fourth values.
These are not assertions about existence of graphs at those parameters. -/
theorem endpoint_trial_divisor_certificates :
    (∀ n : Fin 13, 2 ≤ n.val → 157 % n.val ≠ 0) ∧
    ((12 : Nat) ^ 2 ≤ 157 ∧ 157 < 13 ^ 2) ∧
    (∀ n : Fin 542, 2 ≤ n.val → 293269 % n.val ≠ 0) ∧
    ((541 : Nat) ^ 2 ≤ 293269 ∧ 293269 < 542 ^ 2) := by
  decide +kernel

theorem degree739_least_admissible :
    (2 * 739 + 5 * 23 : Nat) = 3 * (23 * 23) + 6 ∧
    (∀ c : Nat, 2 * 739 + 5 * c ≤ 3 * (c * c) + 6 → 23 ≤ c) := by
  constructor
  · decide
  · intro c hc
    by_cases h : 23 ≤ c
    · exact h
    · have hlt : c < 23 := by omega
      have hfinite : ∀ z : Fin 23,
          ¬ (2 * 739 + 5 * z.val ≤ 3 * (z.val * z.val) + 6) := by
        decide +kernel
      exact False.elim (hfinite ⟨c, hlt⟩ hc)

theorem no_square_twenty_one (z : Nat) : z * z ≠ 21 := by
  intro heq
  by_cases h : z ≤ 4
  · have hmul := Nat.mul_le_mul_left z h
    omega
  · have h₅ : 5 ≤ z := by omega
    have hmul := Nat.mul_le_mul_left z h₅
    omega

theorem degree739_lower_508 (κ a c : Nat)
    (hk : κ = 2 * a) (hrel : 739 + c = 3 * a)
    (hquadratic : 2 * 739 + 5 * c ≤ 3 * (c * c) + 6) :
    508 ≤ κ := by
  have hc := degree739_least_admissible.2 c hquadratic
  omega

theorem degree739_equality_profile (κ a c : Nat)
    (hk : κ = 2 * a) (hrel : 739 + c = 3 * a) (heq : κ = 508) :
    a = 254 ∧ c = 23 ∧ 2 * a = c * c - c + 2 := by
  have ha : a = 254 := by omega
  have hc : c = 23 := by omega
  refine ⟨ha, hc, ?_⟩
  rw [ha, hc]

theorem degree739_next_multiple (κ : Nat)
    (hbound : 508 ≤ κ) (hfour : κ % 4 = 0) (hne : κ ≠ 508) :
    512 ≤ κ := by
  omega

/-- The square-root implication below is the precise external spectral
input.  No spectral or graph theorem is assumed to have been formalized. -/
theorem degree739_two_neighbor_bound (κ a c : Nat)
    (hk : κ = 2 * a) (hrel : 739 + c = 3 * a) (hfour : κ % 4 = 0)
    (hquadratic : 2 * 739 + 5 * c ≤ 3 * (c * c) + 6)
    (hspectral : 2 * a = c * c - c + 2 → ∃ z : Nat, z * z + 2 = c) :
    512 ≤ κ := by
  have hbound := degree739_lower_508 κ a c hk hrel hquadratic
  have hne : κ ≠ 508 := by
    intro heq
    obtain ⟨ha, hc, hequality⟩ := degree739_equality_profile κ a c hk hrel heq
    obtain ⟨z, hz⟩ := hspectral hequality
    have hbad : z * z = 21 := by omega
    exact no_square_twenty_one z hbad
  exact degree739_next_multiple κ hbound hfour hne

theorem degree739_other_branch_values :
    (3 * ((739 + 4) / 4) : Nat) = 555 ∧ 512 ≤ 555 ∧ 512 ≤ 739 ∧
    (2 * (739 + 23) / 3 : Nat) = 508 ∧ 21 ≠ 4 * 4 ∧ 21 ≠ 5 * 5 := by
  decide +kernel

#print axioms parameter_polynomial_expansion
#print axioms parameters_equal_closed_form
#print axioms small_odd_parameter
#print axioms first_four_parameter_values
#print axioms endpoint_trial_divisor_certificates
#print axioms degree739_least_admissible
#print axioms no_square_twenty_one
#print axioms degree739_equality_profile
#print axioms degree739_two_neighbor_bound
#print axioms degree739_other_branch_values

end PrimeEquality61
