import Std

set_option warningAsError true

namespace PaleyNearfull65

-- At u=d-1 the excess collisions E and allowed pairs a share one unit.
theorem oneUnitBudget (u d W E a : Nat)
    (hd : d = u+1) (hW : W <= d) (h : E+a+u = W) :
    E+a <= 1 := by omega

-- Even u=2k>=12, at least five occupied U-directions are minimal.
theorem fiveGoodRadials (k b e E W : Nat)
    (hk : 6 <= k) (he : e <= k) (hW : W = b+e)
    (hE : E <= 1) (hlower : 2*k <= W) : 5 <= b-E := by omega

-- Once the quartic moment excludes all minimal S-directions,
-- the only arithmetic alternatives are the all-minimal case or one bad S-line.
theorem twoResiduals (u b e E a W : Nat)
    (hb : b <= u) (he : e <= E) (hW : W = b+e)
    (hbudget : E+a+u = W) (hcap : W <= u+1) :
    b = u /\ a = 0 /\
      ((E = 0 /\ e = 0 /\ W = u) \/
       (E = 1 /\ e = 1 /\ W = u+1)) := by omega

-- In a minimal profile, all fibers have sizes one or two.
-- These equalities force exactly two singleton fibers for an occupied direction.
theorem minimalSingles (k W n1 n2 : Nat)
    (hsize : n1+2*n2 = 2*k) (hcount : n1+n2 = k+W) :
    n1 = 2*W := by omega

-- A nonminimal occupied direction at excess one either has k doubles
-- or has one triple and three singletons (the latter clause below).
theorem oneTripleSingles (k n1 n2 : Nat)
    (hsize : n1+2*n2+3 = 2*k) (hcount : n1+n2+1 = k+1) :
    n1 = 3 := by omega

-- This arithmetic identity holds in every commutative ring;
-- here the explicit integer instance checks the polynomial expansion.
theorem quarticProduct (x y : Int) :
    (-(x^2+y^2))^2 + -(x^4+y^4) = 2*x^2*y^2 := by grind

-- Enough good directions for the first five even-moment polynomial identities.
theorem degreeBudget (u j : Nat) (hu : 12 <= u) (hj : j <= 5) :
    2*j < u := by omega

-- The allowed-difference connected component from U and -U exceeds
-- the degree of the monic half-root polynomial.
theorem componentTooLarge (u d : Nat) (hu : 2 <= u) (hd : d = u+1) :
    d < 2*u := by omega

#print axioms oneUnitBudget
#print axioms fiveGoodRadials
#print axioms twoResiduals
#print axioms minimalSingles
#print axioms oneTripleSingles
#print axioms quarticProduct
#print axioms degreeBudget
#print axioms componentTooLarge

end PaleyNearfull65
