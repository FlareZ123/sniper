import Std
namespace PureFourthResidue17

def p4 (d u w t v U : Int) : Int :=
  -U*d-U+5*d^4*t+3*d^4*u-8*d^4*w-4*d^4+50*d^3*t+21*d^3*u-72*d^3*w-34*d^3
  +175*d^2*t+42*d^2*u-2*d^2*v-208*d^2*w-98*d^2+250*d*t+54*d*u-8*d*v-192*d*w-104*d+120*t+120*u

def p3 (d u w v : Int) : Int :=
  -6*d^3*u+4*d^3*w+4*d^3-30*d^2*u-d^2*v+24*d^2*w+18*d^2
    -30*d*u+44*d*w+38*d+24*w+24

def p2 (d u : Int) : Int := (d+2)*(4*d-3*u*(d+1))+(d-1)*(d-4)

def qH3 (d u w t : Int) : Int := -(d+2)*(5*d^3*t+18*d^3*u-16*d^3*w-16*d^3
  +40*d^2*t+39*d^2*u-84*d^2*w-32*d^2+95*d*t-30*d*u-104*d*w-16*d+60*t-51*u+12*w)

theorem fourthNumerator (d u w t v U : Int) :
  p4 d u w t v U = -(qH3 d u w t+(d+1)*(d-5)*(v*d-12-6*u-p2 d u)
    +(d^3+3*d^2*u-11*d^2+21*d*u-25*d+36*u-13)*(d-4)
    -(2*d-1)*(U+p3 d u w v)-(3*d^2-7*d-13)*(v*d-12-6*u)+3*d*U) := by
  unfold p4 p3 p2 qH3
  grind

theorem atZero (u w t v U : Int) : p4 0 u w t v U = -U+120*t+120*u := by unfold p4; grind
theorem atMinusOne (u w t v U : Int) : p4 (-1) u w t v U = 6*(15*u+v+8*w+6) := by unfold p4; grind
theorem atMinusTwo (u w t v U : Int) : p4 (-2) u w t v U = U+60*u+8*v+24 := by unfold p4; grind
theorem atMinusThree (u w t v U : Int) : p4 (-3) u w t v U = 2*(U+6*u+3*v+12) := by unfold p4; grind
theorem thirdAtMinusThree (u w v : Int) : p3 (-3) u w v = -9*(2*u+v+4) := by unfold p3; grind

-- The degree-three product used in the fourth-gate reconstruction.
theorem productExpansion (d : Int) : (d+1)*(d+2)*(d+3)=d^3+6*d^2+11*d+6 := by grind

-- Exact quotient for the modulus d. Coefficients u0,u1,U0,U1,U2
-- here have already been multiplied by K.
theorem fourthQuotientD (d K V J t n T L0 L1 L2 u0 u1 U0 U1 U2 : Int)
    (hV : K*V=L0+L1*d+L2*d^2+J*(d+1)*(d+2)*(d+3))
    (ht : 120*K*t=n*d+T-6*J)
    (hT : T=5*U0-120*u0-L0) :
    K*V+120*K*t+120*(u0+u1*d)-5*(U0+U1*d+U2*d^2)=
      d*(L1+L2*d+J*(d^2+6*d+11)+120*u1-5*U1-5*U2*d+n) := by
  grind

-- The two n4=0 candidate options fail already modulo 144 at d=120 mod144.
theorem zeroBranch1 (d : Int) (hd : d%144=120) :
    (519840+48249*d+8406*d^2)%144=72 := by
  have h : d=144*(d/144)+120 := by omega
  have hp : 519840+48249*d+8406*d^2=144*(1210464*(d/144)^2+2065689*(d/144)+884417)+72 := by
    grind
  rw [hp]; omega

theorem zeroBranch2 (d : Int) (hd : d%144=120) :
    (519840+23625*d+198*d^2)%144=72 := by
  have h : d=144*(d/144)+120 := by omega
  have hp : 519840+23625*d+198*d^2=144*(28512*(d/144)^2+71145*(d/144)+43097)+72 := by
    grind
  rw [hp]; omega

end PureFourthResidue17
#print axioms PureFourthResidue17.fourthNumerator
#print axioms PureFourthResidue17.atZero
#print axioms PureFourthResidue17.atMinusOne
#print axioms PureFourthResidue17.atMinusTwo
#print axioms PureFourthResidue17.atMinusThree
#print axioms PureFourthResidue17.thirdAtMinusThree
#print axioms PureFourthResidue17.productExpansion
#print axioms PureFourthResidue17.fourthQuotientD
#print axioms PureFourthResidue17.zeroBranch1
#print axioms PureFourthResidue17.zeroBranch2
