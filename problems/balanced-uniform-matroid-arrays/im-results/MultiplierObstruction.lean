import Lean

namespace BalancedArrays19

/-- Three possible column vectors of weight one. -/
def singleColumns : List (Nat × Nat × Nat) := [(1,0,0), (0,1,0), (0,0,1)]
/-- Three possible column vectors of weight two. -/
def doubleColumns : List (Nat × Nat × Nat) := [(0,1,1), (1,0,1), (1,1,0)]

/-- Enumerate ordered columns subject to a maximum row sum of six. -/
def count (cols : List (Nat × Nat × Nat)) : Nat → Nat → Nat → Nat → Nat
  | 0, a, b, c => if a ≤ 6 ∧ b ≤ 6 ∧ c ≤ 6 then 1 else 0
  | m+1, a, b, c => (cols.map fun (x,y,z) => count cols m (a+x) (b+y) (c+z)).sum

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem weightOne : count singleColumns 7 0 0 0 = 2184 := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem weightTwo : count doubleColumns 7 0 0 0 = 1806 := by decide

/-- Discriminant of normalized quadratic after clearing denominators. -/
theorem obstruction : (2184 : Int)^2 - 4*1806*3^6 = -496440 := by decide

theorem discriminantNegative : (2184 : Int)^2 < 4*1806*3^6 := by decide

#print axioms weightOne
#print axioms weightTwo
#print axioms obstruction
#print axioms discriminantNegative

end BalancedArrays19
