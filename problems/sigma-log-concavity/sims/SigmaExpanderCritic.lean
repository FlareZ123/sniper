import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option exponentiation.threshold 14000

namespace SigmaExpanderCritic

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def scaledTerm (j : Nat) : Nat :=
  406 * 44^j * 25^(17-j) * (fact 17 / fact j)

def scaledSum : Nat → Nat
  | 0 => scaledTerm 0
  | n + 1 => scaledSum n + scaledTerm (n + 1)

-- Common denominator = 406 * 25^17 * 17!. The analytic tail bound is prose.
theorem taylorUpper :
    1000 * (scaledSum 16 + 450 * 44^17) < 5813 * (406 * 25^17 * fact 17) := by decide

def a : Nat := 64 * 5813^2
def b : Nat := 2187 * 1000^2
def pref : Nat := 4 * 98000^2 * ((98001 * 98002 * 98003 * 98004 * 98005) / 120)

theorem blockBound : 73800 * a^1000 < b^1000 := by decide

theorem prefactorBound : 16 * pref^2 < 73800^14 := by decide

theorem finiteRatio : 16 * pref^2 * a^14000 < b^14000 := by
  have ha : 0 < a := by decide
  have hp := Nat.mul_lt_mul_of_pos_right prefactorBound (Nat.pow_pos (n := 14) (Nat.pow_pos (n := 1000) ha))
  have hb := Nat.pow_lt_pow_left blockBound (n := 14) (by decide)
  rw [Nat.mul_pow] at hb
  calc
    16 * pref^2 * a^14000 = 16 * pref^2 * (a^1000)^14 := by rw [← Nat.pow_mul]
    _ < 73800^14 * (a^1000)^14 := hp
    _ < (b^1000)^14 := hb
    _ = b^14000 := by rw [← Nat.pow_mul]

theorem expanderRateGap : 64 * 5825^2 < 2187 * 1000^2 := by decide

theorem slackBound : 5813 * 1000 < 5825 * 999 := by decide

-- The exponent -1/3 + (4/3)(13/100) = -4/25, in denominator 300.
theorem entropyExponent : (100 : Int) - 4*13 = 12*4 := by decide

#print axioms taylorUpper
#print axioms blockBound
#print axioms prefactorBound
#print axioms finiteRatio
#print axioms expanderRateGap
#print axioms slackBound
#print axioms entropyExponent
end SigmaExpanderCritic
