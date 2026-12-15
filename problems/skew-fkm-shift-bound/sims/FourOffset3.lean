import Std
set_option warningAsError true
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace FourOffset3

-- Common-denominator q_j numerators for the polynomial part recurrence.
def q0 (n p : Int) : Int := 24*n^4 + 24*n^3*p + 144*n^3 + 18*n^2*p^2 + 108*n^2*p + 264*n^2 + 7*n*p^3 + 63*n*p^2 + 132*n*p + 144*n + p^4 + 14*p^3 + 49*p^2 + 36*p
def q1 (n p : Int) : Int := n*(-50*n^3 - 26*n^2*p - 300*n^2 - 8*n*p^2 - 99*n*p - 550*n - p^3 - 16*p^2 - 85*p - 300)
def q2 (n p : Int) : Int := n*(n + 1)*(35*n^2 + 9*n*p + 175*n + p^2 + 21*p + 210)
def q3 (n p : Int) : Int := n*(n + 1)*(n + 2)*(-10*n - p - 30)
def q4 (n p : Int) : Int := n*(n + 1)*(n + 2)*(n + 3)
def den (n : Int) : Int := n*(n + 1)*(n + 2)*(n + 3)*(n + 4)

theorem recurrence1 (n p : Int) :
    (n) * q0 n p + (n + p) * q1 n p + (n + 2*p) * q2 n p + (n + 3*p) * q3 n p + (n + 4*p) * q4 n p = (0) * den n := by
  simp only [q0,q1,q2,q3,q4,den]
  grind

theorem recurrence2 (n p : Int) :
    (n + 1) * q1 n p + (2*n + p + 1) * q2 n p + (3*n + 3*p + 1) * q3 n p + (4*n + 6*p + 1) * q4 n p = (-6) * den n := by
  simp only [q1,q2,q3,q4,den]
  grind

theorem recurrence3 (n p : Int) :
    (n + 2) * q2 n p + (3*n + p + 3) * q3 n p + (6*n + 4*p + 4) * q4 n p = (11) * den n := by
  simp only [q2,q3,q4,den]
  grind

theorem recurrence4 (n p : Int) :
    (n + 3) * q3 n p + (4*n + p + 6) * q4 n p = (-6) * den n := by
  simp only [q3,q4,den]
  grind

theorem recurrence5 (n p : Int) :
    (n + 4) * q4 n p = (1) * den n := by
  simp only [q4,den]
  grind

-- Twice the common denominator times P0+T/(C*mu)-1/(2*n), r=x+2,s=y+2.
def cert (x y : Nat) : Nat :=
  414720000 +
  905005440*y +
  854015328*y^2 +
  505989408*y^3 +
  223134360*y^4 +
  77016840*y^5 +
  20301264*y^6 +
  3898944*y^7 +
  518040*y^8 +
  44520*y^9 +
  2208*y^10 +
  48*y^11 +
  1404293760*x +
  2971586880*x*y +
  2735741448*x*y^2 +
  1613379200*x*y^3 +
  712768670*x*y^4 +
  241405508*x*y^5 +
  60613182*x*y^6 +
  10867500*x*y^7 +
  1338330*x*y^8 +
  106732*x*y^9 +
  4930*x*y^10 +
  100*x*y^11 +
  2086136352*x^2 +
  4274205768*x^2*y +
  3801847664*x^2*y^2 +
  2185241044*x^2*y^3 +
  937962195*x^2*y^4 +
  302588034*x^2*y^5 +
  70728243*x^2*y^6 +
  11609278*x^2*y^7 +
  1296649*x^2*y^8 +
  93342*x^2*y^9 +
  3873*x^2*y^10 +
  70*x^2*y^11 +
  1767600000*x^3 +
  3472866336*x^3*y +
  2925231508*x^3*y^2 +
  1595428214*x^3*y^3 +
  648041270*x^3*y^4 +
  195063269*x^3*y^5 +
  41740303*x^3*y^6 +
  6157988*x^3*y^7 +
  608324*x^3*y^8 +
  38125*x^3*y^9 +
  1347*x^3*y^10 +
  20*x^3*y^11 +
  947270184*x^4 +
  1766635974*x^4*y +
  1380148639*x^4*y^2 +
  696730764*x^4*y^3 +
  261905904*x^4*y^4 +
  72206475*x^4*y^5 +
  13876454*x^4*y^6 +
  1792496*x^4*y^7 +
  150420*x^4*y^8 +
  7697*x^4*y^9 +
  207*x^4*y^10 +
  2*x^4*y^11 +
  337622928*x^5 +
  592360056*x^5*y +
  420324594*x^5*y^2 +
  191580143*x^5*y^3 +
  65140051*x^5*y^4 +
  16104728*x^5*y^5 +
  2710628*x^5*y^6 +
  295042*x^5*y^7 +
  19684*x^5*y^8 +
  727*x^5*y^9 +
  11*x^5*y^10 +
  81751752*x^6 +
  133929030*x^6*y +
  84397981*x^6*y^2 +
  33787085*x^6*y^3 +
  10105892*x^6*y^4 +
  2177222*x^6*y^5 +
  309556*x^6*y^6 +
  26758*x^6*y^7 +
  1259*x^6*y^8 +
  25*x^6*y^9 +
  13431312*x^7 +
  20419392*x^7*y +
  11130672*x^7*y^2 +
  3789668*x^7*y^3 +
  960248*x^7*y^4 +
  172294*x^7*y^5 +
  19498*x^7*y^6 +
  1206*x^7*y^7 +
  30*x^7*y^8 +
  1458936*x^8 +
  2047458*x^8*y +
  932057*x^8*y^2 +
  260230*x^8*y^3 +
  53020*x^8*y^4 +
  7284*x^8*y^5 +
  579*x^8*y^6 +
  20*x^8*y^7 +
  98352*x^9 +
  126648*x^9*y +
  45314*x^9*y^2 +
  10039*x^9*y^3 +
  1553*x^9*y^4 +
  137*x^9*y^5 +
  5*x^9*y^6 +
  3576*x^10 +
  4170*x^10*y +
  987*x^10*y^2 +
  173*x^10*y^3 +
  21*x^10*y^4 +
  x^10*y^5 +
  48*x^11 +
  48*x^11*y

