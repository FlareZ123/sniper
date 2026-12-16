import Std

namespace UnitSlab30

/-- The diagonal unit-axis projection bound leaves only (1,1), (1,2), (2,2). -/
theorem diagonal_axis_pairs (a b : Nat) (ha : 1 ≤ a ∧ a ≤ 2)
    (hb : 1 ≤ b ∧ b ≤ 2) (hne : a ≠ b) :
    (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 1) := by omega

/-- A constant trace with an axis pair at grades at most two and equal to
    twice the first eigenvalue forces the scalar first pair. -/
theorem first_trace_scalar (a b : Nat) (x y : Int)
    (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2) (hxy : x ≠ y)
    (htr : (if a = 1 then x else y) + (if b = 1 then x else y) = 2*x) :
    a = 1 ∧ b = 1 := by
  have h1 : a = 1 ∨ a = 2 := by omega
  have h2 : b = 1 ∨ b = 2 := by omega
  rcases h1 with h | h <;> rcases h2 with k | k <;> subst a <;> subst b <;> simp at htr ⊢ <;> omega

/-- Counts in the signed transversals differ by one constant. Equal
    regular row sums therefore force the two count functions to agree. -/
theorem signed_counts (p outside0 outside1 c a0 a1 cross : Int)
    (hp : 0 < p) (hconst : a0-a1 = c)
    (hreg : p*(outside0-outside1+c) = 0) :
    outside0+a0+cross = outside1+a1+cross := by
  rcases Int.mul_eq_zero.mp hreg with h | h
  · omega
  · omega

/-- The two-value binary Fourier difference lies between -1 and 1. -/
theorem binary_diff (a b : Int) (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1) :
    -1 ≤ a-b ∧ a-b ≤ 1 := by omega

/-- A distinct pair of integer diagonal axis eigenvalues in the
    marginal range has a nonzero gap of absolute value <= 2Q-1. -/
theorem axis_gap (Q x y : Int)
    (hx : -Q ≤ x ∧ x ≤ Q-1) (hy : -Q ≤ y ∧ y ≤ Q-1)
    (hne : x ≠ y) :
    0 < (x-y).natAbs ∧ (x-y).natAbs ≤ (2*Q-1).natAbs := by omega

#print axioms diagonal_axis_pairs
#print axioms first_trace_scalar
#print axioms signed_counts
#print axioms binary_diff
#print axioms axis_gap

end UnitSlab30
