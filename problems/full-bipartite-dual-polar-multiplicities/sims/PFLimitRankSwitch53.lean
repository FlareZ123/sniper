import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace PFLimitRankSwitch53

def coeff (q E : Rat) (N : Nat) : Array Rat := Id.run do
  let mut c : Array Rat := #[1]
  for j in [1:N+1] do
    let prev2 := if j >= 2 then c[j-2]! else 0
    let qterm := if j <= 3 then q^(3-j) else 1/q^(j-3)
    c := c.push (((E-1)*q*c[j-1]! + E*qterm*prev2)/(q^j-1))
  return c

def edge (q E : Rat) (N : Nat) : Rat := Id.run do
  let c := coeff q E N
  let mut h : Array Rat := #[1]
  for j in [1:N+1] do
    let mut t : Rat := 0
    for i in [1:j+1] do
      t := t + (-1 : Rat)^(i-1)*c[i]!*h[j-i]!
    h := h.push t
  return h[N]!

theorem lower_order_thresholds : edge 3 4 16 < 0 ∧ edge (7/2) (18/5) 16 < 0 := by decide +kernel

def r : Rat := 2/7
def a : Rat := 5/7
def aa : Rat := 3/4
def t0 : Rat := 4/147
def b : Rat := 71/100
def sig : Rat := 119/200
def zz : Rat := 1/25
def hh : Rat := 9/10
def jj : Rat := 7/50
def st : Rat := 29/50
def mu0 : Rat := 41/100

def xLower (x : Rat) : Rat :=
  let t := r^2*((1-x)^2+zz)
  let B := t/(x+1/4)
  let C := t/(x+1/4)^2
  (1-B-C)/(2-C)

def den16 (mu : Rat) : Rat := (15-mu)^3-5*15

theorem localization_budgets :
    (1/2 : Rat)*10/(9^2*(1/2)^2)<1/4 ∧
    (1/3 : Rat)*5/(4^2*(2/3)^2)<1/4 ∧
    r*4/(3^2*a^2)<1/4 ∧
    (3/4 : Rat)^2<(4/5)^2*(1-10/225) ∧
    (2/3 : Rat)^2<(7/10)^2*(1-10/225) ∧
    (9/20 : Rat)/(1-9/20)+(1/2)/(1-1/4)<3/2 ∧
    64/den16 (3/2)<7/81 ∧
    (63/2)/den16 (3/2)<5/338 ∧
    ((1+r)/2)^2<(2/3 : Rat)^2*(1-10/225) := by decide +kernel

theorem root_budgets :
    (9/10 : Rat)^2*(10/225)/(1-10/225)<zz ∧
    xLower (29/80)>11/25 ∧ xLower (11/25)>23/50 ∧
    (27/50 : Rat)^2+zz<1/3 ∧ (1/3 : Rat)<st^2 ∧
    1-t0*(1+r)/b^3>hh ∧ t0*(1+r)/b^4<jj := by decide +kernel

def ca : Rat := 2/125
def cq : Rat := 43/200
def alA : Rat := 18/35
def alQ : Rat := 38/35
def xa : Rat := 37/1000
def za : Rat := 205/1000
def xq : Rat := 75/1000
def zq : Rat := 228/1000

def Bp (al cp : Rat) : Rat := al*t0/b+t0*cp/b^2
def Cp (al cp : Rat) : Rat := al*t0/b^2+2*t0*cp/b^3
def fp (al cp : Rat) : Rat := 6/35+(27/50)*Bp al cp+zz*Cp al cp
def gp (al cp : Rat) : Rat := Bp al cp+(27/50)*Cp al cp
def Xp (al cp : Rat) : Rat := gp al cp/(2*hh)+fp al cp*jj/(2*hh^2)
def Zp (al cp : Rat) : Rat := fp al cp/hh+zz*gp al cp*jj/hh^2

theorem root_derivative_budgets :
    st*(9/35)*(r^2+r^3)<ca ∧
    r^2/a^2+st*(r^2*(29/35)+r^3*(39/35))<cq ∧
    Xp alA ca < xa ∧ Zp alA ca < za ∧
    Xp alQ cq < xq ∧ Zp alQ cq < zq := by decide +kernel

def row : Rat := 1+r+st*r^2
def K : Rat := aa*t0*row/b^2
def Jnorm : Rat := r^2*(1+aa*st)
def Jtrace : Rat := r^2/a+2*st*r^2
def JA : Rat := 2*st*r^2*(9/35)
def JQ : Rat := r^2*(1/a^2-1)+2*aa*st*r*(r/a^2-r+(1/2)*r^2/a)
def sigmaP (xp zp ap : Rat) : Rat :=
  (aa*xp+ap*(27/50))/sig+(aa^2*zp+2*aa*ap*zz)/(2*sig^2)
def WP (xp zp cp : Rat) : Rat := 2*(xp+cp)/b^3+zp/b^4
def KP (xp zp cp al ap : Rat) : Rat :=
  K*(al+ap/a)+aa*t0*row*WP xp zp cp+aa*t0*cp/b^2
def CSP (xp zp cp al ap jp : Rat) : Rat :=
  (jp+KP xp zp cp al ap)/sig+sigmaP xp zp ap*(Jtrace+K)/sig

theorem deflation_budgets :
    r+aa*st*(1+r)<1+aa*st ∧
    (Jnorm+K)/sig<29/100 ∧
    sigmaP xa za 0<21/100 ∧ sigmaP xq zq (r^2)<9/25 ∧
    CSP xa za ca alA 0 JA<1/4 ∧ CSP xq zq cq alQ (r^2) JQ<7/10 := by decide +kernel

def w0 : Rat := (8/5)*r^2/sig
def w1 : Rat := (41/20)*r^3/sig
def wsum : Rat := w1/a
def bs : Rat := 29/100
def cmin : Rat := 97/100

theorem smaller_factor_budgets :
    w0/(1-w0)+wsum/(1-w1)<mu0 ∧
    w0/(1-w0)^2+wsum/(1-w1)^2<1/2 ∧
    w0+wsum<1/3 ∧ w0<11/50 ∧ w1<w0 ∧
    9*(2/3)*20/(a^2*den16 mu0)<2/25 ∧
    (50/49 : Rat)*(90/89)<21/20 := by decide +kernel

theorem tangent_budgets :
    1-10/(15^2 : Rat)>cmin^2 ∧
    1/(1-bs)^2+(1/10000)/(1-bs)+64*(9/20 : Rat)^15<21/10 ∧
    (21/10 : Rat)*(22/7)/((99/100)-26*(22/7)^2/15^3)<15/2 ∧
    (99/100 : Rat)-4*(9/20)^15-4*(9/20)^16>49/50 ∧
    (21/20 : Rat)*(1/(1-bs)+17*(15/2)/15^2)<21/10 ∧
    20/a^2+(5/2)*15<5*16 ∧
    (5 : Rat)*16*(15/2)/15^2<27/10 ∧
    2/(a^2*(cmin-bs))<29/5 ∧
    (r^2/a^2)*(1/3)/(cmin-r*(11/50))+2*r^2/a<3/10 ∧
    (2/25 : Rat)*(101/100+(106/10)/4)<1 ∧
    (2/25 : Rat)*(66/100+(106/10)*(7/10))<1 := by decide +kernel

#print axioms lower_order_thresholds
#print axioms localization_budgets
#print axioms root_budgets
#print axioms root_derivative_budgets
#print axioms deflation_budgets
#print axioms smaller_factor_budgets
#print axioms tangent_budgets
end PFLimitRankSwitch53
