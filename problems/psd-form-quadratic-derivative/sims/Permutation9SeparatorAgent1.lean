import Std
namespace A1SexticSeparator
-- All functional coordinates are exact rationals. A,B,G,T,U denote
-- evaluations of z^4,z^2*t,z*p3,t^2,p4, respectively.
structure Moments where
  A : Rat
  B : Rat
  G : Rat
  T : Rat
  U : Rat

def zDer (m : Moments) : Rat :=
  196192*30*m.A - 1350458*12*m.B + 1751613*6*m.G + 2072032*2*m.T + 2696453*2*m.U

def hDer (m : Moments) : Rat :=
  -1350458*16*m.A + 2072032*40*m.B + 2696453*(96/9)*m.B
  -6515526*28*m.G -5573536*(160/9)*m.G +91315*72*m.T
  -857125*(32*m.U+(96/9)*m.T) +8241432*18*(m.U-m.T/9) +1970274*(240/9)*m.U

def add (m n : Moments) : Moments := ⟨m.A+n.A,m.B+n.B,m.G+n.G,m.T+n.T,m.U+n.U⟩
def smul (q : Rat) (m : Moments) : Moments := ⟨q*m.A,q*m.B,q*m.G,q*m.T,q*m.U⟩
-- v=(12;7,7,-2,-2,-2,-2,-2,-2,-2), t=126, p3=630, p4=4914.
def v : Moments := ⟨12^4,12^2*126,12*(2*7^3-7*2^3),126^2,2*7^4+7*2^4⟩
def s : Moments := ⟨3/99,8/99,0,80/99,192/891⟩
def e : Moments := ⟨1,0,0,0,0⟩
def f : Moments := ⟨0,0,0,4,2⟩
def alpha : Rat := 308060508942884707/15206693184482283
def beta : Rat := 21807869189092787/5068897728160761
def q : Moments := add (add v s) (add (smul alpha e) (smul beta f))
def qOld : Moments := add (smul (1/72900) v) (smul (1/1000000) s)
def aOld : Rat := 97813571872/253440027
def bOld : Rat := 173043696245/261954972

theorem newSeparator : 0 < alpha ∧ 0 < beta ∧ zDer q = 0 ∧ hDer q = 0 := by decide +kernel

theorem oldSeparator : 0 < aOld ∧ 0 < bOld ∧ zDer qOld = -3056674121/928125 ∧
  hDer qOld = -34608739249/3341250 ∧ zDer qOld + 30*aOld*qOld.A = 0 ∧
  hDer qOld + 72*bOld*qOld.T = 0 := by decide +kernel

theorem orbitValues : zDer v = -240334236 ∧ hDer v = -757312320 ∧
  zDer s = 1003761280/297 ∧ hDer s = 9014111200/297 ∧
  zDer e = 5885760 ∧ hDer e = -21607328 ∧ zDer f = 27362068 ∧ hDer f = 812140288/3 := by decide +kernel
#print axioms newSeparator
#print axioms oldSeparator
#print axioms orbitValues
end A1SexticSeparator
