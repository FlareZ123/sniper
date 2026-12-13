import Lean

namespace SignedPairEndpoint108

-- Exact scalar core; the PSD, graph, and cone arguments are in the manuscript.
def delta : Rat := 1 / 100000000
def eps : Rat := 1 / 600
def balance : Rat := (225 * delta + 60 * eps + 15 * eps^2) / 32
def gradMax : Rat := 2/15 + 2*eps
def gradMin : Rat := 2/17 - eps
def hessMax : Rat := 2*(3/15 + 4*eps + eps^2)
def reserve : Rat := 15*delta/8
def reserveAxes : Rat := 5*delta/4
def ratio : Rat := (1+2/1000000000)/(1-2/1000000000)

theorem pairError : 240*delta < eps^2 := by simp only [delta, eps]; grind

theorem smallSupport : 15*15*delta < 1 := by simp only [delta]; grind

theorem lowerAtom : 1/17 < (1/16:Rat)-balance := by simp only [balance, delta, eps]; grind

theorem upperAtom : (1/16:Rat)+balance < 1/15 := by simp only [balance, delta, eps]; grind

theorem positiveGradient : 0 < gradMin := by simp only [gradMin, eps]; grind

theorem internalEdgeConflict : 2*gradMax^2 < (6/17:Rat)*gradMin := by simp only [gradMax, gradMin, eps]; grind

theorem repeatedEdgeConflict : 3*hessMax < (30/17:Rat) := by simp only [hessMax, eps]; grind

theorem pairCoefficient (u v r s : Int) :
  (r-u)^2 + 2*(s-v)*v = u^2 - 2*v^2 - 2*u*r + r^2 + 2*s*v := by grind

theorem pairResidual (r s : Int) :
  (r+s)^2+(r-s)^2=2*(r^2+s^2) := by grind

theorem actionBalance (p e : Rat) :
  15*p+17*p-2+e=32*p-2+e := by grind

theorem starDegreeConflict (a b : Rat) (h : a+b=6) (ha : a=2) (hb : b=2) : False := by grind

theorem starTripleConflict (a : Rat) : 3*a+3*(-2*a) = -3*a := by grind

theorem starForestCount (a b : Nat) (he : a+2*b=8) : 12 <= 2*a+3*b := by omega

theorem orbitNormBudget : (1/2:Rat)+2/8+16/64=1 := by grind

theorem singletonNormBudget : (1:Rat)+2/8+16/64=3/2 := by grind

theorem positiveCoefficientLower : (2/3:Rat)*(1/8)^2 > (1/10)^2 := by grind

theorem reserveExact : reserve = 3/160000000 := by simp only [reserve, delta]; grind

theorem reserveAxesExact : reserveAxes = 1/80000000 := by simp only [reserveAxes, delta]; grind

theorem ratioTolerance : ratio^2-1 < reserve/2 := by simp only [ratio, reserve, delta]; grind

theorem ratioToleranceAxes : ratio^2-1 < reserveAxes := by simp only [ratio, reserveAxes, delta]; grind

theorem perturbPure (u ni n np : Rat) :
  u*(16*u*ni-np)-(16*ni-n) = 16*(u^2-1)*ni-(u*np-n) := by grind

#print axioms pairError
#print axioms smallSupport
#print axioms lowerAtom
#print axioms upperAtom
#print axioms positiveGradient
#print axioms internalEdgeConflict
#print axioms repeatedEdgeConflict
#print axioms pairCoefficient
#print axioms pairResidual
#print axioms actionBalance
#print axioms starDegreeConflict
#print axioms starTripleConflict
#print axioms starForestCount
#print axioms orbitNormBudget
#print axioms singletonNormBudget
#print axioms positiveCoefficientLower
#print axioms reserveExact
#print axioms reserveAxesExact
#print axioms ratioTolerance
#print axioms ratioToleranceAxes
#print axioms perturbPure

end SignedPairEndpoint108
