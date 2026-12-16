import OnsetEtaPositive61
import OnsetEtaNegative61

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ExactOnset61

theorem strict_integer_signs :
    signCertificate (eulerEta powersA false) (eulerEta powersB true) = true := by
  rw [eta_positive, eta_negative]
  decide +kernel

theorem power_input_coverage :
    inputIndices = (List.range 128).map (fun j => j+1) := by decide

theorem parameters :
    scale = (2 : Int)^256 ∧ powerTerms = 192 ∧ etaTerms = 128 ∧ betaTerms = 160 ∧
    numerator = 500001 ∧ denominator = 1000000 ∧ firstFailure = 10816562870 ∧
    binomialTail = (2 : Int)^256 / 2^193 ∧ etaTail = (2 : Int)^256 / 2^128 := by decide

end ExactOnset61
