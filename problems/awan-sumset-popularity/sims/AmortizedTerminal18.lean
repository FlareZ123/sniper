import Std

namespace AmortizedTerminal18

-- Common-denominator scaled exponents. The homogeneous inequalities extend
-- to rational exponents by clearing denominators and to real ones by continuity.

theorem noAxis (e l k b : Int) (hl : 0 <= l)
    (hk : 3*k+2*l=4*e) (hb : b<=k) :
    3*l+21*b<=28*e := by omega

theorem singleFar (e l k j : Int) (hl : l<=2*e)
    (hk : 3*k+2*l=4*e) (hj : j<=k+2*l) :
    2*l+j<=8*e := by omega

theorem singleNear (e l k j : Int) (hl : l<=2*e)
    (hk : 3*k+2*l=4*e) (hj : 2*j<=k+2*l) :
    2*l+2*j<=8*e := by omega

theorem mixedFarJ (e l k j b : Int) (hl : 0<=l)
    (hk : 3*k+2*l=4*e) (hj : j<=k+2*l) (hb : b<=k) :
    36*l+18*j+111*b<=172*e := by omega

theorem mixedFarB (e l k j b : Int) (hl : 0<=l)
    (hk : 3*k+2*l=4*e) (hj : j<=b) (hb : b<=k) :
    36*l+54*j+75*b<=172*e := by omega

theorem mixedNearJ (e l k j b : Int) (hl : 0<=l)
    (hk : 3*k+2*l=4*e) (hj : 2*j<=k+2*l) (hb : b<=k) :
    36*l+36*j+111*b<=172*e := by omega

theorem mixedNearB (e l k j b : Int) (hk : 3*k+2*l=4*e)
    (hj : 2*j<=k+2*l) (hjb : j<=b) (hb : b<=k) :
    2*l+8*j+10*b<=19*e := by
  by_cases h : 2*l<=k <;> omega

theorem goodFarFirst (e l x g : Int) (hg : 0<=g)
    (hk : 3*g+2*l<=4*e) (hx : g<=e-2*x) :
    14*x+18*g+36*l<=79*e := by omega

theorem goodFarSecond (e l x g : Int) (hg : 0<=g)
    (hl : l<=2*e) (hx : 3*g<=3*e-2*x-l) :
    14*x+18*g+36*l<=79*e := by omega

theorem goodMixedFar (e l x g : Int) (hx : 2*x<=3*e)
    (hk : 3*g+2*l<=4*e) (hg : 3*g<=3*e-2*x) :
    14*x+60*g+30*l<=81*e := by omega

theorem goodMixedNear (e l x g : Int) (hx : 0<=x)
    (hk : 3*g+2*l<=4*e) (hg : 3*g<=3*e-2*x) :
    14*x+54*g+18*l<=63*e := by omega

theorem finalBalance : (190 : Int)*9 = 190*9 ∧
    2*190*9 + 86*9 <= 5*190*9/2 - 9*9 ∧
    7*190*6 + 4*81*9 <= 10*190*6 - 24*9 := by decide

#print axioms noAxis
#print axioms singleFar
#print axioms singleNear
#print axioms mixedFarJ
#print axioms mixedFarB
#print axioms mixedNearJ
#print axioms mixedNearB
#print axioms goodFarFirst
#print axioms goodFarSecond
#print axioms goodMixedFar
#print axioms goodMixedNear
#print axioms finalBalance

end AmortizedTerminal18
