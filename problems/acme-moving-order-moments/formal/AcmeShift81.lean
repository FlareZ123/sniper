import Std

/- Exact finite algebra used in the independent analytic review. -/
namespace AcmeShift81

def tailPoly (n : Nat) : Nat := n^3 + 6*n^2 + 18*n + 26

def scaledSum : Nat → Nat
  | 0 => 0
  | n+1 => 2 * scaledSum n + (n+1)^3

theorem tail_step (n : Nat) : (n+1)^3 + tailPoly (n+1) = 2 * tailPoly n := by
  simp only [tailPoly]
  grind

theorem cubic_dyadic_sum (n : Nat) : scaledSum n + tailPoly n = 26 * 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [scaledSum, Nat.add_assoc, tail_step, ← Nat.mul_add, ih, Nat.pow_succ]
    grind

theorem correction_sign_identity (b : Int) :
  3*(b+2)*(b+3) - 5*(b+2)^2 = -(b+2)*(2*b+1) := by grind

theorem log_remainder_constant :
    (1 + 10 + 15 + 60 : Nat) = 2*43 ∧ 43*8 < 360 := by decide

def hermite : Nat → Int → Int
  | 0, _ => 1
  | 1, x => x
  | n+2, x => x * hermite (n+1) x - (Int.ofNat (n+1)) * hermite n x

theorem hermite_even_at_zero : hermite 4 0 = 3 ∧ hermite 6 0 = -15 := by decide

theorem hermite_odd_at_zero : hermite 3 0 = 0 ∧ hermite 5 0 = 0 ∧ hermite 7 0 = 0 ∧ hermite 9 0 = 0 := by decide

theorem hermite_three (x : Int) : hermite 3 x = x^3 - 3*x := by
  simp only [hermite]
  grind

theorem hermite_four (x : Int) : hermite 4 x = x^4 - 6*x^2 + 3 := by
  simp only [hermite]
  grind

theorem cubic_phase_coefficients : (6^2*2 : Nat) = 72 ∧
    6*24 = 144 ∧ 6^3*6 = 1296 := by decide

#print axioms tail_step
#print axioms cubic_dyadic_sum
#print axioms correction_sign_identity
#print axioms log_remainder_constant
#print axioms hermite_even_at_zero
#print axioms hermite_odd_at_zero
#print axioms hermite_three
#print axioms hermite_four
#print axioms cubic_phase_coefficients
end AcmeShift81
