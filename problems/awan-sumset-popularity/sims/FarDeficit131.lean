import Lean

namespace AwanFarDeficit131

def B4Numerator (n : Nat) : Nat := (n + 1) * (n + 2) * (n + 3) * (n + 4)
def SquareCoordinate (n : Nat) : Nat := n * n + 5 * n + 5

theorem binomial_numerator_square_identity (n : Nat) :
    B4Numerator n + 1 = SquareCoordinate n * SquareCoordinate n := by
  unfold B4Numerator SquareCoordinate
  grind

theorem squareCoordinate_succ (n : Nat) :
    SquareCoordinate (n + 1) = SquareCoordinate n + (2 * n + 6) := by
  unfold SquareCoordinate
  grind

theorem squareCoordinate_strict_mono (a b : Nat) (h : a < b) :
    SquareCoordinate a < SquareCoordinate b := by
  induction b with
  | zero => omega
  | succ b ih =>
      by_cases hab : a < b
      · exact Nat.lt_trans (ih hab) (by rw [squareCoordinate_succ]; omega)
      · have heq : a = b := by omega
        subst b
        rw [squareCoordinate_succ]
        omega

theorem pair_sum_square_identity (a b : Nat) :
    B4Numerator a + B4Numerator b + 2 =
      SquareCoordinate a * SquareCoordinate a +
      SquareCoordinate b * SquareCoordinate b := by
  rw [← binomial_numerator_square_identity a,
      ← binomial_numerator_square_identity b]
  omega

end AwanFarDeficit131
