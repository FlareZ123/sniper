import Std

namespace WedgeTerminal18

-- All variables are common-denominator scaled exponents.
theorem badNoAxis (e l k b : Int) (hl : 0<=l)
    (hk : 3*k+2*l=4*e) (hb : b<=k) : 6*b<=8*e := by omega
theorem badMixedFarJ (e l k j b : Int) (hl : 0<=l)
    (hk : 3*k+2*l=4*e) (hj : j<=k+2*l) (hb : b<=k) :
    l+j+5*b<=8*e := by omega
theorem badMixedFarB (e l k j b : Int) (hl : 0<=l)
    (hk : 3*k+2*l=4*e) (hj : j<=b) (hb : b<=k) :
    l+3*j+3*b<=8*e := by omega
theorem badMixedNearJ (e l k j b : Int) (hl : 0<=l)
    (hk : 3*k+2*l=4*e) (hj : 2*j<=k+2*l) (hb : b<=k) :
    l+2*j+5*b<=8*e := by omega
theorem badMixedNearB (e l k j b : Int) (hk : 3*k+2*l=4*e)
    (hj : 2*j<=k+2*l) (hjb : j<=b) (hb : b<=k) :
    2*l+8*j+6*b<=15*e := by
  by_cases h : 2*l<=k <;> omega
theorem goodFarFirst (e l x g : Int) (hg : 0<=g)
    (hk : 3*g+2*l<=4*e) (hx : g<=e-2*x) :
    14*x+16*g+32*l<=71*e := by omega
theorem goodFarSecond (e l x g : Int) (hg : 0<=g)
    (hl : l<=2*e) (hx : 3*g<=3*e-2*x-l) :
    14*x+16*g+32*l<=71*e := by omega
theorem goodMixedFar (e l x g : Int) (hl : l<=g)
    (hk : 3*g+2*l<=4*e) (hg : 3*g<=3*e-2*x) :
    70*x+240*g+150*l<=333*e := by
  by_cases h : 10*x<=3*e <;> omega
theorem goodMixedNear (e l x g : Int) (hx : 2*x<=3*e)
    (hk : 3*g+2*l<=4*e) (hg : 3*g<=3*e-2*x) :
    14*x+42*g+18*l<=57*e := by omega
theorem badIrreducibleSlack (v a k d : Int) (hd : 0<=d) (hv : 45*v>=31*d)
    (ha : a<=k) (hk : 27*k<=2*d) : 4*a<=v := by omega

-- At e=1/18, 2+8e=22/9. All good bounds are strictly smaller.
theorem finalBalance : (2 : Int)*18+8=44 ∧
    7*18*3+4*32<44*12 ∧ 7*18*3+2*71<44*12 ∧
    7*18*5+2*111<44*20 := by decide

#print axioms badNoAxis
#print axioms badMixedFarJ
#print axioms badMixedFarB
#print axioms badMixedNearJ
#print axioms badMixedNearB
#print axioms goodFarFirst
#print axioms goodFarSecond
#print axioms goodMixedFar
#print axioms goodMixedNear
#print axioms badIrreducibleSlack
#print axioms finalBalance

end WedgeTerminal18
