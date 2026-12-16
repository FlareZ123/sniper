import Std

namespace ModerateTilt108

def sign (b : Bool) : Int := if b then 1 else -1

def leftCount : List Bool → Int
  | [] => 0
  | b :: w => (if b then 1 else 0) + leftCount w

def signedSum : List Bool → Int
  | [] => 0
  | b :: w => sign b + signedSum w

def inversion : List Bool → Int
  | [] => 0
  | b :: w => (if b then 0 else leftCount w) + inversion w

-- The coefficient of the sign at position i (one-based) is 2*i-n-1.
def linearScore : List Bool → Int
  | [] => 0
  | b :: w => linearScore w + signedSum w - (w.length : Int) * sign b

theorem sign_count (w : List Bool) :
    signedSum w = 2 * leftCount w - (w.length : Int) := by
  induction w with
  | nil => simp [signedSum, leftCount]
  | cons b w ih =>
    cases b <;> simp [signedSum, leftCount, sign, ih] <;> omega

-- Exact inversion identity for all binary words; no asymptotic assumptions.
theorem inversion_decomposition (w : List Bool) :
    8 * inversion w = (w.length : Int)^2 - (signedSum w)^2 + 2 * linearScore w := by
  induction w with
  | nil => simp [inversion, signedSum, linearScore]
  | cons b w ih =>
    have hs := sign_count w
    cases b <;> simp [inversion, signedSum, linearScore, sign, List.length_cons] <;> grind

-- The list of actual centered coefficients, from left to right.
def coeffs : Nat → List Int
  | 0 => []
  | n+1 => -(n : Int) :: (coeffs n).map (· + 1)

def squareSum (w : List Int) : Int := (w.map (· ^ 2)).sum

theorem sum_shift (w : List Int) :
    (w.map (· + 1)).sum = w.sum + (w.length : Int) := by
  induction w with
  | nil => simp
  | cons a w ih => simp [ih]; omega

theorem squares_shift (w : List Int) :
    squareSum (w.map (· + 1)) = squareSum w + 2*w.sum + (w.length : Int) := by
  induction w with
  | nil => simp [squareSum]
  | cons a w ih =>
    simp [squareSum] at ih ⊢
    grind

theorem coeffs_length (n : Nat) : (coeffs n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [coeffs, ih]

theorem coeffs_centered (n : Nat) : (coeffs n).sum = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [coeffs, sum_shift, coeffs_length, ih]; omega

-- Sum of squares of centered odd-step coefficients: n(n^2-1)/3.
def coefficientSquares : Nat → Int
  | 0 => 0
  | n+1 => coefficientSquares n + (n : Int) * ((n : Int)+1)

theorem coefficient_square_formula (n : Nat) :
    3 * coefficientSquares n = (n : Int) * ((n : Int)^2 - 1) := by
  induction n with
  | zero => simp [coefficientSquares]
  | succ n ih =>
    simp [coefficientSquares]
    grind

theorem actual_coefficient_squares (n : Nat) :
    squareSum (coeffs n) = coefficientSquares n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he := squares_shift (coeffs n)
    have hc := coeffs_centered n
    have hl := coeffs_length n
    unfold squareSum at he ih ⊢
    simp [coeffs, coefficientSquares, List.map_cons, List.sum_cons]
    grind

theorem actual_square_formula (n : Nat) :
    3 * squareSum (coeffs n) = (n : Int) * ((n : Int)^2 - 1) := by
  rw [actual_coefficient_squares, coefficient_square_formula]

#print axioms sign_count
#print axioms inversion_decomposition
#print axioms coefficient_square_formula
#print axioms coeffs_centered
#print axioms actual_square_formula
end ModerateTilt108
