import Std
namespace QRacahDegree19
set_option maxHeartbeats 10000000
set_option maxRecDepth 10000

def q : Rat := 1/2
def a : Rat := 16
def b : Rat := 1/1024
def c : Rat := 3/4
def d : Rat := 1/2
def B : Rat := 3/64

def E (y : Rat) := 1/y+B*y-1-B
def A (y : Rat) := (1-a*y)*(1-b*y)*(1-c*y)*(1-B*y)/((1-B*y^2)*(1-B*q*y^2))
def C (y : Rat) := d*(1-B*y/a)*(1-B*y/b)*(1-B*y/c)*(1-y)/((1-B*y^2/q)*(1-B*y^2))
def h (y : Rat) := -A y-C y
def R (y : Rat) := A y*C (q*y)+C y*A (y/q)+(h y)^2+13/6*h y
def D (z : Rat) := 9*(4096*z^2+8576*z+3289)*(4096*z^2+8576*z+3625)/134217728
def I (z : Rat) := 315*(47336914944*z^3-1242828537856*z^2-32256873920*z-15745018575)/137438953472

theorem parameters : 0<q ∧ q<1 ∧ a=1/q^4 ∧ 0<a*b ∧ a*b<d ∧ d<1 ∧ q*d<c ∧ c<1 ∧ B=a*b*c/d/q ∧ B<q^3 := by
  unfold q a b c d B; grind

theorem zeroConstant : (1+d)^2+2*d-13/6*(1+d)=0 := by unfold d; grind

def eta (y : Rat) := 1/y+d*y-1-d
def etaPrev (y : Rat) := 1/y+(d/q)*y-1-d/q
def X (x : Rat) := x^2+13/6*x
theorem permittedX (y : Rat) (hy : y≠0) :
  X (eta y)-X (eta (y/q))=(eta y-eta (y/q))*(3/2*etaPrev y+13/6) := by
  unfold X eta etaPrev q d; grind

theorem numeratorLeadingNonzero : (315:Rat)*47336914944/137438953472 ≠ 0 := by grind

-- Ground rational subexpressions, independently kernel checked.
theorem Am1 : A (2 : Rat) = ((15841 : Rat) / 832) := by unfold A a b c B q; grind
theorem Cm1 : C (2 : Rat) = ((67697 : Rat) / 832) := by unfold C a b c d B q; grind
theorem A0 : A (1 : Rat) = ((-3069 : Rat) / 800) := by unfold A a b c B q; grind
theorem C0 : C (1 : Rat) = (0 : Rat) := by unfold C a b c d B q; grind
theorem A1 : A ((1 : Rat) / 2) = ((-389375 : Rat) / 89584) := by unfold A a b c B q; grind
theorem C1 : C ((1 : Rat) / 2) = ((-12679 : Rat) / 2200) := by unfold C a b c d B q; grind
theorem A2 : A ((1 : Rat) / 4) = ((-8081073 : Rat) / 3340712) := by unfold A a b c B q; grind
theorem C2 : C ((1 : Rat) / 4) = ((-8509347 : Rat) / 2078756) := by unfold C a b c d B q; grind
theorem A3 : A ((1 : Rat) / 8) = ((-120907351 : Rat) / 134070308) := by unfold A a b c B q; grind
theorem C3 : C ((1 : Rat) / 8) = ((-7280021 : Rat) / 3348074) := by unfold C a b c d B q; grind
theorem A4 : A ((1 : Rat) / 16) = (0 : Rat) := by unfold A a b c B q; grind
theorem C4 : C ((1 : Rat) / 16) = ((-7650 : Rat) / 8189) := by unfold C a b c d B q; grind
theorem A5 : A ((1 : Rat) / 32) = ((8376064375 : Rat) / 17178689554) := by unfold A a b c B q; grind
theorem C5 : C ((1 : Rat) / 32) = ((-15841 : Rat) / 65533) := by unfold C a b c d B q; grind
theorem E0 : E (1 : Rat) = (0 : Rat) := by unfold E B; grind
theorem I0 : I (0 : Rat) = ((-4959680851125 : Rat) / 137438953472) := by unfold I; grind
theorem D0 : D (0 : Rat) = ((107303625 : Rat) / 134217728) := by unfold D; grind
theorem R0 : R (1 : Rat) = ((46221 : Rat) / 1024) := by
  unfold R h
  have hq : q * (1 : Rat) = ((1 : Rat) / 2) := by unfold q; grind
  have hq2 : (1 : Rat) / q = (2 : Rat) := by unfold q; grind
  rw [hq, hq2, A0, C1, C0, Am1]
  grind
theorem E1 : E ((1 : Rat) / 2) = ((125 : Rat) / 128) := by unfold E B; grind
theorem I1 : I ((125 : Rat) / 128) = ((-748700562180375 : Rat) / 274877906944) := by unfold I; grind
theorem D1 : D ((125 : Rat) / 128) = ((35663657625 : Rat) / 2147483648) := by unfold D; grind
theorem R1 : R ((1 : Rat) / 2) = ((10910026407 : Rat) / 66520192) := by
  unfold R h
  have hq : q * ((1 : Rat) / 2) = ((1 : Rat) / 4) := by unfold q; grind
  have hq2 : ((1 : Rat) / 2) / q = (1 : Rat) := by unfold q; grind
  rw [hq, hq2, A1, C2, C1, A0]
  grind
