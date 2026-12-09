import Std

/- Arithmetic cores of the augmented-lattice moment problem. The entire
   Cauchy-transform growth argument and sign-variation proof are analytic. -/
namespace AugmentedLattice96

theorem adjacentSignParity (b c s i : Int) :
    ((b+s-i)%2 ≠ (c+s-(i+1))%2) ↔ (c-b)%2=0 := by omega

theorem parityGap (v r : Nat) (hv : v ≤ r+1)
    (hm : r ≤ v+1) (hp : r%2 = v%2) : v ≤ r := by omega

theorem growthExponent (s d e k : Int) :
    (d-s)*k+e*k = -(s-e-d)*k := by grind

theorem signedGrowthExponent (s d e k : Int) :
    (d-s)*k+2*e*k = -(s-2*e-d)*k := by grind

theorem positiveAfterPerturbation (m r eps : Rat)
    (hm : 0 ≤ m) (he : 0 ≤ eps) (h : -(m/2) ≤ eps*r) :
    m/2 ≤ m+eps*r := by grind

theorem eliminationStep (m r eps : Rat) (h : eps*r = -(m/2)) :
    m+eps*r=m/2 := by grind

theorem transferMass (target others outside : Rat)
    (h : -target/2+others+outside=0) (ho : others ≤ target/4) :
    target/4 ≤ outside := by grind

theorem preserveLower (m delta eta : Rat) (h : -eta*m ≤ delta)
    (hm : 0 ≤ m) (he : eta ≤ 1/2) : m/2 ≤ m+delta := by
  have h1 := Rat.mul_le_mul_of_nonneg_right he hm
  grind

#print axioms adjacentSignParity
#print axioms parityGap
#print axioms growthExponent
#print axioms signedGrowthExponent
#print axioms positiveAfterPerturbation
#print axioms eliminationStep
#print axioms transferMass
#print axioms preserveLower
end AugmentedLattice96
