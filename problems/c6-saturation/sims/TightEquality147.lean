import Std

set_option autoImplicit false

namespace TightEquality147

-- The graph decomposition and actual path obstructions are analytic.
theorem globalEquality (f rho ej em eBad rBad : Int)
    (neg : rho + ej + em <= f) (pay : f <= eBad + rBad)
    (he : eBad <= ej) (hr : rBad <= rho) (hm : 0 <= em) :
    em = 0 ∧ eBad = ej ∧ rBad = rho ∧ f = eBad + rBad := by
  omega

theorem rankDecomposition (rho internal incidence other : Int)
    (h : rho = internal + incidence + other) (he : rho = internal)
    (hi : 0 <= incidence) (ho : 0 <= other) :
    incidence = 0 ∧ other = 0 := by
  omega

theorem localEquality (b r h w s g q : Int)
    (he : b = r + h + w + s) (hq : q = h - b + g) :
    g = r + w + s + q := by
  omega

theorem noFarZeroCost (b w r h : Int) (hb : 1 <= b)
    (hw : 0 <= w) (hr : r = 0) (_hh : h = 0)
    (he : b + 2*r - 2 + w = 0) :
    (b = 1 ∧ w = 1) ∨ (b = 2 ∧ w = 0) := by
  omega

theorem zeroSingleton (k p : Int) (hk : 2 <= k)
    (hp : 0 <= p ∧ p <= k) (h2 : k = 2 → p = 0)
    (hw : 2*(k-1)-p = 1) : k = 3 ∧ p = 3 := by
  omega

theorem tightOneGroup (r w q : Int)
    (hr : 0 <= r) (hw : 0 <= w) (hq : 0 <= q)
    (he : r+w+q = 1) (forest : w = 0 → q = 0) :
    (r = 1 ∧ w = 0 ∧ q = 0) ∨ (r = 0 ∧ w = 1 ∧ q = 0) := by
  omega

theorem tightTwoGroups (r w q : Int)
    (hr : r = 1) (hw : 0 <= w) (hq : 0 <= q)
    (he : r+w+q = 2) (forest : w = 0 → q = 0) :
    w = 1 ∧ q = 0 := by
  omega

theorem oneSlackInCharges (t p : Int)
    (_ht : 0 <= t) (hp : 0 <= p ∧ p <= 2)
    (hw : 2*t-p = 1) : t = 1 ∧ p = 1 := by
  omega

theorem fullyChargedDouble (k p : Int) (hk : 2 <= k)
    (hp : p <= k) (hw : 2*(k-1)-p = 0) : k = 2 ∧ p = 2 := by
  omega

theorem noThreeChargedPieces (p1 p2 p3 pRest : Int)
    (h1 : 1 <= p1) (h2 : 1 <= p2) (h3 : 1 <= p3)
    (hR : 0 <= pRest) : ¬ (p1+p2+p3+pRest <= 2) := by
  omega

theorem twoChargedPieceSplit (p1 p2 : Int)
    (h1 : 1 <= p1) (h2 : 1 <= p2) (h : p1+p2 <= 2) :
    p1 = 1 ∧ p2 = 1 := by
  omega

end TightEquality147

#print axioms TightEquality147.globalEquality
#print axioms TightEquality147.rankDecomposition
#print axioms TightEquality147.localEquality
#print axioms TightEquality147.noFarZeroCost
#print axioms TightEquality147.zeroSingleton
#print axioms TightEquality147.tightOneGroup
#print axioms TightEquality147.tightTwoGroups
#print axioms TightEquality147.oneSlackInCharges
#print axioms TightEquality147.fullyChargedDouble
#print axioms TightEquality147.noThreeChargedPieces
#print axioms TightEquality147.twoChargedPieceSplit
