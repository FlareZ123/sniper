import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace IRDCSHigh91
/-!
Scalar Lean4.36 proof from the exact integer proof checker.
The checker enumerates and verifies all 141420 source-faithful rows; the
mathematical global-sum argument and Agent104's localized-nine theorem
are explicit analytic dependencies, NOT claimed to be encoded here.
-/
theorem integer_h91 (H : Nat)
    (h : 90_465_956 ≤ 1_000_000 * H) : 91 ≤ H := by
  omega

theorem maximum_modulus (H M : Nat) (hH : 91 ≤ H)
    (hM : 500 + H ≤ M) : 591 ≤ M := by
  omega

theorem minimum_ratio (m M : Nat) (hm : m ≤ 219)
    (hM : 591 ≤ M) : 197*m ≤ 73*M := by
  omega

theorem strict_numerator : 90 * 1_000_000 < 90_465_956 := by
  omega
end IRDCSHigh91
#print axioms IRDCSHigh91.integer_h91
#print axioms IRDCSHigh91.maximum_modulus
#print axioms IRDCSHigh91.minimum_ratio