def pos (x y : Nat) : Nat :=
  let r := x+2; let s := y+2; let n0 := x+y+4; let p := r*s
  let rm := x+1; let sm := y+1; let nm := x+y+3
  let r1 := x+3; let r2 := x+4; let r3 := x+5; let r4 := x+6
  let s1 := y+3; let s2 := y+4; let s3 := y+5; let s4 := y+6
  let n1 := x+y+5; let n2 := x+y+6; let n3 := x+y+7; let n4 := x+y+8
  let D0 := r*r*s*s+7*r*r*s+18*r*r+r*s*s+11*r*s+54*r+36
  let q0 := 24*n0^4+24*n0^3*p+144*n0^3+18*n0*n0*p*p+108*n0*n0*p+264*n0*n0+7*n0*p^3+63*n0*p*p+132*n0*p+144*n0+p^4+14*p^3+49*p*p+36*p
  2*r*r1*r2*s1*s2*s3*s4*n0*n1*n2*n3*n4*rm*sm*nm +
  2*24*r1*r2*r3*r4*n0*n1*n2*n3*n4*rm*sm*nm +
  2*D0*r4*s4*n0*n1*n2*n3*n4*rm*sm*nm +
  2*r1*r2*r3*p*p*(x+y+2)*r1*r2*r3*r4*s1*s2*s3*s4

def neg (x y : Nat) : Nat :=
  let r := x+2; let s := y+2; let n0 := x+y+4; let p := r*s
  let rm := x+1; let sm := y+1; let nm := x+y+3
  let r1 := x+3; let r2 := x+4; let r3 := x+5; let r4 := x+6
  let s1 := y+3; let s2 := y+4; let s3 := y+5; let s4 := y+6
  let n1 := x+y+5; let n2 := x+y+6; let n3 := x+y+7; let n4 := x+y+8
  let D0 := r*r*s*s+7*r*r*s+18*r*r+r*s*s+11*r*s+54*r+36
  let q0 := 24*n0^4+24*n0^3*p+144*n0^3+18*n0*n0*p*p+108*n0*n0*p+264*n0*n0+7*n0*p^3+63*n0*p*p+132*n0*p+144*n0+p^4+14*p^3+49*p*p+36*p
  2*q0*r1*r2*r3*r4*s4*rm*sm*nm +
  1*1*r1*r2*r3*r4*s1*s2*s3*s4*n1*n2*n3*n4*rm*sm*nm

theorem marginIdentity (x y : Nat) : pos x y = neg x y + cert x y := by
  unfold pos neg cert
  grind

theorem marginNonneg (x y : Nat) : neg x y ≤ pos x y := by
  rw [marginIdentity]
  omega

-- Universal quotient identity for the continuous four-negative/one-positive main word.
theorem mainQuotient (t k d : Int) :
  t^4*(t+k+d)=(t+k)*(t^4+d*t^3-d*k*t^2+d*k^2*t-d*k^3)+d*k^4 := by grind

-- The degree-six (1,1) patch uses two full words, not rescaling.
theorem patch11 (t : Int) :
  t^2*(170+285*t+185*t^2+51*t^3+5*t^4)+24*t =
  4*t^2*(t+1)*(t+2)*(t+3)*(t+4)+t*(t+1)^2*(t+2)*(t+3)*(t+4) := by grind

theorem exception51 : (((9360) + (-10080) : Int)*(-96)) = 24*(2880) := by decide

theorem exception52 : (((118560) + (-20160) + (-107520) : Int)*(288)) = 24*(-109440) := by decide

theorem exception53 : (((650160) + (-30240) + (-322560) + (-362880) : Int)*(-576)) = 24*(1572480) := by decide

theorem exception54 : (((2410560) + (-40320) + (-645120) + (-1451520) + (-645120) : Int)*(576)) = 24*(-8916480) := by decide
#print axioms recurrence1
#print axioms recurrence2
#print axioms recurrence3
#print axioms recurrence4
#print axioms recurrence5
#print axioms marginIdentity
#print axioms marginNonneg
#print axioms mainQuotient
#print axioms patch11
#print axioms exception51
#print axioms exception52
#print axioms exception53
#print axioms exception54
end FourOffset3
