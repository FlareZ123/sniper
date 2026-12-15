import Std

namespace Cap8Highcut57

-- The graph packing reduces to this integer arithmetic; graph reductions
-- and the exact finite-profile Python replays are not formalized here.
theorem packing (n l b e p d delta r : Int)
    (hp : p = l+b+e-1) (hb : b <= l-2)
    (hsmall : n >= 8*l-delta+b+e+d)
    (hlarge : n >= 8*l-delta+b+e+3*d-4*p)
    (hdefect : 21*e+6*delta <= 21*r) :
    13*(p+d) <= 6*n-69+21*r := by
  by_cases hd : d <= 2*p <;> omega

theorem genuinePacking (n l b e p d delta : Int)
    (hp : p = l+b+e-1) (hb : b <= l-2)
    (hsmall : n >= 8*l-delta+b+e+d)
    (hlarge : n >= 8*l-delta+b+e+3*d-4*p) :
    13*(p+d) <= 6*n-69+21*e+6*delta := by
  by_cases hd : d <= 2*p <;> omega

def A : Rat := 1674427/8769900
def M : Rat := -4172173/26309700
def R : Rat := A-4*M
def tau : Rat := 2/9
def d1 : Rat := 1/360
def lam : Rat := 1/640
def d7 : Rat := 7/576
def p0 : Rat := (31/35)^7
def p4 : Rat := (559/630)^7
def h8 : Rat := (d1-lam)*(5/2)+4*lam

def gap8 : Rat := 3*A-(1-3*tau)-(1/5+(p0+3*(p4-p0)/4+6/13)/20)+(1-tau)*h8-d7*(1-4*tau)

def ell (b : Rat) : Rat := (b+6)/(8*b-1)
def leaf4 : Rat := ((4/3)*(1-ell 4))^3
def leaf6 : Rat := ((6/5)*(1-ell 6))^5

def gap4 : Rat := 3*(A-2*M)-(1+tau-2*tau) - (1/5+(6/13+21/13)/20+(1/2-1/5)*leaf4) + (1-tau)*(-(d1-lam)*2-lam*6)-d7*(1-2*tau)

def gap6 : Rat := 3*(A-M)-(1+tau-3*tau) - (1/5+(6/13+21/13)/20+(1/3-1/5)*leaf6+(p4-p0)/40) + (1-tau)*(-(d1-lam)*4-lam*15)-d7*(1-3*tau)

def constant : Rat := 1+tau+1/5+69/(13*20)+d7-3*R

theorem gap8Exact : gap8 = 266267483146142368755413/399180499552532224800000000 ∧ 0 < gap8 := by decide +kernel

theorem gap4Exact : gap4 = 9733350624467/47330939822400 ∧ 1/5 < gap4 := by decide +kernel

theorem gap6Exact : gap6 = 11940069636654573164429129192996299/137325081696208499946722360400000000 ∧ 0 < gap6 := by decide +kernel

theorem constantExact : constant = -1415492239/1824139200 := by decide +kernel

theorem tail2 : 815*gap8-608937956511067955896437791/1121428893118773657600000000 > 0 := by decide +kernel

theorem tail4 : 454*gap8-619436284173304240019886750482261/2047885330499315208489369600000000 > 0 := by decide +kernel

theorem tail6 : 828*gap8-685887933529008424557019165182880678091153/1242526127992523064861940507130265600000000 > 0 := by decide +kernel

#print axioms packing
#print axioms genuinePacking
#print axioms gap8Exact
#print axioms gap4Exact
#print axioms gap6Exact
#print axioms constantExact
#print axioms tail2
#print axioms tail4
#print axioms tail6

end Cap8Highcut57
