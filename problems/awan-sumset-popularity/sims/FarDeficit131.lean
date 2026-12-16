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

def B4NumInt (n : Int) : Int := (n+1)*(n+2)*(n+3)*(n+4)
def CIQuadratic (h c : Int) : Int :=
  6*c*c + 12*c*h + 60*c + 6*h*h + 60*h + 140
def CIBase (h c : Int) : Int :=
  2*c*c + (2*h+15)*c + 2*h*h + 15*h + 35

theorem complete_intersection_factor_identity (a b h : Int) :
    (2*(a-b)*(a-b) + CIQuadratic h (a+b-h))^2
      + 32*(B4NumInt h - B4NumInt a - B4NumInt b + B4NumInt (a+b-h))
      = 16*(CIBase h (a+b-h))^2 := by
  unfold CIQuadratic CIBase B4NumInt
  grind

theorem complete_intersection_square_root_integral (a b h : Int) :
    (2*(a-b)*(a-b) + CIQuadratic h (a+b-h)) % 4 = 0 := by
  unfold CIQuadratic
  grind

end AwanFarDeficit131
