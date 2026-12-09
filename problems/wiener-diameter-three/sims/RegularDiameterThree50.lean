import Std

namespace RegularDiameterThree50

-- Exact balanced-clique deficit; p is the number of roots.
def cost (n p : Nat) : Nat :=
  p * (n - 1) + p * (n / p) * (n / p - 1) / 2 + (n % p) * (n / p)

-- Ceiling of the lower bound on the number of unordered distance-two pairs.
def lower (n d : Nat) : Nat :=
  let den := 2 * (d*d*(d-1)+1)
  n*d + (n*(n-d)*d*(d-1) + den - 1) / den

def moore (d : Nat) : Nat := 1+d+d*(d-1)+d*(d-1)*(d-1)

def valid (d n : Nat) : Prop :=
  2 <= d ∧ d <= 6 ∧ 2*d+2 <= n ∧ n <= moore d ∧ n*d % 2 = 0 ∧
  ¬ (d = 3 ∧ n = 22)

instance (d n : Nat) : Decidable (valid d n) := by unfold valid; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem smallCases : ∀ d : Fin 7, ∀ n : Fin 188,
    valid d.val n.val → min (cost n.val d.val) (cost n.val (d.val+1)) ≤ lower n.val d.val := by
  decide

-- Independent arithmetic statement of the exceptional degree/order.
theorem cubicException : lower 22 3 = 132 ∧ min (cost 22 3) (cost 22 4) = 133 := by decide

-- The real integer rounding term in the balanced objective is at most p/8.
-- Multiplication by eight clears the denominator of r(p-r)/(2p).
theorem rounding_bound (p r : Int) : 4*r*(p-r) ≤ p*p := by
  have h : 0 ≤ (p-2*r)*(p-2*r) := by
    by_cases h : 0 ≤ p-2*r
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind

#print axioms smallCases
#print axioms cubicException
#print axioms rounding_bound

end RegularDiameterThree50
