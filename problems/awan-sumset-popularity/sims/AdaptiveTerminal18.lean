import Std

namespace AdaptiveTerminal18

-- All exponents are represented on a common integer scale.
-- e=1/14, T=5/2-e=17/7.  g is the logarithmic terminal threshold.
theorem farLow (e l k : Int) (hl : l<=2*e)
    (hk : 3*k+2*l=4*e) : k+l<=2*e := by omega

theorem farIntermediate1 (e l x g : Int) (hg : 0<=g)
    (hk : 3*g+2*l<=4*e) (hx : g<=e-2*x) :
    2*(x+g+l)<=5*e := by omega

theorem farIntermediate2 (e l x g : Int) (hg : 0<=g)
    (hl : l<=2*e) (hx : 3*g<=3*e-2*x-l) :
    2*(x+g+l)<=5*e := by omega

-- V>=h^(3/4), G/h^T <= h^e L^(-1/2):
theorem badSingleFar (e l g j : Int) (hl : l<=2*e)
    (hg : 2*g+l<=2*e) (hj : j<=g+2*l) :
    l+j<=6*e := by omega

theorem badSingleNear (e l g j : Int) (hl : l<=2*e)
    (hg : 2*g+l<=2*e) (hj : 2*j<=g+2*l) :
    2*l+j<=6*e := by omega

theorem badMixedFarJ (e l g j b : Int) (hl : l<=g)
    (hg : 2*g+l<=2*e) (hj : j<=g+2*l) (hb : b<=g) :
    8*l+6*j+25*b<=34*e := by omega

theorem badMixedNearJ (e l g j b : Int) (hl : l<=g)
    (hg : 2*g+l<=2*e) (hj : 2*j<=g+2*l) (hb : b<=g) :
    8*l+12*j+25*b<=34*e := by omega

theorem badMixedFarB (e l g j b : Int) (hl : 0<=l)
    (hg : 2*g+l<=2*e) (hj : j<=b) (hb : b<=g) :
    16*l+16*j+19*b<=35*e := by omega

theorem badMixedNearB (e l g j b : Int) (hl : 0<=l)
    (hg : 2*g+l<=2*e) (hj : j<=b) (hb : b<=g) :
    16*l+24*j+19*b<=43*e := by omega

theorem badMixedShort (e l g b : Int) (hl : 0<=l)
    (hg : 2*g+l<=2*e) (hb : b<=g) : l+3*b<=3*e := by omega

-- V=h^(3/4+x), G/h^T<=h^(e-2x):
theorem badFirstMixedFarJ (e l x g : Int) (hx : 0<=x)
    (hl : l<=g) (hg : g<=e-2*x) :
    12*x+43*g+32*l<=75*e := by omega

theorem badFirstMixedNearJ (e l x g : Int) (hx : 0<=x)
    (hl : l<=g) (hg : g<=e-2*x) :
    12*x+37*g+20*l<=57*e := by omega

-- Good-point enumeration in the intermediate V range.
theorem goodNoAxis (e x g : Int) (hx : 0<=x)
    (hg : 3*g<=3*e-2*x) : 7*x+21*g<=21*e := by omega

theorem goodNear (e l x g : Int) (hl : l<=2*e)
    (hx : 2*x<=3*e) (hg : 3*g<=3*e-2*x) :
    42*x+24*g+48*l<=159*e := by omega

theorem goodTwoAxis1 (e l x g : Int) (hg : 0<=g)
    (hk : 3*g+2*l<=4*e) (hx : g<=e-2*x) :
    14*x+10*g+20*l<=47*e := by omega

theorem goodTwoAxis2 (e l x g : Int) (hg : 0<=g)
    (hl : l<=2*e) (hx : 3*g<=3*e-2*x-l) :
    14*x+10*g+20*l<=47*e := by omega

theorem goodMixedNearJ (e l x g : Int) (hl : l<=g) (hx : 0<=x)
    (hg : 3*g<=3*e-2*x) :
    14*x+35*g+20*l<=55*e := by omega

theorem goodMixedNearB (e x g : Int) (hx : 0<=x)
    (hg : 3*g<=3*e-2*x) : 56*x+169*g<=169*e := by omega

-- Worst all-point mask count for V<=h^(3/4).
theorem lowMixedNearB (e l k : Int) (hl : 0<=l)
    (hk : 3*k+2*l=4*e) : 3*169*k<=676*e := by omega

-- For the double wedge the bad-parameter grid estimate loses at most A1^2
-- relative to the desired V^2 factor; 4 log A1<=log V suffices.
theorem irreducibleSlack (v a k d : Int) (hd : 0<=d)
    (hv : 70*v>=48*d) (ha : a<=k) (hk : 42*k<=4*d) :
    4*a<=v := by omega

-- Exact rational comparisons at e=1/14.
theorem finalBalance : (2:Int)*14+6=34 ∧
    7*14*18+4*169 < 34*72 ∧
    7*14*6+4*55 < 34*24 ∧
    3*14+25 < 34*2 ∧
    12*7 < 17*5 ∧ 3*14+4*3 < 4*14 := by decide

#print axioms farLow
#print axioms farIntermediate1
#print axioms farIntermediate2
#print axioms badSingleFar
#print axioms badSingleNear
#print axioms badMixedFarJ
#print axioms badMixedNearJ
#print axioms badMixedFarB
#print axioms badMixedNearB
#print axioms badMixedShort
#print axioms badFirstMixedFarJ
#print axioms badFirstMixedNearJ
#print axioms goodNoAxis
#print axioms goodNear
#print axioms goodTwoAxis1
#print axioms goodTwoAxis2
#print axioms goodMixedNearJ
#print axioms goodMixedNearB
#print axioms lowMixedNearB
#print axioms irreducibleSlack
#print axioms finalBalance

end AdaptiveTerminal18
