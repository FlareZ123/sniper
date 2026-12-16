import Std

namespace NBPetalCap82

-- Kirchhoff equation differences, with denominators kept cleared.
theorem a_mode (d q lam u w : Rat) (hq : q=d-2)
    (hs : 2*u+q*w=1) (hk : u+q*lam*(u-w)=0) :
    q*(1+d*lam)*(u-w) = -1 := by grind

theorem c_mode (q lam t a c x : Rat)
    (ht : t+lam*((t-x)+q*(t-c))=1)
    (ha : a+lam*((a-x)+q*(a-c))=0) :
    (1+(q+1)*lam)*(t-a)=1 := by grind

theorem c_between (d q lam b c x : Rat) (hq : q=d-4)
    (hs : 4*b+q*c=d*x) (hx : d*x=1)
    (hb : b+lam*((b-x)+q*(b-c))=1/4) :
    q*(4*(1+(d+1)*lam)*(b-c)-1)=0 := by grind

theorem two_group (a b c e g h m n : Rat)
    (hm : m+n=1) (hg : g=m*a+n*b) (_hh : h=m*c+n*e) :
    m*(a-g)*(c-h)+n*(b-g)*(e-h)=m*n*(a-b)*(c-e) := by grind

theorem four_group (t a T A b B : Rat)
    (hb : 4*b=t+3*a) (_hB : 4*B=T+3*A) :
    (t-b)*(T-B)+3*(a-b)*(A-B)=3/4*(t-a)*(T-A) := by grind

theorem split_current (t j delta p s c : Rat)
    (h : (j+delta)*p-c*j*(j-1)/2=
      (t-j+delta)*(s-p)-c*(t-j)*(t-j-1)/2) :
    (t+2*delta)*p=(t-j+delta)*s+
      c*(j*(j-1)-(t-j)*(t-j-1))/2 := by grind

theorem cycle_cross (t j delta p P : Rat)
    (hp : t*p=t-j) (hP : (t+2*delta)*P=t-j+delta) :
    2*t*(t+2*delta)*(p*P+(1-p)*(1-P))=
      t*(t+2*delta)+(t-2*j)^2 := by grind

def gammaA (d : Rat) : Rat := 2/(d*(d+1)*(d^2-2))
def gammaC (d : Rat) : Rat := 3/(4*(d^2-3*d+1))+
  (d-4)*(d-2)/(4*d*(d+2)*(d^2+d-3))
def cap (d : Rat) : Rat := 3*gammaA d+(d-2)*gammaC d
def petal (d : Rat) : Rat := d/(d+2)*(2/3-1/d+cap d)
def necklace (d : Rat) : Rat :=
  2*d^2*(1/3-1/d+1/d^2)/((d-1)*(d+1))+1/(6*(d+1))+
  (d-1)*(d-2)^2/(2*(d+1)^2*(d^2-2))
def finitePetal (d t : Rat) : Rat :=
  d/(d+2)*(1/2+(t-2)/(6*(t+2/(d-2)))-1/d+cap d)

def backboneLower (d t : Rat) : Rat :=
  d*(t-1)/(1+(t-1)*(d+2))*(1/2+(t-2)/(6*(t+2/(d-2)))-1/d+cap d)

def diffNum (d : Rat) : Rat :=
  5*d^9+27*d^8-132*d^7-9*d^6+497*d^5-456*d^4-417*d^3+801*d^2-340*d+60

def shifted (x : Rat) : Rat :=
  5*x^9+207*x^8+3612*x^7+35271*x^6+213977*x^5+840604*x^4+
  2146175*x^3+3442709*x^2+3153540*x+1257660

theorem shifted_identity (x : Rat) : diffNum (x+4)=shifted x := by
  unfold diffNum shifted
  grind

theorem cap8 : cap 8 = 412613/3507960 := by simp [cap, gammaA, gammaC]; grind
theorem petal8 : petal 8 = 1156379/2192475 := by simp [petal, cap, gammaA, gammaC]; grind
theorem necklace8 : necklace 8 = 5843/11718 := by simp [necklace]; grind
theorem strict8 : petal 8-necklace 8 = 7955029/276251850 := by simp [petal, necklace, cap, gammaA, gammaC]; grind
theorem finite11 : finitePetal 8 11 = 18635288/37272075 := by simp [finitePetal, cap, gammaA, gammaC]; grind
theorem finite11_strict : necklace 8 < finitePetal 8 11 := by simp [necklace, finitePetal, cap, gammaA, gammaC]; grind
theorem lower13 : backboneLower 8 13 = 1768354/3537193 := by simp [backboneLower, cap, gammaA, gammaC]; grind
theorem lower13_strict : necklace 8 < backboneLower 8 13 := by simp [necklace, backboneLower, cap, gammaA, gammaC]; grind
theorem quartic : petal 4=31/63 := by simp [petal, cap, gammaA, gammaC]; grind
theorem sextic : petal 6=352559/705432 := by simp [petal, cap, gammaA, gammaC]; grind
theorem decic : petal 10=20244820/36853047 := by simp [petal, cap, gammaA, gammaC]; grind
theorem twelve : petal 12=426814783/754250679 := by simp [petal, cap, gammaA, gammaC]; grind

#print axioms a_mode
#print axioms c_mode
#print axioms c_between
#print axioms two_group
#print axioms four_group
#print axioms split_current
#print axioms cycle_cross
#print axioms shifted_identity
#print axioms cap8
#print axioms petal8
#print axioms necklace8
#print axioms strict8
#print axioms finite11
#print axioms finite11_strict
#print axioms lower13
#print axioms lower13_strict
#print axioms quartic
#print axioms sextic
#print axioms decic
#print axioms twelve
end NBPetalCap82
