import Std

set_option autoImplicit false

namespace RankEight80

-- A Gram component has nullity at most one; these inequalities
-- certify enough components away from the zero-word component.
theorem componentBudget (r N D c : Nat)
    (hr : 7 <= r) (hN : 2*r <= N) (hD : D <= r+1)
    (hc : N <= D+c) : 5 <= c := by omega

theorem omissionBudget (r D : Nat) (hD : D <= r+1) :
    D-2 <= r-1 := by omega

-- Rank-seven, length 15, with no complementary pair.
theorem rankSevenNonAntipodal (N D : Nat)
    (hN : 14 <= N) (hD : D <= 9) : 3*D < 2*N := by omega

-- In the two-sided rank-eight hard case the real-binary sign span
-- has dimension at most nine (ten with an appended parity coordinate).
theorem rankEightStrict (N D : Nat)
    (hN : 16 <= N) (hD : D <= 9) : 3*D < 2*N := by omega

theorem rankEightParity (N D : Nat)
    (hN : 16 <= N) (hD : D <= 10) : 3*D < 2*N := by omega

-- The distance bound d >= max(8,n-14) excludes lengths <=16 or >=28.
theorem rankEightLength (n d : Nat)
    (hmin : 8 <= d) (hflat : n <= d+14)
    (hpos : 2*d < n) : 17 <= n ∧ n <= 27 := by omega

-- At n=27, d>=13, and the parity extension has distance at least 14.
theorem parity27 (d : Nat) (hd : 13 <= d) :
    14 <= d+d%2 := by omega

-- If four distinct projective directions of binary differences occur
-- in a 2D kernel, axes and both diagonals occur. On every coordinate
-- their values are bounded by one, so the two axes have disjoint support.
theorem fourDirectionsDisjoint (a b : Int)
    (_ha : -1 <= a ∧ a <= 1) (hb : -1 <= b ∧ b <= 1)
    (hp : -1 <= a+b ∧ a+b <= 1)
    (hm : -1 <= a-b ∧ a-b <= 1) : a = 0 ∨ b = 0 := by omega

-- A pair of independently selected 6D column coordinates loses at
-- most three binary row pairs under the two-sided hard hypotheses.
theorem projectedCount (m lost distinct : Nat)
    (hm : 17 <= m) (hl : lost <= 3) (hd : m <= distinct+lost) :
    14 <= distinct := by omega

#print axioms componentBudget
#print axioms omissionBudget
#print axioms rankSevenNonAntipodal
#print axioms rankEightStrict
#print axioms rankEightParity
#print axioms rankEightLength
#print axioms parity27
#print axioms fourDirectionsDisjoint
#print axioms projectedCount
end RankEight80
