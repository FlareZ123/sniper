import Std
set_option maxHeartbeats 0

namespace IRDCSHigh92

/-! Strict arithmetic consequences of the separately checked exact integer
141420-row dual certificate. Neither the Python enumeration nor the
source-localized nine-hit theorem is surreptitiously assumed proved here. -/

theorem high92 (H : Nat) (h : 91_408_094 ≤ 1_000_000*H) : 92 ≤ H := by
  omega

theorem maximal_modulus (H M : Nat) (hH : 92 ≤ H)
  (hM : 500+H ≤ M) : 592 ≤ M := by
  omega

theorem spread_ratio (m M : Nat) (hm : m ≤ 219)
  (hM : 592 ≤ M) : 592*m ≤ 219*M := by
  omega

theorem strict_certificate : 91*1_000_000 < 91_408_094 := by
  omega
end IRDCSHigh92

#print axioms IRDCSHigh92.high92
#print axioms IRDCSHigh92.maximal_modulus
#print axioms IRDCSHigh92.spread_ratio
