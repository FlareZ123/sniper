import Std

def target : Rat := 21/10
def u : Rat := 1-3/(4*target)
def lam : Rat := 2/5
def loss : Rat := 9/4-3/8*((1-2*lam)*u*u/(1+u)+2*lam*u-lam*lam)
def poly (x : Rat) : Rat := 2048*x^4-5568*x^3+2736*x*x-108*x-81

theorem exactRational : u = 9/14 ∧ loss = 135129/64400 ∧ loss < target := by decide +kernel

theorem bracket : poly (20983/10000) < 0 ∧ 0 < poly (20984/10000) ∧ (48/23 : Rat) < 20983/10000 := by decide +kernel

#print axioms exactRational
#print axioms bracket
