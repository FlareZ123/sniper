import Std

/- Integer certificates for the exact Gaussian-bridge comparisons in the
   Bernstein two-duration closure. The stochastic bridge and the polynomial
   coefficient enumeration are separate analytic / exact-Python arguments. -/

def bridgeNum (m e apow : Nat) : Nat :=
  m^5 * apow * (4*e-5)^(4*e-5) * (20-4*e)^(20-4*e)

def bridgeDen (e : Nat) : Nat := e^(4*e) * (5-e)^(4*(5-e)) * 15^15

def bridgeBound (m e apow : Nat) : Prop :=
  3^5 * bridgeNum m e apow < 2^5 * bridgeDen e

-- All-distinct five-letter targets, E of size 2,3,4,5.
theorem distinct2 : bridgeBound 120 2 1 := by unfold bridgeBound bridgeNum bridgeDen; decide
theorem distinct3 : bridgeBound 120 3 1 := by unfold bridgeBound bridgeNum bridgeDen; decide
theorem distinct4 : bridgeBound 120 4 1 := by unfold bridgeBound bridgeNum bridgeDen; decide
theorem distinct5 : bridgeBound 120 5 1 := by unfold bridgeBound bridgeNum bridgeDen; decide
-- Repeated (2,2,1) and (2,1,1,1), four of the five slots in E.
theorem repeated221 : bridgeBound 30 4 (2^16) := by unfold bridgeBound bridgeNum bridgeDen; decide
theorem repeated2111 : bridgeBound 60 4 (2^8) := by unfold bridgeBound bridgeNum bridgeDen; decide
-- 4! / 4^3 = 3/8; margin (1/2)(5/8)-(1/12)(3/8)=9/32.
theorem fourthHolder : 24 * 8 = 3 * 4^3 := by decide
theorem fourthMargin : 6*5 - 3 = 9*3 := by decide
-- Exact integer version of the row-four bridge: a probability at most 3/8
-- carrying -1/12 and all other outcomes carrying at least 1/2.
theorem fourthBudget (bad total : Nat) (h : 8*bad <= 3*total) :
    96*bad <= 36*total ∧ 8*(6*total - 7*bad) >= 27*total := by omega

#print axioms distinct2
#print axioms distinct3
#print axioms distinct4
#print axioms distinct5
#print axioms repeated221
#print axioms repeated2111
#print axioms fourthHolder
#print axioms fourthMargin
#print axioms fourthBudget
