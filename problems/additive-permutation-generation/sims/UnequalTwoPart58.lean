import Std

namespace UnequalTwoPart58

-- The first coordinate is the more-deleted part, the third part is full.
theorem sameSideCommon (r s t d x y : Int)
    (hr : s+t <= r) (hst : t < s) (ht : 0 <= t)
    (hd : 0 <= d ∧ d <= r)
    (hx : x <= r-d) (hy : y <= r-d)
    (hx0 : 0 <= 2*x+d) (hy0 : 0 <= 2*y+d) :
    2*t < 2*r+1-d-max 0 (max (-x-d) (-y-d))-max 0 (max x y) := by omega

theorem nearestOppositeCommon (r s t d x y : Int)
    (hr : s+t <= r) (hst : t < s) (ht : 0 <= t)
    (hd : 0 <= d ∧ d <= r) (hx : -r <= x)
    (hy : y <= r-d) (hx0 : 2*x+d <= 0) (hy0 : 0 <= 2*y+d)
    (hgap : y-x <= 2*s+1)
    (hno : 2*r+1-d-max 0 (-x-d)-max 0 y <= 2*t) :
    r=s+t ∧ y-x=2*s+1 ∧ x <= -d ∧ 0 <= y := by omega

theorem unitAnchor (r s t : Int) (hr : s+t <= r) (ht : 1 <= t) :
    t < 2*r-2*s := by omega

theorem shortAnchorCount (r s t d : Int) (hr : s+t <= r)
    (ht : 1 <= t) (hd : 1 <= d ∧ d <= t) :
    t < 2*r+1-d-2*s := by omega

theorem oppositeHalfCount (r s t d m : Int) (hr : s+t <= r)
    (ht : 1 <= t) (hd : 1 <= d ∧ d <= t) (hm : 2*m <= d) :
    s < r-m := by omega

theorem finalOppositeHalfOdd (r s t d m : Int) (hr : s+t <= r)
    (ht : 1 <= t) (hd : d=t+1) (hm : d=2*m+1) :
    s < r-m := by omega

theorem finalOppositeHalfEven (r s t d m : Int) (hr : s+t <= r)
    (ht : 1 <= t) (hd : d=t+1) (hm : d=2*m) :
    s < r-m+1 := by omega

theorem anchorInLessDeleted (r s t d : Int) (hr : s+t <= r)
    (hst : t < s) (ht : 1 <= t) (hd : d <= t+1) :
    3*t < 2*r+1-d := by omega

theorem finalGoodNeighbor (r s t : Int) (hr : s+t <= r) (hst : t < s) :
    0 < r+1-2*t-1 := by omega

theorem finalAStarts (r s t d : Int) (hr : s+t <= r)
    (ht : 1 <= t) (hd : d=t+1) :
    0 < 2*r+1-d-2*s := by omega

-- If the bad B-gap has no raw A-neighbor, every A-start of the
-- positive sign lies past the compatibility cutoff. Every opposite
-- full C-start then has its third B-label strictly below that gap.
theorem belowBadGap (r d x y z : Int) (hcut : r < x+y+d)
    (hz : -r <= z) : -x-z-d < y := by omega

theorem originalOppositeBridge (r s t x y : Int) (hr : s+t <= r)
    (hst : t < s) (ht : 1 <= t) (hx : x <= 0) (hy : 0 <= y)
    (hgap : y-x <= s+1) :
    2*t < 2*r+1-(y-x) := by omega

theorem originalSameBridge (r s t : Int) (hr : s+t <= r) (hst : t < s) :
    2*t < r+1 := by omega

theorem isolatedEndpointBudget (s t r : Int) (hr : r=s+t-1) :
    r+1=s+t := by omega

end UnequalTwoPart58

#print axioms UnequalTwoPart58.sameSideCommon
#print axioms UnequalTwoPart58.nearestOppositeCommon
#print axioms UnequalTwoPart58.unitAnchor
#print axioms UnequalTwoPart58.shortAnchorCount
#print axioms UnequalTwoPart58.oppositeHalfCount
#print axioms UnequalTwoPart58.finalOppositeHalfOdd
#print axioms UnequalTwoPart58.finalOppositeHalfEven
#print axioms UnequalTwoPart58.anchorInLessDeleted
#print axioms UnequalTwoPart58.finalGoodNeighbor
#print axioms UnequalTwoPart58.finalAStarts
#print axioms UnequalTwoPart58.belowBadGap
#print axioms UnequalTwoPart58.originalOppositeBridge
#print axioms UnequalTwoPart58.originalSameBridge
#print axioms UnequalTwoPart58.isolatedEndpointBudget

namespace UnequalTwoPart58

-- General asymmetric version: s,t,u are the ordered hole budgets.
theorem generalSameSign (r t u d x y : Int)
    (hr : 2*(t+u) <= r) (hd : 0 <= d ∧ d <= r)
    (hx : x <= r-d) (hy : y <= r-d)
    (hx0 : 0 <= 2*x+d) (hy0 : 0 <= 2*y+d) :
    2*(t+u) < 2*r+1-d-max 0 (max (-x-d) (-y-d))-max 0 (max x y) := by omega

theorem generalNearestOpposite (r s t u d x y : Int)
    (hr : s+t+u <= r) (hr2 : 2*(t+u) <= r)
    (hd : 0 <= d ∧ d <= r) (hx : -r <= x) (hy : y <= r-d)
    (hg : y-x <= 2*s+1)
    (hno : 2*r+1-d-max 0 (-x-d)-max 0 y <= 2*(t+u)) :
    r=s+t+u ∧ y-x=2*s+1 ∧ x <= -d ∧ 0 <= y := by omega

theorem noLargeHalf (r s t u d P N : Int)
    (hr : s+t+u <= r) (hu : 1 <= u) (hd : d <= t+1)
    (hsize : 2*r+1-d-2*s <= P+N) (hp : P <= t) (hn : N <= t) :
    u < P ∧ u < N := by omega

theorem generalOppositeHalf (r s u d m M : Int)
    (hr : s+2*u+M <= r) (hceil : d <= 2*m ∧ 2*m <= d+1)
    (hd : d <= 2*M) : s < r-m+1-2*u := by omega

theorem dominantBudget (s t u M : Int)
    (hs : t+u <= s) (ht : 2*u+1 <= t)
    (hm : t+1 <= 2*M ∧ 2*M <= t+2) :
    2*(t+u) <= s+t+u ∧ s+2*u+M <= s+t+u := by omega

theorem generalAnchor (r s t u d : Int)
    (hr : s+t+u <= r) (hst : t <= s) (hu : 1 <= u) (hut : u <= t)
    (hd : d <= t+1) : 3*t < 2*r+1-d := by omega

theorem generalOriginalBridge (r s t u x y : Int)
    (hr : s+t+u <= r) (hst : t <= s) (hu : 1 <= u) (hut : u <= t)
    (hgap : y-x <= s+1) : 2*t+u < 2*r+1-(y-x) := by omega

end UnequalTwoPart58

#print axioms UnequalTwoPart58.generalSameSign
#print axioms UnequalTwoPart58.generalNearestOpposite
#print axioms UnequalTwoPart58.noLargeHalf
#print axioms UnequalTwoPart58.generalOppositeHalf
#print axioms UnequalTwoPart58.dominantBudget
#print axioms UnequalTwoPart58.generalAnchor
#print axioms UnequalTwoPart58.generalOriginalBridge
