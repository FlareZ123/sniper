import Lean

namespace TwoDoubleCore105

-- Opposite half incidence bound with known unavailable gap interiors.
theorem oppositeSaving (t c r d e hD hE v ED EE a b : Int)
    (hr : r=2*t+c) (hd : 1<=d) (he : d<=e)
    (hhD : 2*hD<=d ∧ d<=2*hD+1) (hhE : 2*hE<=e ∧ e<=2*hE+1)
    (hv : e-d<=2*v ∧ 2*v<=e-d+1)
    (hED : ED=max 0 (min (d-1) (a+hE)))
    (hEE : EE=max 0 (min (e-1) (-a+hD)))
    (hcover : 2*r-hD-hE-(2*t-ED-EE)<=2*t+v) :
    e>=2*c+d-1 := by omega

theorem centralGood (t c r s D e : Int)
    (hr : r=2*t+c) (hs : s=t+2*c) (hD : D=2*c-2)
    (hc : 9*c>2*t+9) (he : e<=t-D+1) :
    r+s+1-e > 3*t+(e-D) := by omega

theorem sameSignSaving (t c r s D e k p p' : Int)
    (hr : r=2*t+c) (hs : s=t+2*c) (hD : D=2*c-2)
    (ht : t>=1) (hc : 9*c>2*t+9) (he : e<=t-D+1)
    (hk : k<=2*(e-D)) (hp : p>=s+1-k) (hp' : p'>=s+1-k) :
    p+p'-r-1>0 ∧ p>3*t-r+k := by omega

theorem sameSignContradiction (t r k p p' : Int)
    (hcover : 2*r+1-p'<=3*t+k-(p+p'-r-1))
    (hp : p>3*t-r+k) : False := by omega

theorem positiveOutsideWindow (t c r s D e k d p p0 : Int)
    (hr : r=2*t+c) (hs : s=t+2*c) (hD : D=2*c-2)
    (hc : 9*c>2*t+9) (he : e<=t-D+1) (hk : k<=2*(e-D))
    (hd : d<=D) (hp : p>=s+1-k) (hp0 : p0>=s+1) :
    p>r-p0+d := by omega

theorem noTwoPositive (t c D h ell d P q : Int)
    (ht : t>=6) (hc : 9*c>2*t+9) (hcmax : 3*c<=t)
    (hD : D=2*c-2) (hq : q=t-c)
    (hd : d<=t+1) (hh : 2*h<=d) (hell : 2*ell<=d+1)
    (hP : 2*P<=q+h) : q>=ell ∧ P<2*D := by omega

theorem noTwoNegative (t c d : Int)
    (ht : t>=1) (hc : 9*c>2*t+9) (hd : 2*d>=c+1) :
    2*(2*c+d-2)>t := by omega

theorem noMixedWithIsolatedNegative (t c d : Int)
    (ht : t>=1) (hc : 9*c>2*t+9) (hd : d>=c+1) :
    (2*c+d-2)+(2*c-2)>t := by omega

theorem atMostTwoExterior (t c D d : Int)
    (ht : t>=1) (hc : 9*c>2*t+9) (hD : D=2*c-2) (hd : d>=c+1) :
    D+3*(d-1)>t := by omega

theorem oneExteriorWhenLong (t c D d : Int)
    (ht : t>=1) (hc : 9*c>2*t+9) (hD : D=2*c-2) (hd : d>D) :
    D+2*(d-1)>t := by omega

theorem tailStarts (t c r p d : Int)
    (hr : r=2*t+c) (hpath : 2*r-p+1-2*t<=d) : r-p+1<=d-c := by omega

theorem oppositeGoodCount (t c r e good bad : Int)
    (hr : r=2*t+c) (hgood : good<=2*t-e+1)
    (hvalid : good+bad>=2*r+1-e-2*t) : bad>=2*c := by omega

theorem oneExteriorContradiction (t c D d e bad : Int)
    (hD : D=2*c-2) (hc : 9*c>2*t+9) (hd : d>=c+1)
    (he : e<=t-D+1) (hb : bad<=(e-D)+(e-d+1)) (hbad : bad>=2*c) : False := by omega

theorem twoExteriorContradiction (t c D d e bad : Int)
    (hD : D=2*c-2) (hc : 9*c>2*t+9)
    (he : e<=t-D+1) (hb : bad<=(e-D)+(e-d+1)+(d-c)) (hbad : bad>=2*c) : False := by omega

end TwoDoubleCore105

#print axioms TwoDoubleCore105.oppositeSaving
#print axioms TwoDoubleCore105.centralGood
#print axioms TwoDoubleCore105.sameSignSaving
#print axioms TwoDoubleCore105.sameSignContradiction
#print axioms TwoDoubleCore105.positiveOutsideWindow
#print axioms TwoDoubleCore105.noTwoPositive
#print axioms TwoDoubleCore105.noTwoNegative
#print axioms TwoDoubleCore105.noMixedWithIsolatedNegative
#print axioms TwoDoubleCore105.atMostTwoExterior
#print axioms TwoDoubleCore105.oneExteriorWhenLong
#print axioms TwoDoubleCore105.tailStarts
#print axioms TwoDoubleCore105.oppositeGoodCount
#print axioms TwoDoubleCore105.oneExteriorContradiction
#print axioms TwoDoubleCore105.twoExteriorContradiction
