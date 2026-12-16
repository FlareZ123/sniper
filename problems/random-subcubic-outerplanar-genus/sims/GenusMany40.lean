import Std

namespace GenusMany40

-- Exactly the elementary coefficient estimates used in the analytic proof.
theorem rootStateDomination (a b : Nat) : a + 2*b <= 2*(a+b) := by omega

theorem rootDifferenceBound (a b p q c : Nat)
    (ha : a <= c*p) (hb : b <= c*q) : a+b <= c*(p+q) := by
  rw [Nat.mul_add]
  omega

theorem binaryFactor (n : Nat) (hn : 1 <= n) :
    2^(n+1)-1 <= 3*(2^n-1) := by
  rw [Nat.pow_succ]
  have h : 2 <= 2^n := by
    exact Nat.le_pow hn
  omega

-- Explicit constant used to certify a strict positive margin away from finite-size effects.
theorem limitingGap : (1+2)*(2+1)*8 = (2*2)*2*9 := by decide

theorem uniformMargin64 :
    8001 * (65+126) * (126+62) * 16 > 8192 * 65 * 126 * 4 * 17 := by decide

-- Index blocks from successive factors are disjoint, and the shifted
-- center and its two neighbors are within the degree interval.
theorem centerInterior (r : Nat) (hr : 3 <= r) :
    1 <= 2*r-1 ∧ 2*r-1+2 <= 3*r-2 := by omega

theorem shiftedCenter (h r : Nat) (hr : 3 <= r) :
    h < h+2*r-1 ∧ h+2*r-1 < h+(3*r-2) := by omega

theorem nearCubicSlack (k l n : Nat) (h : 2*k+l <= n) : l <= n-2*k := by omega

#print axioms rootStateDomination
#print axioms rootDifferenceBound
#print axioms binaryFactor
#print axioms limitingGap
#print axioms uniformMargin64
#print axioms centerInterior
#print axioms shiftedCenter
#print axioms nearCubicSlack
end GenusMany40
