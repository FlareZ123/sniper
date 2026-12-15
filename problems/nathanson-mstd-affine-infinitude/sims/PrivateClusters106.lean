import Std

namespace PrivateClusters106

-- Two selected private unit-triple rows joined by a shared degree-two
-- column: the two private outputs and this column already exhaust norm 3.
theorem adjacentUnit (x y : Int) (hx : x ≠ 0) (hy : y ≠ 0)
    (h : Int.natAbs x + Int.natAbs y + Int.natAbs (x+y) ≤ 3) :
    Int.natAbs x = 1 ∧ Int.natAbs y = 1 ∧ x+y=0 := by omega

-- Opposite relative edge signs in a double connection give an exact
-- two-edge lower bound.  Include the private output of the first row.
theorem doubleConnection (x y : Int) (hx : x ≠ 0) (hy : y ≠ 0)
    (h : Int.natAbs x + Int.natAbs (x+y) + Int.natAbs (x-y) ≤ 3) :
    Int.natAbs x = 1 ∧ Int.natAbs y = 1 ∧ (x+y=0 ∨ x-y=0) := by omega

-- At a private pair's flip row, only one norm unit remains after the
-- two private outputs.  A selected nonprivate triple having another
-- degree-two private neighbor forces matching unit coefficients.
theorem pairWithOtherNeighbor (x y : Int) (_hx : x=-1 ∨ x=1) (hy : y≠0)
    (h : Int.natAbs (x+y) + Int.natAbs y ≤ 1) :
    x+y=0 ∧ Int.natAbs y=1 := by omega

-- Two pair-end incidences to the same selected nonprivate row.
theorem twoPairEnds (x z y : Int) (hx : x=-1 ∨ x=1)
    (hz : z=-1 ∨ z=1)
    (h : Int.natAbs (x+y) + Int.natAbs (z+y) ≤ 1) :
    x=z ∧ x+y=0 ∧ Int.natAbs y=1 := by omega

-- At a three-singleton neighborhood, a two-selected-private flip
-- has only the displayed three nonzero basis coefficients.
theorem twoSelected (a b c : Int) (ha : a=-1)
    (hb : b=-1 ∨ b=1) (hc : c=-1 ∨ c=1) (hs : a+b+c=1) :
    b=1 ∧ c=1 := by omega

-- Third private of a pair flip cannot be a doubled row if all three
-- private slots and three boundary incidences are used.  Clear the
-- denominator 2: the boundary magnitudes at a doubled row are 4 or 1,
-- whereas a unit row gives 2.
theorem doubledMagnitude (n : Nat) (h : n=1 ∨ n=4) : n≠2 := by omega

-- Heavy-column charges are in half units.  Degree j>=3 gives allowance
-- 3*(j-2), apart from the mixed degree-three exceptional pattern.
theorem heavyPure (j w : Nat) (hj : 3≤j) (hw : w≤j) :
    w≤3*(j-2) := by omega
theorem heavyMixed (j w : Nat) (hj : 4≤j) (hw : w≤2*(j-1)) :
    w≤3*(j-2) := by omega

-- Replacing a nonprivate row by a good row with q private columns:
-- q private columns are lost and at most degTwoAbsent are created.
-- An optimal minimum-private basis requires q≤degTwoAbsent.
theorem exchange (p pnew q degTwoAbsent : Nat)
    (h : pnew+q=p+degTwoAbsent) (hmin : p≤pnew) : q≤degTwoAbsent := by omega

-- The one-exception local charge argument: pair ends weight 2,
-- singleton ends weight 1; each saturated mixed degree-three column
-- exceeds its normal allowance by only 1, and its distinct exceptional
-- nonprivate triple has zero normal charge.
theorem chargeBudget (p3 sp u3 u2 E sat heavy degTwo : Nat)
    (hSum : 2*p3=heavy+degTwo)
    (hHeavy : heavy≤3*E+sat)
    (hDegTwo : degTwo+2*sat≤2*u3+4*u2+sp) :
    2*p3≤3*E+2*u3+4*u2+sp := by omega

-- Combine the new private-end charge inequality with the previously
-- established clean-port bound p<=8s+24E, and the rank/incidence laws.
theorem chargeRank (m h d p3 sp u3 u2 E : Nat)
    (hrank : h+d≤m)
    (hrows : h=p3+sp+u3+u2)
    (hinc : 3*h+(p3+sp)=2*m+(sp+u2)+E)
    (hcharge : 2*p3≤3*E+2*u3+4*u2+sp)
    (hports : p3+sp≤8*(sp+u2)+24*E) : 325*d≤139*m := by omega

-- The first unexcluded transverse dimension in the old finite census
-- is now excluded analytically from the strict 2m<5d improvement range.
theorem excludeSix (m : Nat) (h : 325*6≤139*m) : 5*6≤2*m := by omega

end PrivateClusters106
#print axioms PrivateClusters106.adjacentUnit
#print axioms PrivateClusters106.doubleConnection
#print axioms PrivateClusters106.pairWithOtherNeighbor
#print axioms PrivateClusters106.twoPairEnds
#print axioms PrivateClusters106.twoSelected
#print axioms PrivateClusters106.doubledMagnitude
#print axioms PrivateClusters106.heavyPure
#print axioms PrivateClusters106.heavyMixed
#print axioms PrivateClusters106.exchange
#print axioms PrivateClusters106.chargeBudget
#print axioms PrivateClusters106.chargeRank
#print axioms PrivateClusters106.excludeSix
