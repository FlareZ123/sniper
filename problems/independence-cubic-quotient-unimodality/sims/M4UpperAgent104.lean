import Std

namespace M4UpperAgent104

def add : List Int -> List Int -> List Int
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x + y) :: add xs ys

def scale (a : Int) : List Int -> List Int
  | [] => []
  | x :: xs => (a * x) :: scale a xs

def shift : List Int -> List Int
  | [] => []
  | xs => 0 :: xs

def mul : List Int -> List Int -> List Int
  | [], _ => []
  | a :: as, q => add (scale a q) (shift (mul as q))

def eval (p : List Int) (x : Int) : Int
  | [] => 0
  | a :: as => a + x * eval as x

-- The existing 70-vertex M=3 witness has this coefficient vector.
-- Adjoining an isolated vertex multiplies the polynomial by (1+x).
theorem m4_witness_from_m3 :
    mul [1, 1] [1, 70, 201, 472, 895, 834, 279] =
      [1, 71, 271, 673, 1367, 1729, 1113, 279] := by
  decide

-- The same polynomial factors with multiplicity four at -1.
theorem m4_witness_polynomial_expansion :
    mul [1, 4, 6, 4, 1] [1, 67, -3, 279] =
      [1, 71, 271, 673, 1367, 1729, 1113, 279] := by
  decide

theorem m4_quotient_nonzero_at_minus_one :
    eval [1, 67, -3, 279] (-1) = -348 := by
  decide

theorem m4_witness_has_negative_quadratic_quotient : (-3 : Int) < 0 := by
  decide

end M4UpperAgent104
