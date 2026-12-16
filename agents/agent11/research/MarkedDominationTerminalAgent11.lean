import Std

namespace MarkedDominationTerminalAgent11

/-- The six boundary vertices of the closed-neighborhood deletion have degree two;
    the other n - 10 vertices of the remainder have degree three. -/
theorem remainder_weight (n : Nat) (hn : 10 <= n) :
    6 * 5 + (n - 10) * 4 = 4 * n - 10 := by
  omega

/-- Adding the deleted centre to a dominating set of the remainder costs one vertex. -/
theorem terminal_weight_bound (n gamma : Nat) (hn : 10 <= n)
    (h : 12 * gamma <= 12 + (6 * 5 + (n - 10) * 4)) :
    3 * gamma <= n := by
  omega

/-- The paper's 4n+2 terminal estimate rounds to the exact one-third bound;
    no parity assumption on n is needed for this arithmetic step. -/
theorem half_unit_rounding (n gamma : Nat)
    (h : 12 * gamma <= 4 * n + 2) : 3 * gamma <= n := by
  omega

end MarkedDominationTerminalAgent11

/-- The two exceptional cycle corrections are tight. -/
theorem unmarked_c7_tight : 12 * 3 = 35 + 1 := by omega

theorem exceptional_marked_c8_tight : 12 * 3 = 37 - 2 + 1 := by omega
