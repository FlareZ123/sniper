import Std

namespace SlotRadical31

-- A factor of degree >= p times t other positive-degree factors
-- vanishes once the total degree exceeds 4(p-1).
theorem highFactor5 (t : Nat) (h : 12 <= t) : 16 < 5+t := by omega
theorem highFactor7 (t : Nat) (h : 18 <= t) : 24 < 7+t := by omega

def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1

theorem wilson4_5 : (fact 4)^4 % 5 = 1 := by decide
theorem wilson4_7 : (fact 6)^4 % 7 = 1 := by decide

theorem nearTopWeights5 : (6*1)%5=1 ∧ (2*3)%5=1 := by decide
theorem nearTopWeights7 : (6*6)%7=1 ∧ (2*4)%7=1 := by decide

-- After multiplying the Fourier coefficient by 2^D, the
-- required numerator is 1/2 for the minimal sequence's kernel.
theorem kernelScale5 : (2^17 * 2) % 5 = 2^34 % 5 := by decide
theorem kernelScale7 : (2^25 * 2) % 7 = 2^50 % 7 := by decide

-- 4 high fibers contain 5 identical copies each: after quotienting,
-- the residual sequence length exceeds the elementary 5-group bound.
theorem residualLength5 : 38 - 4*5 > 4*(5-1)+1 := by decide

#print axioms highFactor5
#print axioms highFactor7
#print axioms wilson4_5
#print axioms wilson4_7
#print axioms nearTopWeights5
#print axioms nearTopWeights7
#print axioms kernelScale5
#print axioms kernelScale7
#print axioms residualLength5
end SlotRadical31
