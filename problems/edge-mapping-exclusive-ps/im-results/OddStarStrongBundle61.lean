import Std.Tactic

-- The arithmetic part of the strong-bundle argument. The geometric inputs
-- (clean K4 orientation and paired paths) are proved in the companion note.
namespace OddStarStrongBundle61

theorem chargeForSuccess (c s : Nat) (hc : 4 ≤ c)
    (hsmall : c = 4 → s = 0) (hslots : 2*s ≤ c) :
    s ≤ 2*(c-4) := by
  by_cases h : c = 4
  · simp [h, hsmall h]
  · omega

theorem cleanEstimate (K E J clean B I Y : Nat)
    (hclean : K ≤ clean + 2*E + J)
    (hbundles : clean ≤ B + 2*I)
    (hbad : B ≤ Y) :
    K ≤ 2*E + J + Y + 2*I := by omega

theorem slackEstimate (K E J Y I delta : Nat)
    (hclean : K ≤ 2*E + J + Y + 2*I)
    (hJ : 2*E + I + J ≤ delta)
    (hY : 2*E + I + Y ≤ delta) : K ≤ 2*delta := by omega

theorem edgeBound (D n m K delta : Nat)
    (hK : K + 2*m = D*n)
    (hdelta : delta + 4*n = 12*K)
    (hslack : K ≤ 2*delta) :
    46*m + 8*n ≤ 23*(D*n) := by omega

theorem oddStarBound (t n m K delta : Nat)
    (hK : K + 2*m = 5*t*n)
    (hdelta : delta + 4*n = 12*K)
    (hslack : K ≤ 2*delta) :
    46*m + 8*n ≤ 115*(t*n) := by
  have h : 5*t*n = 5*(t*n) := by simp [Nat.mul_assoc]
  omega

end OddStarStrongBundle61

#print axioms OddStarStrongBundle61.chargeForSuccess
#print axioms OddStarStrongBundle61.cleanEstimate
#print axioms OddStarStrongBundle61.slackEstimate
#print axioms OddStarStrongBundle61.edgeBound
#print axioms OddStarStrongBundle61.oddStarBound
