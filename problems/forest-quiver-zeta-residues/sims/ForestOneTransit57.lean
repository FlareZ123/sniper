import Std

namespace ForestOneTransit57

-- All masses and charged sums are integers. The graph-to-budget and
-- rational-transfer identities are proved in the companion manuscript.
theorem lowerTieBudget (a b d S M delta P Q A B : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hs : S = a+b+d) (hm : M = 5*S) (hdel : 3*delta = 2*S)
    (hp : P < a+b) (hq : Q < a+b) (hA : a ≤ A) (hB : b ≤ B) :
    3*(P-A+Q-B+delta) < 2*M := by omega

theorem regularSecondTieBudget (a b d S M delta P Q A B gap : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) (hs : S = a+b+d) (hm : M = 5*S)
    (hdel : 3*delta = 2*S) (hp : P = a+b) (hq : Q = P+gap)
    (hg : gap ≤ S) (hA : a ≤ A) (hB : b ≤ B) :
    3*(P-A+Q-B+delta) < 2*M := by omega

theorem tiedTransitSingleton (a b d S delta D : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) (hs : S = a+b+d)
    (hdel : 3*delta = 2*S) (hD : D = a+b) :
    2*(a+delta) > D := by omega

theorem longTieFirstGap (a b d S delta D s : Int)
    (ha : a < s) (hap : 0 < a) (hd : 0 < d) (hs : S = a+b+d)
    (hdel : 3*delta = 2*S) (hD : D = a+b) (hlt : 2*s < D) :
    s < b+d ∧ s < delta := by omega

theorem exceptionalGap (a b d S delta D M Bmax : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hs : S = a+b+d) (hdel : 3*delta = 2*S)
    (hh : b+d = delta) (hD : D = a+b) (hm : M = 5*S)
    (htotal : D+Bmax+d < M) :
    D < 2*delta ∧ D+2*delta < M ∧ D+2*delta < M+b-Bmax+delta := by omega

theorem exceptionalLongBudget (a b d S delta D M P Q A B : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hs : S = a+b+d) (hdel : 3*delta = 2*S) (hh : b+d = delta)
    (hD : D = a+b) (hm : M = 5*S) (hp : P = D)
    (hq : Q = 2*D+2*delta) (hA : a ≤ A) (hB : 2*b ≤ B) :
    3*(P-A+Q-B+delta) < 2*M := by omega

theorem singletonCoarseMass (a b d S delta M : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) (hs : S = a+b+d)
    (hdel : 3*delta = 2*S) (hh : b+d = delta) (hm : M = 5*S) :
    3*b < M ∧ 3*delta < M := by omega

-- The denominator-tail bound 1/3+3*(1/6)=5/6<1 is
-- expressed at common denominator 6; u=1 is even smaller.
theorem coarseTailContradiction (D1 Dtail : Int)
    (h1 : D1 ≤ 1) (ht : Dtail ≤ 3) :
    2*D1+Dtail < 6 := by omega

#print axioms lowerTieBudget
#print axioms regularSecondTieBudget
#print axioms tiedTransitSingleton
#print axioms longTieFirstGap
#print axioms exceptionalGap
#print axioms exceptionalLongBudget
#print axioms singletonCoarseMass
#print axioms coarseTailContradiction

end ForestOneTransit57
