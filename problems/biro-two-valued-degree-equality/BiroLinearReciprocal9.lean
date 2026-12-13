import Std

namespace BiroLinearReciprocal9

theorem strongerThreshold (e w : Int) (hw : 0 < w)
    (h : 19*e > 45*w+73 ∨ 4*e > 9*w+10) : 2*w+2 < e := by omega

theorem units (e w h t i : Int) (hw : 0 < w) (he : 2*w+2 < e)
    (hh : h=2*e-w) (ht : t=4*h+e) (hi : 0 ≤ i) (hie : i < e) :
    t+1 < 5*h+i ∧ 5*h+i < 2*t ∧ t+1 < 6*h+i ∧ 6*h+i < 2*t ∧
    t+1 < 9*h+i ∧ 9*h+i < 3*t ∧ t+1 < 5*h+3*e ∧ 5*h+3*e < 2*t := by omega

theorem lowContradiction (e w k eps m s dw : Int) (hw : 0 < w)
    (he : 2*w+2 < e) (hk : 3*k ≤ 2*e+w) (heps : 0 ≤ eps) (heps1 : eps ≤ 1)
    (hs : 2*(s-m)=4*e+w-5*k+4*eps) (hdw : dw=w+2*eps) :
    m < s ∧ dw < e-w ∧ 0 < e-w ∧ e-w < e := by omega

theorem highDegrees (e w k qa qr d9 : Int) (hw : 0 < w)
    (he : 2*w+2 < e) (hk : e ≤ k) (ha : 0 ≤ qa) (_hr : 0 ≤ qr)
    (hqa : 2*qa=4*e+w-3*k) (hqr : 2*qr=2*e+w-k)
    (hd : 0 ≤ d9) (hd1 : d9 ≤ w+2) :
    qa < e ∧ qr < e ∧ 9*qa < 9*e-4*w+1 ∧ 9*qr < 9*e-4*w+1 ∧
    5*d9 < 9*e-4*w+1 ∧ 6*d9 < 9*e-4*w+1 := by omega

theorem properPrecision (e w j qa d9 : Int) (_hw : 0 < w)
    (he : 4*e > 9*w+10) (_hj : 0 ≤ j) (hqa : 2*qa=e+w-3*j)
    (hbad : e ≤ qa+d9) (hd : 0 ≤ d9) (hd1 : d9 ≤ w+2) :
    j+d9 < e-w ∧ 9*j < 9*e-4*w+1 := by omega

theorem fullPrecision (e w j qa d9 : Int) (hw : 0 < w)
    (he : 19*e > 45*w+73) (_hj : 0 ≤ j) (hqa : 2*qa=e+w-3*j)
    (hbad : e ≤ qa+d9) (hd : 0 ≤ d9) (hd1 : d9 ≤ w+2) :
    j+d9 < e-w ∧ 7*(j+d9) < 4*e-w-1 ∧ 9*j < 9*e-4*w+1 := by omega

theorem linearDiagonal (e w t i : Int) (hw : 0 < w)
    (_he : 2*w+2 < e) (ht : t=9*e-4*w) (hi : 0 ≤ i) (hi1 : i < e-w) :
    0 < 13*e-5*w-7*i ∧ 13*e-5*w-7*i < 2*t := by omega

theorem fullDiagonal (e w t i : Int) (ht : t=9*e-4*w)
    (hi : 7*i < 4*e-w-1) : t+1 < 13*e-5*w-7*i := by omega

theorem commonPowerContradiction (e w j qa qr d9 r : Int) (hw : 0 < w)
    (he : 2*w+2 < e) (hqa : 2*qa=e+w-3*j) (hqr : 2*qr=e+w-j)
    (hd1 : d9 ≤ w+2) (ha : qa=5*r) (hr : qr=6*r) (hd : d9=9*r) : False := by omega

theorem ratios (e w t d : Int) (ht : t=9*e-4*w) (hd : d=7*e-3*w) :
    (19*e ≤ 45*w+73 → 258*t-73 ≤ 329*d) ∧
    (4*e ≤ 9*w+10 → 51*t-10 ≤ 65*d) := by omega

end BiroLinearReciprocal9
#print axioms BiroLinearReciprocal9.strongerThreshold
#print axioms BiroLinearReciprocal9.units
#print axioms BiroLinearReciprocal9.lowContradiction
#print axioms BiroLinearReciprocal9.highDegrees
#print axioms BiroLinearReciprocal9.properPrecision
#print axioms BiroLinearReciprocal9.fullPrecision
#print axioms BiroLinearReciprocal9.linearDiagonal
#print axioms BiroLinearReciprocal9.fullDiagonal
#print axioms BiroLinearReciprocal9.commonPowerContradiction
#print axioms BiroLinearReciprocal9.ratios
