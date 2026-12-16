import Std

namespace OddHankel15

-- Denominator-cleared, exact scalar inequalities in the prose proof.
theorem exp_bound : (11 : Nat)^3 < 21 * 4^3 := by decide

theorem curvature_margin : (27 : Nat) * 15^2 > 16 * 17^2 := by decide

theorem coefficient_error : (6 : Nat)*64 < 640 ∧ (16 : Nat) < 63 := by decide

-- q^2/(1-q)+(q/(1-q)^2-q)/2 = 1/240 + 31/7200.
theorem tail_constant : (1 : Nat)*30 + 31 = 61 := by decide
theorem diagonal_margin : (2 : Nat)*17*(9*225+61) < 13*7200 := by decide
theorem adjacent_factor : (3 : Nat)^2*8^2 < 9^2*8 := by decide
theorem first_limit_margin : (11 : Nat)*16 < 3*4*15 := by decide
theorem derivative_tail_margin : (2 : Nat)*7+8 < 49 := by decide

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def den (j n : Nat) : Nat := fac n * fac (n+j)^2
def num (j x n : Nat) : Int :=
  (List.range (n+1)).foldl (fun s k =>
    s + (- (Int.ofNat x))^k * Int.ofNat (fac j ^ 2 * (den j n / den j k))) 0

-- Normalized alternating partial sums for F_3^(j)(-x).
theorem first_derivative_upper : num 1 8 2 < 0 := by decide
theorem second_derivative_sign : num 1 27 7 > 0 := by decide
theorem third_derivative_lower : num 3 27 5 > 0 := by decide
theorem positive_maximum : num 0 27 7 > Int.ofNat (5*den 0 7) := by decide

#print axioms exp_bound
#print axioms curvature_margin
#print axioms coefficient_error
#print axioms tail_constant
#print axioms diagonal_margin
#print axioms adjacent_factor
#print axioms first_limit_margin
#print axioms derivative_tail_margin
#print axioms first_derivative_upper
#print axioms second_derivative_sign
#print axioms third_derivative_lower
#print axioms positive_maximum

end OddHankel15
