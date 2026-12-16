import Std

namespace BernardiniMoments146

-- All declarations below are exact rational certificates, not a formalization
-- of the analytic or semigroup arguments.
set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

def pBound : Rat := 3661/10000
def bBound : Rat := 67/250
def t1 : Rat := 173/100
def d1 : Rat := 63/50
def e1 : Rat := 73/40
def L (b q : Rat) : Rat := 1-b+b*q
def H (e : Rat) : Rat := (1+e)/2
def Z (e : Rat) : Rat := e/(1+e)
def X (b t d : Rat) (l : Nat) : Rat := b*t*d^l / L b (t*d^l)
def L0 (p : Rat) : Rat := 1/(1-p)
def L1 (p : Rat) : Rat := 1+p/(2*(1-p))

theorem one_root_bounds : (2*pBound+1)^2 > 3 ∧ (2-bBound)^2 < 3 := by decide +kernel

theorem one_markov_slack : t1^5 > (L0 pBound)^6 ∧ (d1*e1)^5 > 2^6 ∧ (L1 pBound)^6 < 23/5 := by decide +kernel

theorem one_tilt_order : 0 < X bBound t1 d1 1 ∧ X bBound t1 d1 1 < Z e1 ∧ Z e1 < 1 := by decide +kernel

theorem one_rays :
  L bBound t1 ^ 2 * X bBound t1 d1 1 < 1 ∧
  L bBound (t1*d1) * L bBound t1 * H e1 * X bBound t1 d1 1 < 1 ∧
  L bBound (t1*d1)^2 * (H e1)^2 * X bBound t1 d1 1 * Z e1 < 1 ∧
  L bBound d1 * H e1 * Z e1 < 1 := by decide +kernel

theorem one_cyclic :
  bBound*(1+23/5)/2 < 1 ∧ (1-bBound+bBound*(23/5))/2 < 1 ∧
  bBound*(23/5)/2 < 1 ∧ (1+bBound*((23/5)-1)/2)*(bBound*(23/5)/2) < 1 := by decide +kernel

-- For ell >= 2 ordered ideals.
def d : Rat := 5/4
def e : Rat := 46/25
def t (l : Nat) : Rat := if l = 2 then 7/5 else 6/5
def b (l : Nat) : Rat := 1 / ((2:Rat)^l+1)
def ray (l u v : Nat) : Rat :=
  L (b l) (t l*d^(u+v)) * L (b l) (t l*d^u) * H e^(2*u+v) * X (b l) (t l) d l * Z e^u

theorem two_p_bound : (21/100:Rat)+(21/100)^2 > 1/4 := by decide +kernel

theorem many_markov_slack : (7/5:Rat)^5 > (100/79)^6 ∧ (6/5:Rat)^5 > (8/7)^6 ∧ (d*e)^5 > 2^6 := by decide +kernel

theorem many_small_tilt_order :
  X (b 2) (t 2) d 2 < Z e^2 ∧
  X (b 3) (t 3) d 3 < Z e^3 ∧
  X (b 4) (t 4) d 4 < Z e^4 ∧
  X (b 5) (t 5) d 5 < Z e^5 := by decide +kernel

theorem many_tilt_tail : (6/5:Rat)*(355/368)^6 < 1 ∧ (355/368:Rat) < 1 := by decide +kernel

theorem many_two_rays :
  ray 2 0 0 < 1 ∧ ray 2 0 1 < 1 ∧ ray 2 0 2 < 1 ∧
  ray 2 1 0 < 1 ∧ ray 2 1 1 < 1 ∧ ray 2 2 0 < 1 := by decide +kernel

theorem many_three_ray_envelope :
  L (b 3) (t 3*d^3)^2 * H e^3 * X (b 3) (t 3) d 3 < 1 := by decide +kernel

theorem many_ray_tail :
  (6/5:Rat)*(71/80)^4*(1+(6/5)*(5/8)^4) < 1 ∧ (71/80:Rat) < 1 ∧ (5/8:Rat) < 1 := by decide +kernel

theorem many_pure_rays :
  (1+(1/4:Rat)*(d^2-1))*(23/25)^2 < 1 ∧
  (1+(1/8:Rat)*(d^3-1))*(23/25)^3 < 1 ∧
  (1+(5/8:Rat)^4)*(23/25)^4 < 1 ∧ (23/25:Rat) < 1 := by decide +kernel

theorem many_cyclic_slack :
  (1/2:Rat)+1/5 < 1 ∧ 1/4+(3/4:Rat)^2 < 1 ∧
  2*(3/4:Rat)^3 < 1 ∧ (1+4/5:Rat)*(1/5)*(3/2)^2 < 1 := by decide +kernel

theorem many_high_mark_slack :
  (1+21/79+2541/(4*6241):Rat)^3 < 3 ∧ (64/37:Rat)^2 < 3 := by decide +kernel

#print axioms one_root_bounds
#print axioms one_markov_slack
#print axioms one_tilt_order
#print axioms one_rays
#print axioms one_cyclic
#print axioms two_p_bound
#print axioms many_markov_slack
#print axioms many_small_tilt_order
#print axioms many_tilt_tail
#print axioms many_two_rays
#print axioms many_three_ray_envelope
#print axioms many_ray_tail
#print axioms many_pure_rays
#print axioms many_cyclic_slack
#print axioms many_high_mark_slack

end BernardiniMoments146
