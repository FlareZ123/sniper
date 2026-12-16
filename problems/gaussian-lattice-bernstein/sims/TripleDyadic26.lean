import Std

namespace Agent26

/-- Integer obstruction behind the three-distinct-width, unit-lattice
    odd extremal Gaussian moment problem. The analytic and valuation
    reductions to these hypotheses are supplied in the companion note. -/
theorem unitGridTripleImpossible
    (u v g B C k z : Int)
    (hu : 0 < u) (hB : 0 < B) (hC : 0 < C) (hg : 1 ≤ g)
    (hv : B + 1 ≤ v ∨ v ≤ -(B + 1))
    (hk : k = u-v) (hfact : k*z = B)
    (heq : C = u*(z-2*g*g*v)) : False := by
  have hkdvd : k ∣ B := ⟨z, hfact.symm⟩
  have hkbound : k ≤ B := Int.le_of_dvd hB hkdvd
  have hvpos : B+1 ≤ v := by
    rcases hv with h | h
    · exact h
    · omega
  have hzdvd : z ∣ B := ⟨k, by simpa [Int.mul_comm] using hfact.symm⟩
  have hzbound : z ≤ B := Int.le_of_dvd hB hzdvd
  have hg2 : 1 ≤ 2*g*g := by
    have h1 : 2 ≤ 2*g := by omega
    have h2 := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ g by omega)
    omega
  have hprod : v ≤ 2*g*g*v := by
    have h := Int.mul_le_mul_of_nonneg_right hg2 (show 0 ≤ v by omega)
    simpa using h
  have hnonpos : z-2*g*g*v ≤ 0 := by omega
  have h := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ u by omega) hnonpos
  omega

/-- Explicit primitive divisor certificate for the grid density three.
    Here r=8, R=16, kappa=3, gcd g=1, and centers 17/3,-64/3,0. -/
theorem densityThreeExample :
    (17 : Int) - (-64) = 81 ∧
    (81 : Int) * 7 = 3^2*(8^2-1) ∧
    (3 : Int)^2*(16^2-1) = 17*(7-2*1*1*(-64)) ∧
    (-64 : Int) % 8 = 0 := by decide

/-- Denominator-cleared moments of the explicit three-atom example.
    The normalized masses (-64,-17,81) cancel moments 0,1,2,
    but not moment 3. Centers are A/3; squared widths are 1,64,256.
    Multiply moments 1,2,3 by 3,18,54 respectively. -/
theorem densityThreeMoments :
    (-64 : Int) - 17 + 81 = 0 ∧
    (-64 : Int)*17 - 17*(-64) = 0 ∧
    (-64 : Int)*(2*17^2+9*1) - 17*(2*(-64)^2+9*64) + 81*(9*256) = 0 ∧
    (-64 : Int)*(2*17^3+27*17*1) - 17*(2*(-64)^3+27*(-64)*64) ≠ 0 := by decide

#print axioms unitGridTripleImpossible
#print axioms densityThreeExample
#print axioms densityThreeMoments

end Agent26
