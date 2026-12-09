import Std

namespace CycleBudget18

-- A first-failure prefix is geodesic. An adjacent next vertex cannot be an
-- earlier prefix vertex except the predecessor, forbidden by nonbacktracking.
theorem firstFailureNoEarlier (i k : Nat) (hk : k < i)
    (hadj : i ≤ k + 1) (hnb : k ≠ i - 1) : False := by
  omega

-- The two internally disjoint suffixes have lengths t and t-1 or t-2.
-- Their simple cycle has a half arc of length at most the longer suffix.
theorem failureCycleHalf (t s : Nat) (hs : 1 ≤ s)
    (hshort : s + 1 = t ∨ s + 2 = t) :
    3 ≤ t + s ∧ (t+s+1)/2 ≤ t ∧ t+s ≤ 2*t-1 := by
  omega

-- Equal-position common vertices of distinct geodesics have equal-length
-- divergent segments; the half-cycle arc is exactly one of the segments.
theorem geodesicCycleHalf (i k : Nat) (hdiff : i + 2 ≤ k) :
    4 ≤ 2*(k-i) ∧ (2*(k-i)+1)/2 = k-i := by
  omega

-- A horizontal pair at distance t charges a (2s+1)-cycle. The normalized
-- cycle exponent and the prefix-extension exponent total t-1.
theorem horizontalExponent (s t : Nat) (hs : 1 ≤ s) (hst : s ≤ t) :
    ((2*s+2)/2-2) + (t-s) = t-1 := by
  omega

-- Forward and reverse good extensions cannot have the same terminal vertex:
-- the distance to the initial vertex is r+1, and to its neighbor is r.
theorem oppositeGoodDisjoint (r du dv : Nat)
    (h₁ : du = r ∧ dv = r+1) (h₂ : du = r+1 ∧ dv = r) : False := by
  omega

-- Each survivor loses one neighbor at every descent, plus one at every
-- nonexceptional good step. The degree cap bounds the total.
theorem exceptionBudget (A t G e : Nat) (hloss : t+G-e ≤ A)
    (he : e ≤ G) (ht : 4*t + 4 ≥ 3*A) (hg : 16*G + 16 ≥ 11*A) :
    16*e+32 ≥ 7*A := by
  omega

-- A path-book induced subgraph with k complete length-three paths has
-- 2*C(k,2)=k*(k-1) and enough edges and maximum degree.
theorem bookBudget (k m D : Nat) (hm : 3*k ≤ m) (hD : k ≤ D) :
    3*(k*(k-1)) ≤ m*D := by
  calc
    3*(k*(k-1)) = (3*k)*(k-1) := by rw [Nat.mul_assoc]
    _ ≤ m*D := Nat.mul_le_mul hm (by omega)

-- Monotonicity of the normalization exponent used in the arc union bound.
theorem exponentStep (j D s : Nat) (hD : D ≤ j) :
    j^s * D ≤ j^(s+1) := by
  rw [Nat.pow_succ]
  exact Nat.mul_le_mul_left _ hD

#print axioms firstFailureNoEarlier
#print axioms failureCycleHalf
#print axioms geodesicCycleHalf
#print axioms horizontalExponent
#print axioms oppositeGoodDisjoint
#print axioms exceptionBudget
#print axioms bookBudget
#print axioms exponentStep

end CycleBudget18
