import Std

namespace ForestGrid57

-- Scalar implications of the exact 5-adic charge in the manuscript.
-- Write W for the sum of inward transit-cut spans.
theorem oneMissingMark (S W : Int) (hS : 0<S) (hW : W<S) :
    64*S+15*W < 80*S := by omega

theorem twoMissingMarks (S W : Int) (hS : 0<S) (hW : 15*W<32*S) :
    48*S+15*W < 80*S := by omega

theorem innerSpanBound (S D r W : Int)
    (hS : 0<S) (hD : D<S) (hr : r≤S) (hW : W<D+r) :
    15*W<32*S := by omega

theorem dyadicSpanBound (S D theta W : Int)
    (hS : 0<S) (hD : D<S) (hW : W<D+(D+theta)-theta) :
    15*W<32*S := by omega

theorem oppositeArmSmall (a b d S D r deltaB Q Bmin Bmax : Int)
    (hS : S=a+b+d) (hD : D=a+b) (hQ : Q=D+r)
    (hr : r≤b+d+deltaB) (hmin : b+deltaB<Bmin)
    (hcut : Bmin+Bmax≤Q) : Bmax<S := by omega

theorem commonLongTie (a b d S D theta delta : Int)
    (ha : 0<a) (hb : 0<b) (hd : 0<d)
    (hS : S=a+b+d) (hD : D=a+b) (hdel : 3*delta=2*S)
    (hTheta : 9*theta≤2*S) (hs : a<theta) :
    delta<b+d := by omega

theorem exceptionalLongCommon (a b d S D theta delta : Int)
    (ha : 0<a) (hb : 0<b) (hd : 0<d)
    (hS : S=a+b+d) (hD : D=a+b) (hdel : 3*delta=2*S)
    (hTheta : 3*theta=delta) (hA : D=theta+delta)
    (hh : D=b+d) : 2*a=theta ∧ 2*b=7*theta ∧ 2*d=theta := by omega

theorem exceptionalLongCommonNoTwo (b D theta Q B1 B2 : Int)
    (hb : 2*b=7*theta) (hD : D=4*theta) (hQ : Q=D+7*theta)
    (hB1 : b+2*theta<B1) (hB2 : B1<B2) (hcuts : B1+B2≤Q) : False := by omega

theorem dyadicRestImpossible (S D a theta R u h : Int)
    (hS : 0<S) (ha : 0<a) (haTheta : a<theta)
    (hTheta : 9*theta≤2*S) (hD : D<S) (hh : h=S-a)
    (hR : h≤R) (hu : h≤u) (hSum : R-theta+u≤D) : False := by omega

theorem specialFiveGridBudget (S a b theta D Q Bmin W : Int)
    (hS : 0<S) (hTheta : 0<theta) (ha : a=S-theta) (hb : 0<b)
    (hD : D=a+b) (hQ : Q=D+7*theta)
    (hmin : b+4*theta<Bmin) (hW : W≤Q-2*Bmin) : W<S := by omega

theorem largePrivateGap (S D a b theta delta h : Int)
    (ha : 0<a) (hb : theta<b) (hS : S=a+h)
    (hD : D=a+b) (hdel : 3*delta=2*S) (hEq : D+5*theta=delta)
    (hh : h=D+3*theta) : 2*theta<D := by omega

theorem privateEqualGap (S a b D theta delta h : Int)
    (hS : S=a+h) (hD : D=a+b) (hb : theta<b)
    (hdel : 3*delta=2*S) (hh : h=delta) (hEq : D=delta-2*theta) :
    6*theta<delta := by omega

#print axioms oneMissingMark
#print axioms twoMissingMarks
#print axioms innerSpanBound
#print axioms dyadicSpanBound
#print axioms oppositeArmSmall
#print axioms commonLongTie
#print axioms exceptionalLongCommon
#print axioms exceptionalLongCommonNoTwo
#print axioms dyadicRestImpossible
#print axioms specialFiveGridBudget
#print axioms largePrivateGap
#print axioms privateEqualGap

end ForestGrid57
