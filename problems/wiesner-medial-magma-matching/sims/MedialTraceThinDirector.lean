import Std

namespace MedialTraceThinDirector

/-- Integer envelopes for twice the maximum overlap. `Q` stands for q^2,
`E` bounds the discrepancy on one retained AA fiber, `U` the BB fiber
error. The geometric and character-sum hypotheses are supplied analytically. -/
theorem doubled_envelope (q Q W P w0 E U x : Nat)
    (hW : 7 * W <= 5 * Q + 15 * q) (hWQ : W <= Q)
    (hP : P <= 7 * W) (hw0 : w0 <= W) (hU : U <= E)
    (hx : x <= P + 14 * E + 40 * q \/
          x <= w0 + 2 * E + 4 * Q + 32 * q \/
          x <= 4 * W + 8 * E + 2 * Q + 4 \/
          x <= 5 * Q + 2 * U + 2 \/
          x <= 4 * Q + 2) :
    x <= 5 * Q + 14 * E + 55 * q + 4 := by
  rcases hx with h | h | h | h | h <;> omega

/-- The uniform allocation's doubled AA envelope dominates at half density. -/
theorem half_coefficients (Q W P w0 : Nat)
    (hW : 7 * W <= 5 * Q) (_hWQ : W <= Q)
    (hP : P <= 7 * W) (hw0 : w0 <= W) :
    P <= 5 * Q /\ w0 + 4 * Q <= 5 * Q /\
    4 * W + 2 * Q <= 5 * Q := by omega

/-- The cubes of the new and old normalized coefficients are 125/2 and 125.
This is the exact strict scalar comparison, with no floating arithmetic. -/
theorem strict_cube_improvement : (125 : Nat) < 2 * 125 := by decide

/-- In a binary-character square-sum calculation only four shifts can
contribute. This checks the scalar conclusion given the analytic bound. -/
theorem four_shift_envelope (q s a : Nat)
    (hs : q <= s * s) (ha : a * a <= 4 * q) : a <= 2 * s := by
  by_cases h : a <= 2 * s
  · exact h
  · have hlt : 2 * s < a := Nat.lt_of_not_ge h
    have hsq : (2 * s) * (2 * s) < a * a := Nat.mul_self_lt_mul_self hlt
    have heq : (2 * s) * (2 * s) = 4 * (s * s) := by
      simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    omega

#print axioms doubled_envelope
#print axioms half_coefficients
#print axioms strict_cube_improvement
#print axioms four_shift_envelope
end MedialTraceThinDirector
