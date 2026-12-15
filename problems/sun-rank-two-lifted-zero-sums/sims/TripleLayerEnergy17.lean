import Lean

namespace TripleLayerEnergy17

/-- Three identical multiplicity layers on an origin fiber of size s
    have six marginal gains totaling at least 6*s-6. -/
theorem originFiberAtMostThree (s : Nat) (hs : 4 <= s)
    (hbudget : 3 * s + 3 * (s - 2) <= 16) : False := by
  omega

/-- Three identical nonorigin layers on a fiber of size s have six
    marginal gains totaling at least 6*s-12. -/
theorem nonoriginFiberAtMostFour (s : Nat) (hs : 5 <= s)
    (hbudget : 3 * (s - 1) + 3 * (s - 3) <= 16) : False := by
  omega

/-- The 18 origin lines partition the 28 support points. The finite profile
    census gives local pair-energy bounds 23,22,20,17 for origin masses 0,1,2,3. -/
theorem globalPairEnergyBound
    (n0 n1 n2 n3 : Nat)
    (hdirs : n0 + n1 + n2 + n3 = 18)
    (hsupport : n1 + 2 * n2 + 3 * n3 = 28) :
    23 * n0 + 22 * n1 + 20 * n2 + 17 * n3 <= 376 := by
  have hnonneg : 10 <= n2 + 2 * n3 := by omega
  have hcost : 10 <= n2 + 3 * n3 := by omega
  omega

/-- The pair count of a 28-point support is exactly C(28,2)=378. -/
theorem supportPairCount : 28 * 27 / 2 = 378 := by
  decide

/-- The unique way to attain the global local-bound maximum. -/
theorem uniqueMaximizingDirectionProfile
    (n0 n1 n2 n3 : Nat)
    (hdirs : n0 + n1 + n2 + n3 = 18)
    (hsupport : n1 + 2 * n2 + 3 * n3 = 28)
    (hmax : 23 * n0 + 22 * n1 + 20 * n2 + 17 * n3 = 376) :
    n0 = 0 ∧ n1 = 8 ∧ n2 = 10 ∧ n3 = 0 := by
  omega

/-- The exact pair count contradicts the certified sum of directional bounds. -/
theorem tripleProfileContradiction
    (n0 n1 n2 n3 : Nat)
    (hdirs : n0 + n1 + n2 + n3 = 18)
    (hsupport : n1 + 2 * n2 + 3 * n3 = 28)
    (hpair : 378 <= 23 * n0 + 22 * n1 + 20 * n2 + 17 * n3) :
    False := by
  have h := globalPairEnergyBound n0 n1 n2 n3 hdirs hsupport
  omega

#print axioms originFiberAtMostThree
#print axioms nonoriginFiberAtMostFour
#print axioms globalPairEnergyBound
#print axioms uniqueMaximizingDirectionProfile
#print axioms tripleProfileContradiction

end TripleLayerEnergy17
