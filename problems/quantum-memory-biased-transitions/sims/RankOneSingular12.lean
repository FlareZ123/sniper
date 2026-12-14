import Std.Tactic

namespace RankOneSingular12

/-- The traceless Hermitian 2x2 matrices form a real space of dimension 3.
    If two nonzero orthogonal spans sit inside it, one span is a line. -/
theorem one_side_is_line (dU dV : Nat)
    (hU : 0 < dU) (_hV : 0 < dV)
    (horth : dU + dV ≤ 3) : dU = 1 ∨ dV = 1 := by
  omega

/-- If the first span is not a line, the second is forced to be a line. -/
theorem second_is_line_of_first_not (dU dV : Nat)
    (_hU : 0 < dU) (_hV : 0 < dV)
    (horth : dU + dV ≤ 3) (hU2 : 2 ≤ dU) : dV = 1 := by
  omega

/-- Symmetric form of the preceding implication. -/
theorem first_is_line_of_second_not (dU dV : Nat)
    (hU : 0 < dU) (_hV : 0 < dV)
    (horth : dU + dV ≤ 3) (hV2 : 2 ≤ dV) : dU = 1 := by
  omega

#print axioms one_side_is_line
#print axioms second_is_line_of_first_not
#print axioms first_is_line_of_second_not

end RankOneSingular12
