import Std

namespace ExponentialJoint145

-- A factor corresponding to a pair of full root positions occurs once
-- in the full Vandermonde, (1-i)(1-j) times in the complementary
-- Vandermonde, and i+j times in the selected derivative product.
-- The net exponent is i*j, so only pairs of selected positions remain.
theorem pair_vandermonde_exponents (i j : Nat) (hi : i <= 1) (hj : j <= 1) :
    i + j + (1-i)*(1-j) = 1 + i*j := by
  have hi' : i = 0 ∨ i = 1 := by omega
  have hj' : j = 0 ∨ j = 1 := by omega
  rcases hi' with h|h <;> rcases hj' with g|g <;> simp [h,g]

-- Root rank transfer after reinstating a common multiset. The variable
-- source has a selected root at rank i with y_i > u. Hence at most i
-- target-variable roots are <=u, but at least i+1 source-variable roots
-- are <=u. Adding the same common count preserves slack at the last slot.
theorem right_slack_transfer (i sx ty common : Nat)
    (hs : i < sx) (ht : ty <= i) :
    0 < sx + common ∧ ty + common <= sx + common - 1 := by omega

-- For a leftward selected root, source-variable roots strictly below u
-- are at most i, target-variable roots strictly below u exceed i.
-- The first full source slot at u has strict leftward target slack.
theorem left_slack_transfer (i sx ty common : Nat)
    (hs : sx <= i) (ht : i < ty) : sx + common < ty + common := by omega

-- Two selected occurrences at one location guarantee distinct first and
-- last full source slots, even with arbitrary common multiplicity there.
theorem two_extremes_distinct (below through commonBelow commonThrough : Nat)
    (h : below + 2 <= through) (hc : commonBelow <= commonThrough) :
    below + commonBelow < through + commonThrough - 1 := by omega

-- The left sign of the selected-root quotient is (-1)^(removed+h).
-- The sign of its perturbation quotient is rho*(-1)^removed. Equality
-- is exactly the rightward sign of the selected alternating subsequence.
def alt (s : Bool) (n : Nat) : Bool := if n % 2 = 0 then s else !s

theorem simple_move_orientation (rho : Bool) (removed h : Nat) :
    (alt rho removed = alt true (removed+h)) ↔ alt rho h = true := by
  have hm : (removed+h)%2 = (removed%2 + h%2)%2 := by omega
  unfold alt
  rw [hm]
  have hr : removed%2 = 0 ∨ removed%2 = 1 := by omega
  have hh : h%2 = 0 ∨ h%2 = 1 := by omega
  rcases hr with r|r <;> rcases hh with s|s <;> cases rho <;> simp [r,s]

-- Abstract bound for the negative-diagonal determinant expansion:
-- if each correction is bounded by the same nonnegative amount, their
-- total absolute loss is at most the length times that amount.
theorem corrections_bound (q : Rat) (xs : List Rat)
    (h : ∀ x ∈ xs, -q <= x) : -(xs.length : Rat)*q <= xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : -q <= x := h x (by simp)
    have ht : ∀ y ∈ xs, -q <= y := by
      intro y hy
      exact h y (by simp [hy])
    have hb := ih ht
    simp only [List.length_cons, List.sum_cons]
    grind

-- If the sum of magnitudes of possible negative contributions is at most
-- half the original nonnegative determinant, the perturbed determinant
-- remains nonnegative and is positive whenever the original was positive.
theorem diagonal_loss_margin (M loss result : Rat)
    (hM : 0 <= M) (hl : 2*loss <= M) (hr : M-loss <= result) :
    0 <= result ∧ (0 < M → 0 < result) := by grind

#print axioms pair_vandermonde_exponents
#print axioms right_slack_transfer
#print axioms left_slack_transfer
#print axioms two_extremes_distinct
#print axioms simple_move_orientation
#print axioms corrections_bound
#print axioms diagonal_loss_margin
end ExponentialJoint145