theorem E2 : E ((1 : Rat) / 4) = ((759 : Rat) / 256) := by unfold E B; grind
theorem I2 : I ((759 : Rat) / 256) = ((-12351184366942575 : Rat) / 549755813888) := by unfold I; grind
theorem D2 : D ((759 : Rat) / 256) = ((9700985823705 : Rat) / 34359738368) := by unfold D; grind
theorem R2 : R ((1 : Rat) / 4) = ((1084864678695 : Rat) / 13633357328) := by
  unfold R h
  have hq : q * ((1 : Rat) / 4) = ((1 : Rat) / 8) := by unfold q; grind
  have hq2 : ((1 : Rat) / 4) / q = ((1 : Rat) / 2) := by unfold q; grind
  rw [hq, hq2, A2, C3, C2, A1]
  grind
theorem E3 : E ((1 : Rat) / 8) = ((3563 : Rat) / 512) := by unfold E B; grind
theorem I3 : I ((3563 : Rat) / 512) = ((-224151133412037825 : Rat) / 2199023255552) := by unfold I; grind
theorem D3 : D ((3563 : Rat) / 512) = ((2520767815843545 : Rat) / 549755813888) := by unfold D; grind
theorem R3 : R ((1 : Rat) / 8) = ((304080110985 : Rat) / 13678545284) := by
  unfold R h
  have hq : q * ((1 : Rat) / 8) = ((1 : Rat) / 16) := by unfold q; grind
  have hq2 : ((1 : Rat) / 8) / q = ((1 : Rat) / 4) := by unfold q; grind
  rw [hq, hq2, A3, C4, C3, A2]
  grind
theorem E4 : E ((1 : Rat) / 16) = ((15315 : Rat) / 1024) := by unfold E B; grind
theorem I4 : I ((15315 : Rat) / 1024) = ((-4843902405934580625 : Rat) / 17592186044416) := by unfold I; grind
theorem D4 : D ((15315 : Rat) / 1024) = ((647717076846637785 : Rat) / 8796093022208) := by unfold D; grind
theorem R4 : R ((1 : Rat) / 16) = ((250658625 : Rat) / 67035154) := by
  unfold R h
  have hq : q * ((1 : Rat) / 16) = ((1 : Rat) / 32) := by unfold q; grind
  have hq2 : ((1 : Rat) / 16) / q = ((1 : Rat) / 8) := by unfold q; grind
  rw [hq, hq2, A4, C5, C4, A3]
  grind
theorem finiteIdentity :
  I (E (1 : Rat)) = -D (E (1 : Rat)) * R (1 : Rat) ∧
  I (E ((1 : Rat) / 2)) = -D (E ((1 : Rat) / 2)) * R ((1 : Rat) / 2) ∧
  I (E ((1 : Rat) / 4)) = -D (E ((1 : Rat) / 4)) * R ((1 : Rat) / 4) ∧
  I (E ((1 : Rat) / 8)) = -D (E ((1 : Rat) / 8)) * R ((1 : Rat) / 8) ∧
  I (E ((1 : Rat) / 16)) = -D (E ((1 : Rat) / 16)) * R ((1 : Rat) / 16) := by
  constructor
  · rw [E0, I0, D0, R0]; grind
  constructor
  · rw [E1, I1, D1, R1]; grind
  constructor
  · rw [E2, I2, D2, R2]; grind
  constructor
  · rw [E3, I3, D3, R3]; grind
  rw [E4, I4, D4, R4]; grind

theorem denominator (z : Rat) :
  D z = (1/2*((9/2)*B-(z+1+B)^2))*(9/4*((25/4)*B-(z+1+B)^2)) := by unfold D B; grind

theorem gaps : E 1=0 ∧ E 1<E (1/2) ∧ E (1/2)<E (1/4) ∧ E (1/4)<E (1/8) ∧ E (1/8)<E (1/16) := by
  unfold E B; grind

theorem boundary : C 1=0 ∧ A (1/16)=0 := by unfold C A a b c d B q; grind

-- Any polynomial of degree at most four agreeing on the whole finite
-- spectrum has zero quartic coefficient. This checks uniqueness directly.
def poly4 (c0 c1 c2 c3 c4 z : Rat) : Rat := c0+c1*z+c2*z^2+c3*z^3+c4*z^4
theorem noQuartic (c0 c1 c2 c3 c4 : Rat)
    (h0 : poly4 c0 c1 c2 c3 c4 (E 1) = I (E 1))
    (h1 : poly4 c0 c1 c2 c3 c4 (E (1/2)) = I (E (1/2)))
    (h2 : poly4 c0 c1 c2 c3 c4 (E (1/4)) = I (E (1/4)))
    (h3 : poly4 c0 c1 c2 c3 c4 (E (1/8)) = I (E (1/8)))
    (h4 : poly4 c0 c1 c2 c3 c4 (E (1/16)) = I (E (1/16))) : c4 = 0 := by
  rw [E0, I0] at h0
  rw [E1, I1] at h1
  rw [E2, I2] at h2
  rw [E3, I3] at h3
  rw [E4, I4] at h4
  unfold poly4 at h0 h1 h2 h3 h4
  grind

#print axioms noQuartic
#print axioms parameters
#print axioms zeroConstant
#print axioms permittedX
#print axioms numeratorLeadingNonzero
#print axioms finiteIdentity
#print axioms denominator
#print axioms gaps
#print axioms boundary
end QRacahDegree19
