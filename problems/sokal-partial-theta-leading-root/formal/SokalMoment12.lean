import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace SokalMoment12

-- All rational inequalities are cross-multiplied to Nat inequalities.
def e (j : Nat) := (j-1)*(j-2)/2

def qNum : Nat := 5^21 + ((List.range 5).map fun i =>
  let j := i+3
  e j * 2^(e j-1) * 9^j * 5^(21-(e j-1+j))).sum

def tNum : Nat := 5^21 + 18*5^20 + ((List.range 5).map fun i =>
  let j := i+3
  j * 2^(e j) * 9^(j-1) * 5^(21-(e j+j-1))).sum

def tailNum : Nat := 2^21*9^8
def tailDen : Nat := 5^21*(5^8-2^7*9)

def perturbNum : Nat := 2*5^21 + ((List.range 5).map fun i =>
  let j := i+3
  2^(e j)*9^j*5^(22-(e j+j))).sum

theorem separationConstants : qNum < 14*5^21 ∧ tNum < 11*5^21 ∧ tailNum*10^6 < tailDen ∧
  (perturbNum*tailDen+tailNum*5^22)*25 < (81+45)*5^22*tailDen := by decide

theorem momentConstants : 7*1000000 > 44*314^2 ∧ 100000 > 312*313 := by decide

theorem exponentialMargin : 108000 > 312*314 ∧
  97968*108000^500 > 500*10^18*97968^500 := by decide

theorem massBound : 9*(10*9-25*3)=5*3*9 := by decide

theorem errorConstant : 5*(5*5+6*6+2*5*6)+50*5*6 < 500*5*6 := by decide

#print axioms separationConstants
#print axioms momentConstants
#print axioms exponentialMargin
#print axioms massBound
#print axioms errorConstant

end SokalMoment12
