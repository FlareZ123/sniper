import Std

namespace FractionalBridge29
set_option maxRecDepth 10000
set_option maxHeartbeats 6000000

-- All declarations below are exact rational certificates, not axiomatized real analysis.
def K1 (p : Rat) : Rat := 1+p/(2*(1-p))
def K2 (p : Rat) : Rat := 1+p/(1-p)+p*(1+p)/(4*(1-p)^2)
def h (p : Rat) : Rat := (1-p)*(1+p)^2
def lower (i : Nat) : Rat := ([36105,35613,35127,34647,34172,33703,33239,32781,32328,31880,31438,31001,30569,30143,29721,29305,28893,28487,28085,27688,27296,26909,26527,26149,25776,25408,25044,24685,24330,23979,23633,23292] : List Nat)[i]! / (100000 : Rat)
def upper (i : Nat) : Rat := ([36603,36106,35614,35128,34648,34173,33704,33240,32782,32329,31881,31439,31002,30570,30144,29722,29306,28894,28488,28086,27689,27297,26910,26528,26150,25777,25409,25045,24686,24331,23980,23634] : List Nat)[i]! / (100000 : Rat)
def Kbar (i : Nat) : Rat := let t : Rat := (i+1 : Nat)/(40 : Rat); (1-t)*K1 (upper i)+t*K2 (upper i)
def w2bar (i : Nat) : Rat := Kbar i/(2*min (h (lower i)) (h (upper i)))
def wxbar (i : Nat) : Rat := upper i/(2*(1-upper i)*(1+upper i))+w2bar i
def wzbar (i : Nat) : Rat := 1/(2*(1+lower i))+w2bar i
def w0bar (i : Nat) : Rat := 1/(1+lower i)+wxbar i

theorem lower_grid : ∀ i : Fin 32, (lower i.val + (lower i.val)^2)^40 * 2^(41+i.val) < 1 := by decide +kernel
theorem upper_grid : ∀ i : Fin 32, 1 < (upper i.val + (upper i.val)^2)^40 * 2^(40+i.val) := by decide +kernel
theorem grid_domain : ∀ i : Fin 32, (23:Rat)/100 < lower i.val ∧ lower i.val < upper i.val ∧ upper i.val < 37/100 := by decide +kernel
theorem cyclic_grid : ∀ i : Fin 32, wxbar i.val < 1 ∧ wzbar i.val < 1 ∧ w2bar i.val < 1 ∧ w0bar i.val * w2bar i.val < 1 := by decide +kernel

-- Ordinary moment: 1 <= alpha <= 9/5.
theorem mid_domain : ((23:Rat)/100+(23/100)^2)^5 * 2^9 < 1 ∧ (1:Rat)/2 < 37/100+(37/100)^2 := by decide +kernel
theorem mid_bounds : (15:Rat)/14 < 1+(23:Rat)/100*(1-37/100-(37/100)^2) ∧ 1/(1-(37/100:Rat)^2) < 7/6 ∧ 5/6+1/((7/5:Rat)*(1+23/100)^2) < 4/3 := by decide +kernel
theorem mid_rays : ((7:Rat)/6)^2/2 < 1 ∧ (2:Rat)/3*(7/6)*(6/5) < 1 ∧ (3:Rat)/2*(2/3)*(6/5)^2*(7/12) < 1 ∧ (4:Rat)/3*(6/5)*(7/12) < 1 ∧ (1:Rat)/2 < 7/12 := by decide +kernel

-- Lower regime: 17/20 <= alpha <= 1; take the exponent beta=1 in majorants.
def plo : Rat := 199/500
def b (p : Rat) : Rat := p/(1+p)
def a (p : Rat) : Rat := 1-b p
def L (p v : Rat) : Rat := a p+b p*v
def Tlo : Rat := 1/(1-plo)
def Elo : Rat := 7/5
def Dlo : Rat := 2/Elo
def Hlo : Rat := (1+Elo)/2
def xlo : Rat := b plo*Tlo*Dlo/L plo (Tlo*Dlo)
def zlo : Rat := Elo/(1+Elo)
def Clo : Rat := 2*K1 plo
def w2lo : Rat := b plo*Tlo*Clo/2
def wxlo : Rat := b plo*Tlo*(1+Clo)/2
def wzlo : Rat := (a plo+b plo*Tlo*Clo)/2
def w0lo : Rat := a plo+wxlo

theorem low_domain : (plo+plo^2)^20 * 2^17 > 1 := by decide +kernel
theorem low_rays : (L plo Tlo)^2*xlo < 1 ∧ L plo (Tlo*Dlo)*L plo Tlo*Hlo*xlo < 1 ∧ (L plo (Tlo*Dlo))^2*Hlo^2*xlo*zlo < 1 ∧ L plo Dlo*Hlo*zlo < 1 ∧ xlo < zlo := by decide +kernel
theorem low_cyclic : wxlo < 1 ∧ wzlo < 1 ∧ w2lo < 1 ∧ w0lo*w2lo < 1 := by decide +kernel

-- Upper bridge: 9/5 <= alpha <= 2; use two full ideal replicas.
def phi : Rat := 7/30
def Thi : Rat := 7/5
def Ehi : Rat := 5/3
def Dhi : Rat := 69/50
def Hhi : Rat := (1+Ehi)/2
def ehi : Rat := Ehi/2
def Bhi : Rat := b phi*Thi*(Dhi*Hhi)^2

theorem high_domain : (phi+phi^2)^5 * 2^9 > 1 := by decide +kernel
theorem high_moment : Thi^5*(1-phi)^6 > 1 ∧ (Dhi*Ehi)^5 > 2^6 ∧ (K2 phi)^3 < 3 := by decide +kernel
theorem high_rays : L phi (Dhi^2)*ehi^2 < 1 ∧ Bhi*L phi Thi < 1 ∧ Bhi*L phi (Thi*Dhi^2)*ehi^2 < 1 := by decide +kernel

def v00 (t : Nat) : Rat := a phi+b phi*2^t
def v10 (t : Nat) : Rat := b phi*2^t
def v0t (t : Nat) : Rat := (a phi+b phi*3^t)/2^t
def v1t (t : Nat) : Rat := b phi*(3/2)^t
theorem high_cyclic : ∀ i : Fin 2, v10 (i.val+1) < 1 ∧ v0t (i.val+1) < 1 ∧ v00 (i.val+1)*v1t (i.val+1) < 1 := by decide +kernel

#print axioms lower_grid
#print axioms upper_grid
#print axioms grid_domain
#print axioms cyclic_grid
#print axioms mid_domain
#print axioms mid_bounds
#print axioms mid_rays
#print axioms low_domain
#print axioms low_rays
#print axioms low_cyclic
#print axioms high_domain
#print axioms high_moment
#print axioms high_rays
#print axioms high_cyclic
end FractionalBridge29
