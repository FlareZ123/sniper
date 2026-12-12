import Std

set_option warningAsError true

namespace PaleyComplementCritic

-- d forbidden directions, d-k antipodal pairs, j missing radial directions.
-- If the complement is a scalar square then its degree accounts for at
-- least two roots at each missing direction: all pairs must be nonsquare.
theorem squareComplementBudget (d k m h j : Int)
    (hm : m = d-k) (hj : j = d-h) (hh : h ≤ m)
    (rootBudget : 2*j ≤ 2*k) : j = k ∧ h = m := by omega

-- If NQ is a scalar square, its anisotropic norm factor contributes two
-- additional degrees beyond the double roots at the missing directions.
theorem normTimesComplementImpossible (k j : Int)
    (missing : k ≤ j) (degreeBudget : 2*j+2 ≤ 2*k) : False := by omega

-- The two projective character sums differ by twice the forbidden sum.
-- h is the number of nonsquare points, not the number of antipodal pairs.
theorem nonsquarePointBudget (d k j h S T C1 C2 : Int)
    (hj : j ≤ 2*k) (hdef : h = 2*(d-j))
    (energy : S-T = h) (supper : S ≤ C1) (tlower : -C2 ≤ T) :
    h ≤ C1+C2 ∧ 2*d-4*k ≤ C1+C2 := by omega

-- Algebra behind the closed form threshold. Here t is a nonnegative
-- integer specialization of sqrt(r); the real calculation is in prose.
theorem gapFactorization (t k : Int) :
    t*t+1-4*k-(4*k-2)*t = (t+1)*(t+1-4*k) := by
  grind

theorem gapAtSquare (t k : Int) (ht : 0 ≤ t)
    (h : t*t+1-4*k ≤ (4*k-2)*t) : t+1 ≤ 4*k := by
  have hprod : (t+1)*(t+1-4*k) ≤ 0 := by
    rw [← gapFactorization]
    omega
  by_cases hn : t+1 ≤ 4*k
  · exact hn
  · have hp : 0 < (t+1)*(t+1-4*k) := Int.mul_pos (by omega) (by omega)
    omega

-- In the same-norm branch a pair with both square sum and difference
-- cannot exist when the unit-circle sign changes under negation.
theorem oddCircleImpossible (sign : Int) (_hs : sign = 1 ∨ sign = -1)
    (sumSquare : -sign = 1) (differenceSquare : sign = 1) : False := by omega

-- In the even-d branch every two distinct antipodal classes must have
-- opposite signs. Three such classes are impossible.
theorem threeCirclePairsImpossible (a b c : Int)
    (ha : a = 1 ∨ a = -1) (hab : a*b = -1)
    (hac : a*c = -1) (hbc : b*c = -1) : False := by
  rcases ha with h | h <;> subst a <;> simp at hab hac <;> subst b <;> subst c <;> simp at hbc

#print axioms squareComplementBudget
#print axioms normTimesComplementImpossible
#print axioms nonsquarePointBudget
#print axioms gapFactorization
#print axioms gapAtSquare
#print axioms oddCircleImpossible
#print axioms threeCirclePairsImpossible

end PaleyComplementCritic
