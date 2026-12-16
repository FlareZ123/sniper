import Std

/-!
Fifteen closed natural-number checks for the all-start power-tail proof.

These are only the finite numerical steps in the analytic proof.  This file
does not claim to formalize real integration, Bernstein conversion, the
Newton decomposition, denominator monotonicity, or the analytic ratio bounds.

The first six checks certify
  (k+2)*(k+1)^(2*k-4) <= k^(2*k-2),   k=2,...,7,
strictly for k>2.  For k>=8 the analytic argument uses exp(2)<8.

The next six checks certify R(k,0,k+3)>1, where
  R = k*choose(k+3,k)*choose(2*k+6,k+3)/(k+7)
      * ((k-1)/(2*k+6))^(2*k-2).
The displayed definitions clear its positive denominator by multiplying by
6*((k+3)!)^2.  No binomial values or rational approximations are assumed.

The last three checks certify the rational comparisons used for k>=8:
  (33/10)^2 < 11,  (11/4)^2 < 8, and
  (64/3)*(4/11)^8*(33/10)*48 > 1.

Every proof below is kernel reduction of a closed Nat proposition via
`decide`.  There is no `native_decide`, axiom, or placeholder proof.
-/

namespace TailFrontierSmall12

set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

def firstOddLeft (k : Nat) : Nat :=
  (k + 2) * (k + 1) ^ (2 * k - 4)

def firstOddRight (k : Nat) : Nat :=
  k ^ (2 * k - 2)

def thirdOddNumerator (k : Nat) : Nat :=
  k * (k + 1) * (k + 2) * (k + 3) * factorial (2 * k + 6) *
    (k - 1) ^ (2 * k - 2)

def thirdOddDenominator (k : Nat) : Nat :=
  6 * (k + 7) * (2 * k + 6) ^ (2 * k - 2) *
    (factorial (k + 3)) ^ 2

theorem first_odd_k2 : firstOddLeft 2 ≤ firstOddRight 2 := by decide
theorem first_odd_k3 : firstOddLeft 3 < firstOddRight 3 := by decide
theorem first_odd_k4 : firstOddLeft 4 < firstOddRight 4 := by decide
theorem first_odd_k5 : firstOddLeft 5 < firstOddRight 5 := by decide
theorem first_odd_k6 : firstOddLeft 6 < firstOddRight 6 := by decide
theorem first_odd_k7 : firstOddLeft 7 < firstOddRight 7 := by decide

theorem third_odd_k2 : thirdOddDenominator 2 < thirdOddNumerator 2 := by decide
theorem third_odd_k3 : thirdOddDenominator 3 < thirdOddNumerator 3 := by decide
theorem third_odd_k4 : thirdOddDenominator 4 < thirdOddNumerator 4 := by decide
theorem third_odd_k5 : thirdOddDenominator 5 < thirdOddNumerator 5 := by decide
theorem third_odd_k6 : thirdOddDenominator 6 < thirdOddNumerator 6 := by decide
theorem third_odd_k7 : thirdOddDenominator 7 < thirdOddNumerator 7 := by decide

theorem sqrt_eleven_lower : (33 : Nat) ^ 2 < 11 * 10 ^ 2 := by decide
theorem exp_square_majorant : (11 : Nat) ^ 2 < 8 * 4 ^ 2 := by decide
theorem uniform_ratio_margin :
    (3 : Nat) * 10 * 11 ^ 8 < 64 * 48 * 33 * 4 ^ 8 := by decide

end TailFrontierSmall12
