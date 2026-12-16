import Std

namespace BiroMixedPowers49

-- All variables in these lemmas are exact integers, not real approximations.
theorem band (e w : Int) (_hw : 0 < w)
    (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2) :
    90 < w ∧ w+2 < e ∧ e < 3*w ∧ e+1 < 2*e-w ∧
    2*w < 2*e-w ∧ 14 < 9*e-4*w+1 := by omega

theorem coefficientRanges (e w h t i : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hh : h = 2*e-w) (_ht : t = 9*e-4*w)
    (_hi : 0 <= i) (_hi' : i < e) :
    t+1 < 5*h+i ∧ 5*h+i < 2*t ∧
    t+1 < 6*h+i ∧ 6*h+i < 2*t ∧
    t+1 < 9*h+i ∧ 9*h+i < 3*t ∧
    t+1 < 5*h+3*e ∧ 5*h+3*e < 2*t := by omega

theorem highPowerRanges (e w h t i : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hh : h = 2*e-w) (_ht : t = 9*e-4*w)
    (_hi : 0 <= i) (_hi' : i < w) :
    2*t+2 < 11*h+i ∧ 11*h+i < 3*t ∧
    2*t+2 < 14*h+i ∧ 14*h+i < 4*t := by omega

theorem linearRanges (e w h t P i : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hh : h = 2*e-w) (_ht : t = 9*e-4*w)
    (_hp : (e <= 2*w ∧ P = e-w) ∨ (2*w <= e ∧ P = w))
    (_hi : 0 <= i) (_hi' : i < P) :
    t+1 < 5*h+3*e-7*i ∧ 5*h+3*e-7*i < 2*t ∧
    14*P <= t := by omega

theorem highDegreeRanges (e w j a b d : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hj : 0 <= j) (_ha : 0 <= a) (_hb : 0 <= b)
    (_ha' : 2*a = e+w-3*j) (_hb' : 2*b = e+w-j)
    (_hd : 0 <= d) (_hd' : d <= w+2) :
    a < e ∧ b < e ∧ b=a+j ∧ 5*d < 9*e-4*w+1 ∧
    9*a < 2*(9*e-4*w+1) ∧ 6*a < 9*e-4*w+1 ∧
    5*b < 9*e-4*w+1 ∧ d < e := by omega

theorem highExceptionalDegree (e w j a b d p : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hj : 0 <= j) (_ha' : 2*a = e+w-3*j) (_hb' : 2*b = e+w-j)
    (_hp : 9*e-4*w+1 <= p) (_hgap : 9*a-5*d=p) : b+d < e := by omega

theorem highFactorContradiction (e w j a b d r : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e)
    (_ha' : 2*a = e+w-3*j) (_hb' : 2*b = e+w-j)
    (_ha : a=5*r) (_hb : b=6*r) (_hd : d=9*r) (_hd' : d <= w+2) : False := by omega

theorem highResidual (e w P j a d ell : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hp : (e <= 2*w ∧ P=e-w) ∨ (2*w <= e ∧ P=w))
    (_hj : 0 <= j) (_ha : 2*a=e+w-3*j) (_hd : d <= w+2)
    (_hres : e <= a+d) (_hl : 0 <= ell) (_hl' : 2*ell=3*w-e-j) :
    3*j <= 3*w-e+4 ∧ j+ell < P ∧ ell < w ∧ 11*j < 9*e-4*w+1 := by omega

theorem highTail (e w j a ell d : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2) (_he' : 2*w <= e)
    (_hj : 0 <= j) (_ha : 2*a=e+w-3*j) (_hl : 2*ell=3*w-e-j)
    (_hd : d=11*j) (_hd' : d <= ell) :
    23*j <= 3*w-e ∧ 9*j < w ∧ 4*j+a-w < w ∧ a<2*w ∧
    (j=0 → w+2<a) := by omega

theorem lowRanges (e w k q P D d eps : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hk : 0 <= k) (_hk' : 3*k <= 2*e+w) (_hq : 2*q=2*e+w-3*k)
    (_hp : (e <= 2*w ∧ P=e-w) ∨ (2*w <= e ∧ P=w))
    (_hD : D=2*w-e+3) (_hd : 0 <= d) (_hd' : d <= w+2)
    (_hep : 0 <= eps) (_hep' : eps <= 1) :
    0 < 4*e+w-5*k+4*eps ∧ 1 <= D ∧ D<w ∧ 14*D<9*e-4*w+1 ∧
    k+D-w<P ∧ d+D-w<P ∧ 0<P ∧ 2<P := by omega

theorem lowRationalPrecision (e w k q P D d : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hk : 0 <= k) (_hk' : 3*k <= 2*e+w) (_hq : 2*q=2*e+w-3*k)
    (_hp : (e <= 2*w ∧ P=e-w) ∨ (2*w <= e ∧ P=w))
    (_hD : D=2*w-e+3) (_hd : 0 <= d) (_hd' : d <= w+2) (_hr : P <= q+D) :
    k+d+3*D-2*w < P := by omega

theorem lowRationalDegree (e w k D d : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hk : 0 <= k) (_hk' : 3*k <= 2*e+w) (_hD : D=2*w-e+3)
    (_hd : 0 <= d) (_hd' : d <= w+2) :
    7*(k+D-w)+2*D < 9*e-4*w+1 ∧
    7*(d+D-w) < 9*e-4*w+1 ∧
    k+d < 9*e-4*w+1 ∧ 2*(k+2*D) < 9*e-4*w+1 ∧
    2*d < 9*e-4*w+1 ∧ 9*D < 9*e-4*w+1 := by omega

theorem lowTailDegrees (e w k P D r : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hk : 0 <= k) (_hk' : 3*k <= 2*e+w)
    (_hp : (e <= 2*w ∧ P=e-w) ∨ (2*w <= e ∧ P=w))
    (_hD : D=2*w-e+3) (_hr : 0 <= r) (_hr' : 14*r <= D) :
    5*r<w ∧ 9*r<w ∧ 4*r+k-w<P ∧ 2<P ∧ w+2<e := by omega

theorem shortLowContradiction (e w k q : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_he' : 2*w <= e)
    (_hq : 2*q=2*e+w-3*k) (_hq' : q=0) (_hk : k <= w+2) : False := by omega

theorem lowZero (e w m rho eps : Int)
    (_hw : 0 < w) (_he : 9*w+100 < 5*e) (_hu : e <= 2*w+2)
    (_hep : 0 <= eps) (_hep' : eps <= 1)
    (_hm : m=e-w-eps) (_hr : 2*rho=2*e-w) :
    0 < m ∧ 0 <= rho-m ∧ rho-m<m := by omega

theorem exactTailCases (e w k l b s : Int)
    (_hw : 90<w) (_he : e=2*w+s) (_hs : 0<=s) (_hs' : s<=2)
    (_hk : k=w+l) (_hl : 0<=l) (_hl' : l<=2)
    (_hb : 2*b=8*e-3*w-k) (_hdeg : 2*l=s) :
    s=0 ∧ l=0 ∧ k=w ∧ 4*(2*e-w)+w+l<9*e-4*w := by omega

theorem ratio (e w t d : Int) (_ht : t=9*e-4*w) (_hd : d=7*e-3*w)
    (_he : 5*e<=9*w+100) : 48*t-100<=61*d := by omega

end BiroMixedPowers49

#print axioms BiroMixedPowers49.band
#print axioms BiroMixedPowers49.coefficientRanges
#print axioms BiroMixedPowers49.highPowerRanges
#print axioms BiroMixedPowers49.linearRanges
#print axioms BiroMixedPowers49.highDegreeRanges
#print axioms BiroMixedPowers49.highExceptionalDegree
#print axioms BiroMixedPowers49.highFactorContradiction
#print axioms BiroMixedPowers49.highResidual
#print axioms BiroMixedPowers49.highTail
#print axioms BiroMixedPowers49.lowRanges
#print axioms BiroMixedPowers49.lowRationalPrecision
#print axioms BiroMixedPowers49.lowRationalDegree
#print axioms BiroMixedPowers49.lowTailDegrees
#print axioms BiroMixedPowers49.shortLowContradiction
#print axioms BiroMixedPowers49.lowZero
#print axioms BiroMixedPowers49.exactTailCases
#print axioms BiroMixedPowers49.ratio
