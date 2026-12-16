import Std

namespace CorankCollision3

/-- The deletion-geometric majorant is < 1/2 after clearing denominators.
    Here M = |q| - h, and D is the low graph's maximum degree. -/
theorem deletionMajorant (M D : Nat) (hD : 0 < D) (h : 64 * D <= M) :
    2 * (24 * D) < M - 8 * D := by omega

/-- The membership-change majorant is <= 80 d / M^2, after cancellation
    of the root degree d and of one positive factor M. In particular it
    is proportional to the degree at the affected vertex, not max degree D. -/
theorem localMembershipConstant (M D : Nat) (h : 64 * D <= M) :
    64 * M <= 80 * (M - 8 * D) := by omega

/-- Multiplication by a nonnegative vertex-specific root degree preserves the bound. -/
theorem localMembershipScaled (M D d : Nat) (h : 64 * D <= M) :
    64 * M * d <= 80 * (M - 8 * D) * d :=
  Nat.mul_le_mul_right d (localMembershipConstant M D h)

/-- Sharper local degree budget: at a hub neighbor with t >= 1 hub incidences,
    its degree in the low graph is at most 1 + its graph-degree excess. -/
theorem neighborBudget (d t e : Nat) (ht : 1 <= t) (h : d + t = e + 2) :
    d <= e + 1 := by omega

/-- At a common neighbor of two designated hubs, low degree is exactly excess. -/
theorem commonBudget (d e : Nat) (h : d + 2 = e + 2) : d = e := by omega

/-- A list of vertex-specific budgets can be summed without changing constants. -/
theorem sumNeighborBudget (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 <= 1 + p.2) :
    (xs.map Prod.fst).sum <= xs.length + (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
      have hp := h p (by simp)
      have hr : ∀ q ∈ xs, q.1 <= 1 + q.2 := by
        intro q hq
        exact h q (by simp [hq])
      have hi := ih hr
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      omega

/-- At two hubs, the total low-degree weight of all changed memberships is
    at most twice the sum of residual excess and one-sided neighbors. -/
theorem weightedTwoHub (k c a b u w : Nat)
    (budget : 2*c+a+b+u <= 2*(k+1)) (hw : w <= 2*(u+b)) :
    w <= 4*(k+1-c) := by omega

/-- If the common-neighbor deficit is exactly one, the nonnegative leftover
    degree budget is at most two. The actual block corank either is k or k-1. -/
theorem oneDeficitBudget (k c b x y u : Nat)
    (hc : c = k) (hbk : b <= k) (h : 2*c+x+y+u = 2*(b+1)) :
    b = k-1 ∧ x+y+u=0 ∨ b=k ∧ x+y+u=2 := by omega

/-- For defect one and full block corank, the six residual excess profiles. -/
theorem oneDeficitProfiles (a b u : Nat) (h : a+b+u=2) :
    (a=2 ∧ b=0 ∧ u=0) ∨ (a=0 ∧ b=2 ∧ u=0) ∨
    (a=1 ∧ b=1 ∧ u=0) ∨ (a=1 ∧ b=0 ∧ u=1) ∨
    (a=0 ∧ b=1 ∧ u=1) ∨ (a=0 ∧ b=0 ∧ u=2) := by omega

#print axioms deletionMajorant
#print axioms localMembershipConstant
#print axioms localMembershipScaled
#print axioms neighborBudget
#print axioms commonBudget
#print axioms sumNeighborBudget
#print axioms weightedTwoHub
#print axioms oneDeficitBudget
#print axioms oneDeficitProfiles
end CorankCollision3
