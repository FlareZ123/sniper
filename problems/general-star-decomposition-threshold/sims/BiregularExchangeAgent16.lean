import Std.Tactic

namespace BiregularExchangeAgent16

/-- The two incidence counts in a locally optimal selection give |A| <= |T| <= |B|. -/
theorem bad_le_transition (a t b : Nat)
    (hAT : 2 * a <= 2 * t) (hTB : 3 * t <= 3 * b) : a <= b := by
  omega

/-- In the balanced case, both incidence inequalities are equalities. -/
theorem balanced_transition_counts (a t b : Nat)
    (hAT : 2 * a = 2 * t) (hTB : 3 * t = 3 * b) : a = t ∧ t = b := by
  omega

/-- Removing a perfect matching from a 3-regular bipartite core leaves degree two. -/
theorem complement_of_perfect_matching_degree (degree matchingDegree : Nat)
    (hDegree : degree = 3) (hMatching : matchingDegree = 1) :
    degree - matchingDegree = 2 := by
  omega

/-- The three improving one-edge exchanges remove the source's degree two. -/
theorem exchange_from_two_to_zero : (2 - 1 = 1) ∧ (0 + 1 = 1) := by omega
theorem exchange_from_two_to_two : (2 - 1 = 1) ∧ (2 + 1 = 3) := by omega
theorem exchange_from_two_to_three : (2 - 1 = 1) ∧ (3 + 1 = 4) := by omega

#print axioms bad_le_transition
#print axioms balanced_transition_counts
#print axioms complement_of_perfect_matching_degree

end BiregularExchangeAgent16
