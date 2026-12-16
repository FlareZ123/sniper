import Std

namespace BoseBurtonAsymptotic105
set_option maxRecDepth 8192
set_option exponentiation.threshold 32768

-- Rational arithmetic for the five signed-perturbation error terms:
-- 2/3 + 1/8 + 1/24 + 1/768 + 1/65536 < 1.
theorem nearFlat_budget :
    2 * (196608 / 3) + 196608 / 8 + 196608 / 24 +
      196608 / 768 + 196608 / 65536 < (196608 : Nat) := by decide

-- Integer constant in the large-defect certificate.
theorem fourier_budget : 17 * 8 * 1024 = (139264 : Nat) := by decide

def thresholdCertificate (s R J : Nat) : Prop :=
  2*s+2 ≤ R ∧ J+3 ≤ R ∧
  (s-1)^(J+1) * (32768*R*s*s) ≤ s^(J+1) ∧
  139264*(2*R)^2*s*s*4^J ≤ 2^R

theorem c2 : thresholdCertificate 3 121 42 := by unfold thresholdCertificate; decide
theorem c3 : thresholdCertificate 7 300 129 := by unfold thresholdCertificate; decide
theorem c4 : thresholdCertificate 15 692 323 := by unfold thresholdCertificate; decide
theorem c5 : thresholdCertificate 31 1551 750 := by unfold thresholdCertificate; decide
theorem c6 : thresholdCertificate 63 3405 1675 := by unfold thresholdCertificate; decide
theorem c7 : thresholdCertificate 127 7393 3667 := by unfold thresholdCertificate; decide
theorem c8 : thresholdCertificate 255 15919 7928 := by unfold thresholdCertificate; decide

#print axioms nearFlat_budget
#print axioms fourier_budget
#print axioms c2
#print axioms c3
#print axioms c4
#print axioms c5
#print axioms c6
#print axioms c7
#print axioms c8
end BoseBurtonAsymptotic105
