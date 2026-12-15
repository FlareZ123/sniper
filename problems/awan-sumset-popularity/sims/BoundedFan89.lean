import Std

/-!
Bounded shortest-scale reduction for the non-two-ray rank-two fan.

The geometric input from A40 is
  U * (a+b) <= 5 * w(a*u+b*v)
for a nonnegative primitive ray in either shortest-basis quadrant.
For an active ray w(...) <= h.  If R=h/U<5, then h<5U and
the ray coefficients satisfy a+b<=24.  The 179-pair count is an
exact finite census, not an estimate.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def primitivePairs24 : List (Nat × Nat) :=
  (List.range 24).flatMap fun a =>
    (List.range 24).filterMap fun b =>
      if Nat.gcd (a+1) (b+1) == 1 && (a+1)+(b+1) <= 24
      then some (a+1,b+1) else none

theorem primitivePairs24_length : primitivePairs24.length = 179 := by
  decide

theorem bounded_fan_coeff_sum
    {U h w a b : Nat}
    (hU : h < 5 * U)
    (w_le : w <= h)
    (weight_lower : U * (a + b) <= 5 * w) :
    a + b <= 24 := by
  have h1 : U * (a + b) <= 5 * h :=
    Nat.le_trans weight_lower (Nat.mul_le_mul_left 5 w_le)
  have h2 : 5 * h < 25 * U := by
    calc
      5 * h < 5 * (5 * U) :=
        (Nat.mul_lt_mul_left (by decide : 0 < 5)).2 hU
      _ = (5 * 5) * U := (Nat.mul_assoc 5 5 U).symm
      _ = 25 * U := rfl
  by_cases hn : a + b <= 24
  · exact hn
  · have h3 : 25 <= a + b :=
      Nat.succ_le_of_lt (Nat.lt_of_not_ge hn)
    have h4 : 25 * U <= U * (a + b) := by
      simpa [Nat.mul_comm] using Nat.mul_le_mul_right U h3
    exact False.elim ((Nat.not_lt_of_ge h4) (Nat.lt_of_le_of_lt h1 h2))

#print axioms primitivePairs24_length
#print axioms bounded_fan_coeff_sum
