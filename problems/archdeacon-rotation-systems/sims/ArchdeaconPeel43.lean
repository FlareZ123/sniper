import Std

def target : Rat := 1077/500
def u : Rat := 1-3/(4*target)
def loss : Rat := 9/4-3*u*u/(8*(1+u))
def poly (x : Rat) : Rat := 256*x^3-624*x^2+144*x+27

theorem exactRational : loss = 1833849/851548 ∧ loss < target ∧ (48/23 : Rat) < target := by decide +kernel

theorem bracket : poly (21535/10000) < 0 ∧ 0 < poly target := by decide +kernel

#print axioms exactRational
#print axioms bracket
