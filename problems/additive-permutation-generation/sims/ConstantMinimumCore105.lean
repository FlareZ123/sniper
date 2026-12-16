import Lean

namespace ConstantMinimumCore105

-- All variables are integers; h=floor(d0/2), ell=ceil(d0/2).
theorem positiveGapCost (t c q d d0 h ell P e r s x p : Int)
    (ht : t >= 1) (hc : 7*c >= t+5) (hq : q=t-c) (hr : r=2*t+c)
    (hs : s=t+2*c) (hp : p >= s+1) (hx : x=p-d)
    (hd : d >= d0) (hh : h >= 0) (hde : d0=h+ell)
    (hP : 2*P <= q+h+2*ell) (he : e-1 <= P) :
    r+x-e+1 > 3*t-2*d+2 := by omega

theorem positiveGapLocation (t c q r s d d0 h ell P y z x p : Int)
    (ht : t >= 1) (hc : 7*c >= t+5) (hq : q=t-c) (hr : r=2*t+c)
    (hs : s=t+2*c) (hp : p >= s+1) (hx : x=p-d)
    (hd : d >= d0) (hh : h >= 0) (hde : d0=h+ell)
    (hP : 2*P <= q+h+2*ell) (he : z-y-1 <= P)
    (hraw : 2*r-z+1 <= 3*t-2*d+2) :
    z >= s+2*d-1 ∧ y > r-x ∧ y >= s+2*d-P-2 := by omega

theorem halfCompatibility (t c q r d d0 h ell PB PC a : Int)
    (ht : t >= 1) (hc : 7*c >= t+5) (hq : q=t-c) (hr : r=2*t+c)
    (hd : d >= d0) (hde : d0=h+ell) (hell : 2*ell <= d0+1)
    (hd0 : 2*d0 <= t+2) (ha : a <= t-d+1)
    (hPB : 2*PB <= q+h+2*ell) (hPC : 2*PC <= q+h+2*ell) :
    r+1 > PB+PC+a := by omega

theorem upperBlockTooLong (t c r H e d a u : Int)
    (hr : r=2*t+c) (hc : c >= 2) (hH : H >= 1) (hd : d >= 1)
    (ha : a <= t-d+1) (hu : u <= t-e+1) :
    r+H-e+1 > a+u := by omega

theorem highRectangleConnected (t c q r s d d0 h ell PB PC a x p : Int)
    (ht : t >= 1) (hc : 7*c >= t+5) (hq : q=t-c)
    (hr : r=2*t+c) (hs : s=t+2*c) (hp : p >= s+1) (hx : x=p-d)
    (hd : d >= d0) (hh : h>=0) (hde : d0=h+ell)
    (hPB : 2*PB <= q+h+2*ell) (hPC : PC>=0) (ha : a<=t-d+1) :
    r+x+1-t-PB+PC > 2*a+2 := by omega

theorem noPositiveTail (t c r s x p d HB HC eB eC a uB uC : Int)
    (ht : t >= 1) (hr : r=2*t+c) (hs : s=t+2*c) (hc : c >= 2)
    (hp : p>=s+1) (hx : p=x+d)
    (ha : a<=t-d+1) (hB : uB<=t-eB+1) (hC : uC<=t-eC+1)
    (hcover : (HB+HC-eB-eC-p+1)+(x+r-HB+1)+(x+r-HC+1)
        <= 2*a+uB+uC) : False := by omega

end ConstantMinimumCore105

#print axioms ConstantMinimumCore105.positiveGapCost
#print axioms ConstantMinimumCore105.positiveGapLocation
#print axioms ConstantMinimumCore105.halfCompatibility
#print axioms ConstantMinimumCore105.upperBlockTooLong
#print axioms ConstantMinimumCore105.highRectangleConnected
#print axioms ConstantMinimumCore105.noPositiveTail
