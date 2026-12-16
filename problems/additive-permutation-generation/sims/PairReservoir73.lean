import Std
namespace PairReservoir73
theorem equalPairCounts (k a b c v : Nat) (ha : v = k + 2*a) (hb : v = k + 2*b) (hc : v = k + 2*c) : a = b ∧ b = c := by omega
theorem connectedBudget (b k : Nat) (h : 2*b+k ≤ 3*b+1) : k ≤ b+1 := by omega
theorem circulationCount (b k : Nat) (h : k ≤ b+1) : 3*b+1 = (2*b+k)+(b+1-k) := by omega
theorem terminalAccounting (b k u v w : Nat) (hV : u+v+w = 2*b+k) (hT : 2*u+v = 3*k) : w+2*k = 2*b+u ∧ 3*b = w+(b+2*k-u) := by omega
theorem freeInternalCount (b k u v w : Nat) (hV : u+v+w = 2*b+k) (hT : 2*u+v = 3*k) (hW : w ≤ 3*b) : 3*b-w = b+2*k-u := by omega
theorem terminalDoubleBound (k u v : Nat) (h : 2*u+v = 3*k) : 2*u ≤ 3*k := by omega
theorem squareRootBudget (b k u : Nat) (h : 2*(3*k-1) ≤ b+2*k+u) (hk : 1 ≤ k) : 4*k ≤ b+u+2 := by omega
theorem twoTerminalBudget (b : Nat) (h : 8 ≤ b+3+2) : 3 ≤ b := by omega
theorem pivotUnique (a b t x y : Int) (hx : x+a+b+t=0) (hy : y+a+b+t=0) : x=y := by omega
theorem terminalUnique (a t x y : Int) (hx : a+t+x=0) (hy : a+t+y=0) : x=y := by omega
theorem explicitTwoDefect : (1:Int)+2+1+2+1-7=0 := by decide
end PairReservoir73
#print axioms PairReservoir73.equalPairCounts
#print axioms PairReservoir73.connectedBudget
#print axioms PairReservoir73.circulationCount
#print axioms PairReservoir73.terminalAccounting
#print axioms PairReservoir73.freeInternalCount
#print axioms PairReservoir73.terminalDoubleBound
#print axioms PairReservoir73.squareRootBudget
#print axioms PairReservoir73.twoTerminalBudget
#print axioms PairReservoir73.pivotUnique
#print axioms PairReservoir73.terminalUnique
#print axioms PairReservoir73.explicitTwoDefect
