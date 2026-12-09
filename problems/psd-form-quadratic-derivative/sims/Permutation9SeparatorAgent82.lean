import Std
namespace A82Separator
structure M where
  A : Rat
  B : Rat
  G : Rat
  T : Rat
  U : Rat
structure C where
  c0 : Rat
  c1 : Rat
  c2 : Rat
  c3 : Rat
  c4 : Rat
  c5 : Rat
  c6 : Rat
  c7 : Rat
  c8 : Rat
  c9 : Rat
  c10 : Rat

def dz (c : C) (m : M) : Rat := 30*c.c0*m.A+12*c.c1*m.B+6*c.c2*m.G+2*c.c3*m.T+2*c.c4*m.U
def dh (c : C) (m : M) : Rat := 16*c.c1*m.A+40*c.c3*m.B+(32/3)*c.c4*m.B+28*c.c5*m.G+(160/9)*c.c6*m.G+72*c.c7*m.T+c.c8*(32*m.U+(32/3)*m.T)+18*c.c9*(m.U-m.T/9)+(80/3)*c.c10*m.U

def add (m n : M) : M := ⟨m.A+n.A,m.B+n.B,m.G+n.G,m.T+n.T,m.U+n.U⟩
def sm (q : Rat) (m : M) : M := ⟨q*m.A,q*m.B,q*m.G,q*m.T,q*m.U⟩
def V : M := ⟨12^4,12^2*126,12*(2*7^3-7*2^3),126^2,2*7^4+7*2^4⟩
def S : M := ⟨3/99,8/99,0,80/99,192/891⟩
def E : M := ⟨1,0,0,0,0⟩
def F : M := ⟨0,0,0,4,2⟩
def old : C := ⟨196192,-1350458,1751613,2072032,2696453,-6515526,-5573536,91315,-857125,8241432,1970274⟩
def small : C := ⟨49,-330,414,489,718,-1515,-1484,26,-238,2000,537⟩
def a : Rat := 97813571872/253440027
def b : Rat := 173043696245/261954972
def alpha : Rat := 4054168153/1864546695
def beta : Rat := 1375868/4603819
def q0 : M := add (sm (1/72900) V) (sm (1/1000000) S)
def q1 : M := add (add V S) (add (sm alpha E) (sm beta F))
def oldCorrected : C := {old with c0:=old.c0+a,c7:=old.c7+b}
theorem oldExact : 0 < a ∧ 0 < b ∧ dz old q0 = -3056674121/928125 ∧ dh old q0 = -34608739249/3341250 ∧ dz oldCorrected q0 = 0 ∧ dh oldCorrected q0 = 0 := by decide +kernel
theorem smallOrbit : dz small V = -6048 ∧ dh small V = -15936 ∧ dz small S = 244814/297 ∧ dh small S = 2218784/297 ∧ dz small E = 1470 ∧ dh small E = -5280 ∧ dz small F = 6784 ∧ dh small F = 200224/3 := by decide +kernel
theorem smallExact : 0 < alpha ∧ 0 < beta ∧ dz small q1 = 0 ∧ dh small q1 = 0 := by decide +kernel
#print axioms oldExact
#print axioms smallOrbit
#print axioms smallExact
end A82Separator
