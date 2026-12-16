import Lean

namespace SuzukiProfile28

-- Pure arithmetic certificate for the Suzuki torus separator.
-- Group-theoretic torus partition and composition-factor classification are external.
def orderCheck (a p n : Nat) : Bool :=
  decide (a ^ n % p = 1) && (List.range (n-1)).all (fun k => decide (a ^ (k+1) % p != 1))

theorem pairOrders : orderCheck 13 37 36 = true ∧ orderCheck 37 13 12 = true := by decide

theorem foreignOrders :
  orderCheck 2 13 12 = true ∧ orderCheck 2 37 36 = true ∧
  orderCheck 5 13 4 = true ∧ orderCheck 5 37 36 = true ∧
  orderCheck 7 13 12 = true ∧ orderCheck 7 37 9 = true ∧
  orderCheck 73 13 4 = true ∧ orderCheck 73 37 2 = true ∧
  orderCheck 109 13 4 = true ∧ orderCheck 109 37 36 = true := by decide

theorem allForeignFactors :
  (2^12-1)%3 = 0 ∧ (2^36-1)%3 = 0 ∧
  (5^4-1)%3 = 0 ∧ (5^36-1)%3 = 0 ∧
  (7^12-1)%3 = 0 ∧ (7^9-1)%3 = 0 ∧
  (73^4-1)%3 = 0 ∧ (73^2-1)%3 = 0 ∧
  (109^4-1)%3 = 0 ∧ (109^36-1)%3 = 0 := by decide

theorem fieldOrders :
  orderCheck 2 5 4 = true ∧ orderCheck 2 7 3 = true ∧
  orderCheck 2 13 12 = true ∧ orderCheck 2 37 36 = true ∧
  orderCheck 2 73 9 = true ∧ orderCheck 2 109 36 = true := by decide

def q : Nat := 512
def torus : Nat := q-32+1
def szOrder : Nat := q^2 * (q^2+1) * (q-1)
def torusCount : Nat := szOrder / (4*torus)

theorem torusArithmetic :
  q-1 = 7*73 ∧ torus = 13*37 ∧ q+32+1 = 5*109 ∧
  szOrder = 35115786567680 ∧ szOrder = 2^18*5*7*13*37*73*109 ∧
  torusCount = 18251448320 ∧ szOrder = torusCount * (4*torus) := by decide

theorem separatorResidue : ((torusCount : Int) - (torusCount : Int)^2) % 3 = 1 := by decide

end SuzukiProfile28
#print axioms SuzukiProfile28.pairOrders
#print axioms SuzukiProfile28.foreignOrders
#print axioms SuzukiProfile28.allForeignFactors
#print axioms SuzukiProfile28.fieldOrders
#print axioms SuzukiProfile28.torusArithmetic
#print axioms SuzukiProfile28.separatorResidue
