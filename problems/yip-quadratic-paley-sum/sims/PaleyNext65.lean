import Std

set_option warningAsError true

namespace PaleyNext65

-- For u=d=2k the collision budget is W=k+E+a, with W<=2k.
theorem collisionBudget (k W E a B : Nat)
    (hW : W = k+E+a) (hcap : W <= 2*k) (hB : B <= E) :
    E <= k /\ B <= k /\ k <= 2*k-B := by omega

-- If the quartic is nonzero, at most four good directions are not
-- occupied by S. Bad U-radial directions cost at least two excess units.
theorem quarticContradiction (k W b e E B : Nat)
    (hk : 11 <= k) (hW : W = b+e) (he : e <= k-1)
    (hbudget : k+E <= W) (hB : B <= E)
    (hgood : 2*k <= B+e+4) (hcost : 2*(b-4) <= E) : False := by omega

-- First J moments agree with a single squared value. A nonminimal
-- direction requires 3+2*delta>J, where J=floor((2k-B-1)/2).
-- This is a linear form of the resulting integer lower bound on delta.
theorem defectFloor (k B J delta : Int)
    (hJlo : 2*k-B-2 <= 2*J) (hdefect : J < 3+2*delta) :
    2*k-B-6 <= 4*delta := by omega

-- Concavity bound: at least three bad directions would exceed the
-- whole collision budget for k>=14.
theorem atMostTwoBad (k B delta : Int)
    (hk : 14 <= k) (hB : B <= k) (hB0 : 0 <= B)
    (hdefect : 2*k-B-6 <= 4*delta) (hcost : B*delta <= k) : B <= 2 := by
  by_cases hb : B <= 2
  · exact hb
  · exfalso
    have h3 : 3 <= B := by omega
    have hnon : 0 <= (B-3)*(2*k-B-9) :=
      Int.mul_nonneg (by omega) (by omega)
    have heq : B*(2*k-B-6)-3*(2*k-9) = (B-3)*(2*k-B-9) := by grind
    have hprod := Int.mul_le_mul_of_nonneg_left hdefect hB0
    have hbudget := Int.mul_le_mul_of_nonneg_left hcost (show 0 <= (4:Int) by decide)
    have hmul : B*(4*delta) = 4*(B*delta) := by grind
    omega

-- In the single-value moment branch there are no good S-directions.
-- At least one good U-direction makes Q nonzero, so there are at most
-- two good empty directions. The diagonal rank bound cannot hold.
theorem rankContradiction (k B b e E cgood emptygood : Nat)
    (hk : 14 <= k) (hB : B <= 2) (he : e <= B)
    (hbudget : k+E <= b+e) (hgoodc : b <= cgood+B)
    (hempty : emptygood <= 2) (hg : 2*k <= B+cgood+emptygood)
    (hrank : cgood <= (B+2)*(B+3)) : False := by
  have hcases : B=0 \/ B=1 \/ B=2 := by omega
  rcases hcases with h | h | h <;> subst B <;> omega

#print axioms collisionBudget
#print axioms quarticContradiction
#print axioms defectFloor
#print axioms atMostTwoBad
#print axioms rankContradiction

end PaleyNext65
