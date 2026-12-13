import Std
set_option maxHeartbeats 0
namespace SchneiderRankTwo8

def D (p : Int) := p^2-1
def C (p a b c : Int) := 108*D p*(a^2+b^2)+20*c^2-9*(p^4+10*p^2+1)
def Xp (p a : Int) := 2*a*p*D p
def Xa (p a b : Int) := 2*a^2*p^2-4*a^2+2*b^2+5*p^2+1
def Xb (p a b c : Int) := 2*a*b*(p^2-3)+2*c*p
def Xc (p a b c : Int) := 6*D p*(2*a*c+3*b*p)
def Zp (p b : Int) := 2*b*p*D p
def Za (p a b c : Int) := 2*p*(c-2*a*b*p)
def Zb (p a b : Int) := p^2*(2*a^2-2*b^2-p^2-5)
def Zc (p a b c : Int) := 2*D p*(9*a*p-4*b*c)

theorem bracket_c (p a b c : Int) :
  4*p*Xp p a*(9*a*p-4*b*c) +
    2*D p*(9*Xa p a b*p + 9*a*Xp p a - 4*Xb p a b c*c - 4*b*Xc p a b c) -
  12*p*Zp p b*(2*a*c+3*b*p) -
    6*D p*(2*Za p a b c*c+2*a*Zc p a b c+3*Zb p a b*p+3*b*Zp p b) -
  6*a*D p*Zc p a b c = -2*p*D p*C p a b c := by
  simp [D,C,Xp,Xa,Xb,Xc,Zp,Za,Zb,Zc]
  grind

theorem derivative_x (p a b c : Int) :
  216*p*Xp p a*(a^2+b^2) +
  216*D p*(a*Xa p a b+b*Xb p a b c) + 40*c*Xc p a b c -
  9*(4*p^3+20*p)*Xp p a =
  144*D p*(a*(10*p^2+2)+8*b*c*p) + 320*D p*a*c^2+8*a*D p*C p a b c := by
  simp [D,C,Xp,Xa,Xb,Xc]
  grind

theorem derivative_z (p a b c : Int) :
  216*p*Zp p b*(a^2+b^2) +
  216*D p*(a*Za p a b c+b*Zb p a b) + 40*c*Zc p a b c -
  9*(4*p^3+20*p)*Zp p b =
  -144*D p*(b*(2*p^4+10*p^2)-8*a*c*p)-320*D p*b*c^2 := by
  simp [D,Zp,Za,Zb,Zc]
  grind

theorem eliminate_cross (p a b c : Int) :
  a*(a*(90*p^2+18+20*c^2)+72*b*c*p) +
  b*(b*(18*p^4+90*p^2+20*c^2)-72*a*c*p) =
  a^2*(90*p^2+18+20*c^2) + b^2*(18*p^4+90*p^2+20*c^2) := by grind

#print axioms bracket_c
#print axioms derivative_x
#print axioms derivative_z
#print axioms eliminate_cross
end SchneiderRankTwo8
