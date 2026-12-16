import Std

namespace SquarefreeEntropy16

-- The high-half relative margin (1+1/(3h))^2 < 1+1/h.
theorem high_margin (h : Nat) (hh : 1 ≤ h) :
    (3*h+1)^2*h < 9*h^2*(h+1) := by
  have hh2 : h ≤ h*h := by simpa using Nat.mul_le_mul_left h hh
  have left : (3*h+1)^2*h = 9*(h*h*h)+6*(h*h)+h := by
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.add_mul, Nat.mul_add]
    grind
  have right : 9*h^2*(h+1) = 9*(h*h*h)+9*(h*h) := by
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.mul_add]
    grind
  rw [left,right]
  omega

-- A dyadic scalar base check; larger m is handled by scaling in the proof.
theorem dyadic_base : ∀ j : Fin 10,
    6 * ((127 + (j.val+1)-1)/(j.val+1)+2)^2 * 2^(j.val+2)
    ≤ max (1285 * 2^(j.val+2)) 4020405 := by decide

theorem dyadic_large : 6*((127+11-1)/11+2)^2 < 1285 := by decide
theorem high_min : 1287^2 ≤ 1658880 := by decide
theorem near_top_pair : 200*128^2 < 4020405-256 := by decide
theorem near_top_first : 200*(128^2+128)*20^2 < 2*(4020405-1)*19^2 := by decide
theorem near_top_sq : 20*128*1285 < 4020405 := by decide
theorem tail_scalar :
    21*(4*1157*2*4965*1000 + 35^2*15000*1000 + 15000*2*4965)
      < 10*(15000*2*4965*1000) := by decide
theorem far_exponential : 2*5^5 < 6^5 := by decide
theorem analytic_cutoff_base : 15*81920000^2 < 102481630431415235 := by decide

-- Taylor lower bounds for the rational tangent constants in the entropy gate.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def expNumerator (a b : Nat) : Nat :=
  (List.range 13).foldl (fun acc j => acc + a^j*b^(12-j)*(fact 12/fact j)) 0

def expDenominator (b : Nat) : Nat := b^12*fact 12

theorem tangent_quarter : 5*expDenominator 1000 < 4*expNumerator 224 1000 := by decide
theorem tangent_half : 3*expDenominator 1000 < 2*expNumerator 406 1000 := by decide
theorem tangent_one : 2*expDenominator 1000 < expNumerator 694 1000 := by decide
theorem tangent_two : 3*expDenominator 1000 < expNumerator 1099 1000 := by decide
theorem tangent_four : 5*expDenominator 1000 < expNumerator 1610 1000 := by decide
theorem exp_three_halves : 4*68^3 < 81*25^3 := by decide

#print axioms high_margin
#print axioms dyadic_base
#print axioms dyadic_large
#print axioms high_min
#print axioms near_top_pair
#print axioms near_top_first
#print axioms near_top_sq
#print axioms tail_scalar
#print axioms far_exponential
#print axioms analytic_cutoff_base
#print axioms tangent_quarter
#print axioms tangent_half
#print axioms tangent_one
#print axioms tangent_two
#print axioms tangent_four
#print axioms exp_three_halves
end SquarefreeEntropy16
