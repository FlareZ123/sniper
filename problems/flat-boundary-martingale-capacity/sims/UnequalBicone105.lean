import Std

namespace UnequalBicone105

-- Exact scalar certificate for the m=1, n=2, t=1/2 example.
def M (i : Nat) : Rat := (1 - (1/2 : Rat)^(i+1))/(i+1)
def alpha : Rat := 577/1440
def gamma : Rat := 5/288
def p : Rat := 25/1179
def cap : Rat := 131/120
def aMinus : Rat := 6347/16000
def aPlus : Rat := 58277/144000

theorem tailMass : (3*alpha-1)*M 0 + 3*(gamma-alpha)*M 2 + M 3 = 0 := by decide +kernel
theorem tailMoment : (3*alpha-1)*M 1 + 3*(gamma-alpha)*M 3 + M 4 = 0 := by decide +kernel
theorem normalization : alpha = cap*3*(1-p)/8 ∧ gamma = cap*3*p/4 := by decide +kernel
theorem nonflat : 0 < p ∧ p < 1/15 ∧ 1 < cap := by decide +kernel
theorem perturbedWeights : aMinus = alpha*(99/100) ∧ aPlus = alpha*(101/100) ∧ aMinus+aPlus=2*alpha := by decide +kernel

-- The two singleton affine allocations z(0), z(1).
def zM0 : Rat := 165161/608000
def zM1 : Rat := 3041/608000
def zP0 : Rat := 1443751/5472000
def zP1 : Rat := 10277/1824000

def lhs (i : Nat) (z0 z1 : Rat) : Rat := z0*(M (i+1)-M (i+2))+(z1-z0)*(M (i+2)-M (i+3))
def rhs (i : Nat) (a : Rat) : Rat := (M (i+1)-2*M (i+2)+M (i+3))/3-(a-1/3)*(M i-2*M (i+1)+M (i+2))/2

theorem minusMoment0 : lhs 0 zM0 zM1 = rhs 0 aMinus := by decide +kernel
theorem minusMoment1 : lhs 1 zM0 zM1 = rhs 1 aMinus := by decide +kernel
theorem plusMoment0 : lhs 0 zP0 zP1 = rhs 0 aPlus := by decide +kernel
theorem plusMoment1 : lhs 1 zP0 zP1 = rhs 1 aPlus := by decide +kernel
theorem minusEndpoints : 0 < zM0 ∧ zM0 < aPlus ∧ 0 < zM1 ∧ zM1 < aPlus := by decide +kernel
theorem plusEndpoints : 0 < zP0 ∧ zP0 < aMinus ∧ 0 < zP1 ∧ zP1 < aMinus := by decide +kernel
theorem emptyEndpoints : (1/3 : Rat) < aMinus ∧ (1/3 : Rat) < aPlus := by decide +kernel
theorem lowSideSlack : (1/100 : Rat) < (1/12)/(2*(4/9)) ∧ (1/100 : Rat) < ((1/2)*(1/12))/(2*(4/9)) := by decide +kernel

#print axioms tailMass
#print axioms tailMoment
#print axioms normalization
#print axioms nonflat
#print axioms perturbedWeights
#print axioms minusMoment0
#print axioms minusMoment1
#print axioms plusMoment0
#print axioms plusMoment1
#print axioms minusEndpoints
#print axioms plusEndpoints
#print axioms emptyEndpoints
#print axioms lowSideSlack

end UnequalBicone105
