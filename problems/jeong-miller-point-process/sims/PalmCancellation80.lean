import Std
namespace PalmCancellation80
-- All quantities are integer numerators under one common denominator.
-- For independent I,A_F, prodIF=jointIF. Splitting A_F into A and its
-- forbidden part gives the exact difference and the union-bound estimate.
theorem covariance_cancel (prodIF jointIF prodBad jointBad prodA jointA unionBound : Int)
    (hind : prodIF = jointIF)
    (hprod : prodIF = prodA + prodBad)
    (hjoint : jointIF = jointA + jointBad)
    (hbad : 0 ≤ prodBad)
    (harris : jointA ≤ prodA)
    (hunion : jointBad ≤ unionBound) :
    0 ≤ prodA - jointA ∧ prodA - jointA ≤ unionBound := by omega
-- Palm weighting cancels a positive integer denominator exactly, in the
-- cleared-denominator version of the inequality.
theorem palm_weight (q a b w : Nat) (h : a*b ≤ w) :
    (q*a)*b ≤ q*w := by
  rw [Nat.mul_assoc]
  exact Nat.mul_le_mul_left q h
#print axioms covariance_cancel
#print axioms palm_weight
end PalmCancellation80
